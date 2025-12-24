# Replicate My Setups

Main Setup scripts for Windows, Debian/Ubuntu based Linux distros and for Fedora (which I am using now)

Dot files for customization (initially KDE Plasma but eventually other DEs)

Server specific setup script

## Linting Windows batch scripts

The Windows setup scripts under `WINFILES/` can be linted with the [blinter](https://pypi.org/project/blinter/) package.

1. Install the development dependency:
   ```bash
   pip install -r requirements-dev.txt
   ```
2. Run the linter against all batch files:
   ```bash
   make lint-batch
   ```

Blinter currently reports known issues in the existing scripts and will exit with a non-zero status until they are addressed. Use `make lint-batch || true` if you only want to review the report without failing your shell.
