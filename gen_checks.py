#!/usr/bin/env python3
"""Port checkov's declarative AWS resource checks into src/table.blood.

A class is ported only if it derives directly from BaseResourceValueCheck or
BaseResourceNegativeValueCheck and overrides nothing but the getters, each returning a literal.
The source is read with `ast`; checkov is not imported or run.

usage: gen_checks.py CHECKOV_PACKAGE_DIR OUT.blood
"""
import ast
import collections
import glob
import os
import sys

HAND = {f"CKV_AWS_{n}" for n in (8, 16, 23, 37, 58, 79, 96, 118, 126, 129, 130, 133, 135, 139, 157,
                                 162, 293, 300, 304, 313, 324, 325, 326, 327, 338, 341, 353, 394)}
BASES = {"BaseResourceValueCheck": False, "BaseResourceNegativeValueCheck": True}
GETTERS = {"get_inspected_key", "get_expected_value", "get_expected_values",
           "get_forbidden_values", "get_evaluated_keys"}


class Unsupported(Exception):
    pass


ANY = object()


def literal(node, env):
    if isinstance(node, ast.Constant):
        return node.value
    if isinstance(node, (ast.List, ast.Tuple, ast.Set)):
        return [literal(e, env) for e in node.elts]
    if isinstance(node, ast.Name):
        if node.id == "ANY_VALUE":
            return ANY
        if node.id in env:
            return env[node.id]
    if isinstance(node, ast.Attribute) and isinstance(node.value, ast.Name) and node.value.id == "CheckResult":
        return node.attr
    raise Unsupported("non-literal")


def body_of(fn):
    body = fn.body
    if body and isinstance(body[0], ast.Expr) and isinstance(body[0].value, ast.Constant):
        body = body[1:]
    return body


def port(cls, module_env):
    bases = [b.id for b in cls.bases if isinstance(b, ast.Name)]
    if len(bases) != 1 or bases[0] not in BASES:
        raise Unsupported("other base class")
    negative = BASES[bases[0]]
    methods = {n.name: n for n in cls.body if isinstance(n, ast.FunctionDef)}
    extra = set(methods) - GETTERS - {"__init__"}
    if extra:
        raise Unsupported("overrides " + ", ".join(sorted(extra)))

    env = dict(module_env)
    meta = {}
    for stmt in body_of(methods["__init__"]):
        if isinstance(stmt, (ast.Assign, ast.AnnAssign)) and stmt.value is not None:
            target = stmt.targets[0] if isinstance(stmt, ast.Assign) else stmt.target
            if not isinstance(target, ast.Name):
                raise Unsupported("init")
            try:
                env[target.id] = literal(stmt.value, env)
            except Unsupported:
                if target.id in ("id", "supported_resources", "supported_resource"):
                    raise
        elif isinstance(stmt, ast.Expr) and isinstance(stmt.value, ast.Call):
            call = stmt.value
            for kw in call.keywords:
                if kw.arg in ("id", "supported_resources", "missing_block_result", "missing_attribute_result"):
                    meta[kw.arg] = literal(kw.value, env)
        else:
            raise Unsupported("init")

    def getter(name):
        if name not in methods:
            return None, False
        body = body_of(methods[name])
        if len(body) != 1 or not isinstance(body[0], ast.Return):
            raise Unsupported(name + " is not a constant")
        return literal(body[0].value, env), True

    path, ok = getter("get_inspected_key")
    if not ok or not isinstance(path, str):
        raise Unsupported("no inspected key")
    if negative:
        values, ok = getter("get_forbidden_values")
        if not ok:
            raise Unsupported("no forbidden values")
        missing = meta.get("missing_attribute_result", "PASSED")
    else:
        values, ok = getter("get_expected_values")
        if not ok:
            one, ok1 = getter("get_expected_value")
            values = [one] if ok1 else [True]
        missing = meta.get("missing_block_result", "FAILED")
    if not isinstance(values, list):
        raise Unsupported("values not a list")
    types = meta.get("supported_resources")
    if not isinstance(types, list) or not types or any("*" in t for t in types):
        raise Unsupported("resource list")
    return meta["id"], types, path, negative, values, missing


def text(s):
    if any(c in s for c in '"\\$\n'):
        raise Unsupported("string needs escaping")
    return f'"{s}"'


def value(v):
    if v is None:
        return "TVal.Null"
    if isinstance(v, bool):
        return f"TVal.Bool({str(v).lower()})"
    if isinstance(v, (int, float)):
        if v < 0:
            raise Unsupported("negative number")
        return f"TVal.Num({float(v)!r})"
    if isinstance(v, str):
        return f"TVal.Str({text(v)})"
    if isinstance(v, list):
        return "TVal.List([" + ", ".join(value(x) for x in v) + "])"
    raise Unsupported("value type")


def main():
    package, out = sys.argv[1], sys.argv[2]
    rules, skipped, total = {}, collections.Counter(), 0
    for file in sorted(glob.glob(os.path.join(package, "terraform/checks/resource/aws/*.py"))):
        with open(file) as f:
            tree = ast.parse(f.read())
        module_env = {}
        for node in tree.body:
            if isinstance(node, ast.Assign) and isinstance(node.targets[0], ast.Name):
                try:
                    module_env[node.targets[0].id] = literal(node.value, module_env)
                except Unsupported:
                    pass
        for cls in (n for n in tree.body if isinstance(n, ast.ClassDef)):
            total += 1
            try:
                check_id, types, path, negative, values, missing = port(cls, module_env)
                if check_id in HAND:
                    continue
                if missing not in ("PASSED", "FAILED"):
                    raise Unsupported("missing result " + str(missing))
                any_value = any(v is ANY for v in values)
                listed = ", ".join(value(v) for v in values if v is not ANY)
                rules[check_id] = (
                    f'        {text(check_id)} => .Some(Rule {{\n'
                    f'            types: [{", ".join(text(t) for t in types)}],\n'
                    f'            path: {text(path)},\n'
                    f'            negative: {str(negative).lower()},\n'
                    f'            values: [{listed}],\n'
                    f'            any_value: {str(any_value).lower()},\n'
                    f'            absent: {".Pass" if missing == "PASSED" else ".Fail"},\n'
                    f'        }}),\n', os.path.basename(file))
            except (Unsupported, KeyError) as e:
                skipped[str(e).split(" ")[0]] += 1

    order = sorted(rules, key=lambda i: (i.rsplit("_", 1)[0], int(i.rsplit("_", 1)[1])))
    with open(out, "w", newline="\n") as f:
        f.write("/// Generated by gen_checks.py from checkov 3.4.20 (Apache-2.0, see NOTICE); do not edit.\n"
                "/// Sources: terraform/checks/resource/aws/*.py, one class per id below:\n")
        for i in order:
            f.write(f"///   {i}  {rules[i][1]}\n")
        f.write("namespace tfscan\n\npub fn table_ids() -> Vec<str> {\n    [\n")
        for i in order:
            f.write(f'        "{i}",\n')
        f.write("    ]\n}\n\npub fn table_rule(id: str) -> Option<Rule> {\n    match id {\n")
        for i in order:
            f.write(rules[i][0])
        f.write("        _ => .None,\n    }\n}\n")
    print(f"ported {len(order)} of {total} AWS resource check classes; not ported: {dict(skipped)}")


if __name__ == "__main__":
    main()
