# I gave a pre-alpha language a real job

[Blood](https://github.com/anomalyco/blood) calls itself "a stupidly fast language for building
anything". It's also in early pre-alpha. I wanted to see what happens if you ask it to do something
that isn't a demo.

So I ported part of checkov, the Terraform security scanner, into it. I called it
[tfscan](https://github.com/shramanb113/tfscan-blood).

On 861 Terraform files, running the same 375 checks, tfscan finished in about 3 seconds. checkov
took about 9 minutes.

Before you get excited about that: it isn't a fair fight. checkov does a lot more work than my port
does. I'll get to it.

## What it can do

It has all 375 AWS checks that checkov writes in Python, under the same IDs, so you can line the
two up. It follows local modules, handles `count` and `for_each`, respects `checkov:skip` comments
and reads `.tf.json`. The everyday options are there too: `--skip-check`, `--soft-fail`, `-f` and
`--skip-path`, plus a report laid out like checkov's.

There's also a `--watch` mode, which I didn't take from checkov. Save a file and it tells you what
you just broke, or fixed.

It's about 9,000 lines of Blood, and 2,700 of those are generated tables. I didn't write the HCL
parser. That's a modified copy of [blood-hcl](https://github.com/travisjeffery/blood-hcl) by Travis
Jeffery.

## How it works

First it loads your `.tf` files, pulls in local modules and expands the loops.

Then it works out what it can: variables, locals, module outputs. If it can't resolve something, it
keeps the raw text and moves on.

Then it runs the checks. A lot of checkov's checks boil down to "look at this attribute, is it set
right?", so a small Python script turns those into a table and one evaluator runs them all. The
trickier ones, like security groups and IAM policies, are ported by hand. The IAM analysis checks
use a table of AWS actions generated from the same policy_sentry data checkov uses.

## About that speed

tfscan ran three times, between 3.1 and 3.5 seconds. checkov 3.4.20 ran once, at 533 seconds. Same
machine (WSL2 Ubuntu), one tool at a time.

Now the catches. checkov builds a graph of your whole project and renders variables far more
carefully than I do. I used these same files while building tfscan. And I haven't profiled either
one, so I can't tell you how much of the gap is Blood and how much is me doing less.

## Is it right, though?

A fast scanner that gives wrong answers is useless. I ran both on eight `terraform-aws-modules`
repos I hadn't used to fix anything, 224 files in all.

checkov reported 1,360 findings. tfscan matched 1,339 of them (98%) and missed 21. It also
reported 198 that checkov didn't, mostly passes, which is 13% of everything tfscan reported there.
That's the weak spot, and most of the trouble comes from the part I didn't port, the variable
renderer and graph engine.

One more thing: plenty of the 375 checks never ran into a matching resource in the real projects I
tried. Those have only been tested on tiny examples set up for them.

## What it can't do

No graph checks (`CKV2_*`), no custom policies, no remote or registry modules and nothing outside
AWS. Please don't swap checkov out for
it. Run both.

I'm not done with it. I'll keep developing tfscan, and the goal is to make it as good as checkov.

## How I built it

With Claude Code, a coding agent. Blood isn't a language you sit down and learn by hand, the way
you'd learn Go. The way I see it, it's made for agents first: the repo ships a
[skill for coding agents](https://github.com/anomalyco/blood/tree/HEAD/skills/blood), and the
README hands you a prompt to paste into one. So I wrote it the way it's meant to be written.

You don't have to take the agent's word for anything, or mine. Both tools ran on the same input,
and you can do that yourself with `compare.py`.

## Try it

There's a Linux x86_64 binary, no Blood install needed. The released binary (v0.1.0) is older,
with fewer checks, so build from source for everything above. Both commands are in the
[README](https://github.com/shramanb113/tfscan-blood). If it disagrees with checkov on your code,
I'd love to see that case.

I'm looking for an internship in infrastructure, security or compilers. If that's your world, say
hi.
