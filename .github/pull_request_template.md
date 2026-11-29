## Summary

<!-- What changes, and why. -->

Related issue: <!-- #number, or "none" with a short justification -->

## AI use

See AI_POLICY.md. Declare substantial use; trivial autocompletion needs no declaration.

- [ ] None: no generative-AI tool was used for this change
- [ ] Assisted: an AI tool helped with part of the change, listed below
- [ ] Mostly generated: a `Human summary` is written at the top of this description

Tools: <!-- for example Claude Code or Claude Opus; no version needed -->

- [ ] I can explain every line of this change and I have tested it

## Checks

- [ ] `alr build` in the repository root gives no compiler warning
- [ ] The test suite passes: `cd tests && alr build && ./bin/termicap_tests`
- [ ] A test covers the change; a bug fix comes with a regression test where one fits
- [ ] `./tools/format_code.sh` has been run if the library sources of `termicap.gpr` changed
- [ ] New Ada files carry the SPDX licence header
- [ ] Platform-specific code (`src/posix/`, `src/windows/`) is tested on the platform(s)
  concerned, or the description says it is not
- [ ] SPARK: if contracts changed, the description explains them and states whether
  `gnatprove` was run
- [ ] Requirements or `@relation` annotations changed: `tools/generate_trace_matrix.sh` was
  run and its output reviewed
- [ ] Documentation updated (README, `docs/`) for a user-visible or API change
- [ ] Commit messages follow Conventional Commits
- [ ] All commits are signed off (DCO): `git commit -s` (see CONTRIBUTING.md)
