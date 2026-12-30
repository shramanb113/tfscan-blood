# tfscan

[![language: Blood](https://img.shields.io/badge/language-Blood-8B0000?style=for-the-badge)](https://github.com/anomalyco/blood)

A checkov-compatible scanner for AWS Terraform, written in [Blood](https://github.com/anomalyco/blood).
**About 150 times faster than checkov** on the same 375 checks ([how this was measured](#speed)).

**[Read the write-up](WRITEUP.md):** how the port works, how it was checked and where it falls short.

Blood is so new that GitHub can't highlight it yet, so the `.blood` files show up as plain text.

https://github.com/user-attachments/assets/02cfb83b-8802-4eea-ac25-331e27c10589

Try it on Linux x86_64 (glibc 2.34 or newer), no Blood install needed:

```sh
curl -L https://github.com/shramanb113/tfscan-blood/releases/download/v0.1.0/tfscan-linux-x86_64.tar.gz | tar -xz
./tfscan-linux-x86_64/tfscan -d path/to/terraform
```

It is experimental. It covers part of checkov, so run it beside checkov, not instead of it. The released
binary, hook and action below are v0.1.0, which has fewer checks and options than this source.

## Use it as a pre-commit hook

Add this to `.pre-commit-config.yaml`, then run `pre-commit install`:

```yaml
repos:
  - repo: https://github.com/shramanb113/tfscan-blood
    rev: 0b9508e262fdaba75b3181af8a7236727003168d
    hooks:
      - id: tfscan
```

It scans the whole repository, so local modules resolve, and blocks the commit only for findings in
the `.tf` files you are committing. A change that makes an unchanged file fail (a new variable
default, say) is not caught, so keep a full scan in CI. It downloads the Linux x86_64 release and
checks its SHA-256. Elsewhere, set `TFSCAN_BIN` to your own build. To run only some checks, add
`args: [--check, "CKV_AWS_24,CKV_AWS_3"]`.

## Use it as a GitHub Action

Linux x86_64 runners only:

```yaml
- uses: actions/checkout@v4
- uses: shramanb113/tfscan-blood@9deb83c26e30353a4bc9bc3c0b56538675f4eef4
  with:
    directory: .        # optional
    soft-fail: "false"  # "true" reports findings without failing the job
```

Each finding is marked as an error on its file. Add `checks: CKV_AWS_24,CKV_AWS_3` to run only some.

## What it does

- The 375 AWS checks checkov 3.4.20 writes in Python for Terraform resources, data sources and providers
  (`CKV_AWS_*`), under the same IDs. Its graph checks (`CKV2_AWS_*`) are not included
- Local modules, `count`, `for_each`, `checkov:skip` comments and `.tf.json`
- `--watch`: re-scans when a file changes and prints what is new or fixed

## Speed

Same 375 checks on 861 `.tf` files (five `terraform-aws-modules` repositories and `terragoat`),
one tool at a time, WSL2 Ubuntu:

| Tool | Time |
|---|---|
| tfscan (three runs) | 3.1 to 3.5 s |
| checkov 3.4.20 (one run) | 533 s |

About 150 times faster on this set, using about 150 MB of memory to checkov's 1 GB. These files were used while developing the scanner, so the
timing set is not the same as the set used for the match numbers below.

## Build and run

Needs Blood 0.0.22 or a compatible toolchain.

```sh
blood build --release -o tfscan
./tfscan -d path/to/terraform
./tfscan -d path/to/terraform --watch
./tfscan --list
```

| option | what it does (as in checkov) |
|---|---|
| `-d <dir>` | scan a directory tree |
| `-f <file>...` | scan only these files, without resolving modules; repeatable |
| `--check ID,ID` | run only these checks |
| `--skip-check ID,ID` | leave checks out; `*` and `?` match |
| `--skip-path <pattern>` | leave out paths matching a regular expression; repeatable, not used with `-f` |
| `--soft-fail` | exit 0 even when checks fail |
| `-o lines` | one `ID VERDICT file resource` line per result, for scripts (not a checkov option) |

The default output is a report laid out like checkov's: totals, then each result with its check name,
resource, file and line range, the calling module block, the code of a failed block and the reason
given in a `checkov:skip` comment. It has no colour, and no guide links: checkov 3.4.20 has none when
run offline. `--skip-path` patterns support literals, `.`, classes, groups, `|`, `*`, `+`, `?`, `^`
and `$`; a pattern using anything else is matched as plain text only.

A release up to v0.1.0 has only `-d`, `--check`, `--watch`, `--list` and `--parse-only`, and always
prints the line format.

Exit code: `0` all passed, `1` findings, `2` error.

## How close is it to checkov?

Compared with checkov 3.4.20 on eight `terraform-aws-modules` repositories that were not used to fix the scanner
(rds-aurora, opensearch, batch, memory-db, elb, step-functions, eventbridge, fsx; 224 files):

| checkov findings | matched | missed | extra in tfscan |
|---|---|---|---|
| 1360 | 1339 (98%) | 21 | 198 |

That is 198 results, mostly passes, that tfscan reports and checkov does not (13% of tfscan's 1537).

Many of the checks never meet a matching resource in real projects we tried, and are tested only on small fixtures.
`tests/run.sh ./tfscan` checks the fixtures under `tests/` against the results checkov gives for them.

Check it on your own code:

```sh
pip install checkov==3.4.20
python3 compare.py -d path/to/terraform --checkov "$(command -v checkov)" --tfscan ./tfscan
```

## Not supported

- checkov's variable renderer and graph engine (the main source of mismatches)
- Graph checks (`CKV2_*`) and custom policies
- Remote and registry modules
- Providers other than AWS

## Credits and licence

Apache-2.0. Checks and parts of the loading logic are ported from
[checkov](https://github.com/bridgecrewio/checkov) (Apache-2.0); see [NOTICE](NOTICE) for which files.
The parser in `hcl/` is a modified copy of [blood-hcl](https://github.com/travisjeffery/blood-hcl)
by Travis Jeffery (MIT); see [hcl/LICENSE](hcl/LICENSE).

This project is not affiliated with checkov, Bridgecrew or Palo Alto Networks.
