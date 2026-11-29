# Contributing to Termicap

Thank you for your interest in Termicap. Bug reports, fixes, features, documentation and
conformance shims are all welcome.

## How to take part

- **Open an issue first for anything non-trivial.** Describe the change so that the direction
  is agreed before code is written. A typo fix can go straight to a pull request.
- **Pull requests target `main`.** Keep one pull request open at a time per change, and link
  the related issue in its description.
- **Contributions are signed off under the Developer Certificate of Origin (DCO) 1.1, not a
  Contributor License Agreement.** Every commit carries a `Signed-off-by` line. See the next
  section.
- **Generative-AI tools are allowed.** The rules are in [AI_POLICY.md](AI_POLICY.md): a human
  opens the pull request and owns every line, substantial AI use is declared in the pull request
  description, and commits carry no AI trailer.
- **Security problems are never reported in a public issue or pull request.** The repository has
  no `SECURITY.md` yet: report them privately to the maintainer at `contact@adarium.dev`, the
  address listed in `alire.toml`.

## Building and checking

```bash
alr build                                # the library, from the repository root
cd tests && alr build && ./bin/termicap_tests
./tools/format_code.sh                   # gnatformat on the library sources of termicap.gpr
```

The full list of gates, and what is not enforced yet, is in
[AI_POLICY.md](AI_POLICY.md#quality). The build and test commands are also in the README.

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/):

```
type(scope): short description

Longer explanation if needed.
```

Types: `feat`, `fix`, `refactor`, `build`, `ci`, `chore`, `docs`, `style`, `perf`, `test`.

## Developer Certificate of Origin (DCO)

Contributions are accepted under the [Developer Certificate of Origin](DCO) 1.1. By signing off a
commit you certify the clauses of the [`DCO`](DCO) file for that commit.

- Sign off every commit with `git commit -s`. The line added is:

  ```
  Signed-off-by: Your Name <you@example.com>
  ```

- The name and the address must match the commit author (`git config user.name` and
  `git config user.email`).
- Sign off with a known identity: anonymous contributions are not accepted.
- The sign-off does not change the licence: a contribution stays under Apache-2.0 WITH
  LLVM-exception ([LICENSE](LICENSE)).
- The `DCO` check runs on pull requests only (`tools/ci/check_dco.sh`, run from the base branch).
  It verifies that every non-merge commit of the pull request carries a `Signed-off-by` line whose
  name and address equal the commit author's, ignoring letter case. It lists each commit that does
  not match.

To fix a missing sign-off:

- Last commit only: `git commit --amend -s --no-edit`.
- Every commit of the branch: `git rebase --signoff main`, then `git push --force-with-lease`.

## Pull request checklist

The pull request template in `.github/pull_request_template.md` lists the checks. Fill in its
AI use section as described in [AI_POLICY.md](AI_POLICY.md#disclosure).
