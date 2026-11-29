# AI use policy

Termicap accepts contributions made with generative-AI tools. This page states what is
allowed, what must be declared, and who is responsible. It applies to human contributors
and to agents.

## Transparency

A substantial part of Termicap is drafted with generative-AI tools: Ada source, tests,
examples, ADRs, requirements, and documentation. The main tool so far is Claude Opus.
The detection algorithms themselves are not model inventions: they come from a survey of
established terminal-capability libraries in other ecosystem (`supports-color` and
`terminal-size` in Rust/Node.js, `termenv` in Go, `rich` and `blessed` in Python, `chafa`
in C, `JLine` in Java, and others), cross-checked against published terminal specifications
and consolidated into the StrictDoc requirements under `docs/requirements/`. The AI was used
to translate that prior art into idiomatic Ada/SPARK and to scaffold the tests and docs
around it.

Every committed change is reviewed, tested, and owned by a human. The AI is a tool, not an
author.

## What is allowed

You may use generative-AI tools for code, tests, documentation, and debugging.

## Ownership

The human who opens a pull request is its author and is responsible for it. That person
must understand every line, explain it, and defend it in review. "The model wrote it" is
not an answer to a review comment.

The human signs off the commits under the [Developer Certificate of Origin](DCO). A tool
never signs off, and a tool is never listed as an author.

## Disclosure

Declare each substantial use of AI in the pull request description, with the tool.
Substantial use includes whole functions, generated tests, refactorings, new architecture,
and documentation text. Trivial autocompletion and renames do not need a declaration.

If a pull request is mostly generated, it starts with a `Human summary` written by the
contributor: what the change does, why it is made, and how it was checked.

Commits carry no AI trailer. Do not add `Assisted-by`, `Generated-by`, `Co-authored-by`,
or a similar line to a commit message. The declaration belongs in the pull request.

## Quality

The same gates apply to every change. The gates that exist in this repository are:

- `alr build` in the repository root, with no compiler warning (the build enables
  `-gnatwa`; warnings are not errors);
- the test suite: `cd tests && alr build && ./bin/termicap_tests`, which must pass;
- `./tools/format_code.sh` (gnatformat) when the library sources of `termicap.gpr` change;
- `tools/generate_trace_matrix.sh` when requirements or `@relation` annotations change, with
  the regenerated matrix reviewed.

Two checks are not enforced by a tool yet. The coverage target is above 95 %, but no coverage
gate runs. The SPARK proof is not run end to end (see the README). When SPARK contracts change,
the author explains the contracts in the pull request description and states whether
`gnatprove` was run and what it proved.

Do not add defensive code to silence a tool. A rule is expressed as a precondition, a
subtype, or a proved invariant.

## Licensing

Termicap is licensed under Apache-2.0 WITH LLVM-exception (see [LICENSE](LICENSE)). The terms
of an AI tool must not restrict the use of its output. Do not submit output that reproduces
third-party code under a licence that is incompatible with Apache-2.0 WITH LLVM-exception. If
in doubt, do not submit it.

## Human communication

Issues, review comments, and discussions are written by a human. Translation and
proofreading with AI are allowed. Do not let an AI answer reviewers.

## Autonomous agents

An issue or a pull request opened by an autonomous agent or bot, with no named human behind
it, is closed without review. The exception is automation that a maintainer runs on their
own initiative.

## Volume and slop

Unreviewed prompt output is slop, and it is closed without review. Open one pull request
at a time. Discuss a large change in an issue first. A bug report includes a reproducer.
Report security problems in private, never in a public issue or pull request. The
repository has no `SECURITY.md` yet: until it does, report them to the maintainer at
`contact@adarium.dev`, the address listed in `alire.toml`.

## Enforcement

Maintainers first review the change as usual. If it needs work, they ask for a rework. If
the rework does not happen, they close the pull request. A repeated violation leads to a
block.

## Prior art

- Linux kernel: <https://docs.kernel.org/process/generated-content.html>
- LLVM: <https://llvm.org/docs/AIToolPolicy.html>
- OpenInfra: <https://openinfra.org/legal/ai-policy/>
- Apache Software Foundation: <https://www.apache.org/legal/generative-tooling.html>
- Alire, pull request 2221: <https://github.com/alire-project/alire/pull/2221>
