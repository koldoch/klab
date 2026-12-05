# Contributing to klab

Thanks for your interest in contributing to klab! This document explains how to
get started, what to expect, and how to submit changes.

## Development setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/koldoch/klab.git
   cd klab
   ```

2. **Install dependencies (optional):**
   - `yamllint` for YAML validation: `pip install yamllint`
   - `shellcheck` for shell scripts: `apt install shellcheck`

3. **Run validation:**
   ```bash
   ./scripts/validate.sh
   ```

## Commit convention

We use [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` — new module or feature
- `fix:` — bug fix
- `docs:` — documentation only
- `ci:` — CI/CD changes
- `chore:` — maintenance, no functional change

Example: `feat(obs): add Loki deployment module`

## How to add a module

1. Create a directory under `modules/<category>/<name>/`.
2. Add a `README.md` with a status badge:
   - ✅ Tested — validated in production
   - 🟡 Example — based on experience, not yet validated
   - 🔴 Untested — theoretical
3. Add manifests, scripts, or configs.
4. Update `docs/modules.md` with the new module and its status.
5. Run `./scripts/validate.sh` to ensure no secrets or internal references.
6. Open a pull request.

## Pull request process

1. **Fork** the repository and create a feature branch:
   ```bash
   git checkout -b feat/my-module
   ```

2. **Make your changes** following the commit convention.

3. **Validate locally:**
   ```bash
   ./scripts/validate.sh
   ```

4. **Push and open a PR:**
   ```bash
   git push origin feat/my-module
   ```
   Then open a PR on GitHub.

5. **PR checklist:**
   - [ ] No real secrets, domains, IPs or personal data.
   - [ ] `./scripts/validate.sh` passes.
   - [ ] Documentation updated (`docs/modules.md` if new module).
   - [ ] Commit messages follow convention.

## Reporting bugs

Use the [bug report template](.github/ISSUE_TEMPLATE/bug_report.md). Include:
- Description of the problem.
- Steps to reproduce.
- Expected vs. actual behaviour.
- Environment (Kubernetes version, klab commit).

## Reporting security vulnerabilities

**Do not open a public issue.** See [SECURITY.md](SECURITY.md) for responsible disclosure.

## Code of conduct

This project follows the [Contributor Covenant](CODE_OF_CONDUCT.md). By
participating, you agree to uphold this code.

## License

By contributing, you agree that your contributions will be licensed under the
[MIT License](LICENSE).