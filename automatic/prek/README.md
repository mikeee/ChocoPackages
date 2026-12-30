# ![prek Logo](https://cdn.jsdelivr.net/gh/mikeee/ChocoPackages/icons/prek.png "prek Logo") [prek](https://chocolatey.org/packages/prek)

prek is a fast Git hook manager written in Rust, designed as a drop-in alternative to [pre-commit](https://pre-commit.com/).

It runs hooks on your code before you commit changes, on demand, or in CI. Hooks can format files, catch lint errors, detect secrets, or run any other command your project defines. prek also installs and manages the tools and dependencies they need.

## Features

- A single binary with no runtime dependencies.
- Compatible with existing pre-commit configurations and hooks.

## Getting Started

In a repository that already has a `.pre-commit-config.yaml`:

``` bash
prek install
prek run --all-files
```

See the [documentation](https://prek.j178.dev/) for configuration and further usage.

**NOTE**: This package is automatically updated. If it is out of date and there is no newer package submitted, please use the `Contact Maintainers` functionality to alert me.
