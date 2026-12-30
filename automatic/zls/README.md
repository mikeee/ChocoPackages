# ![ZLS Logo](https://cdn.jsdelivr.net/gh/mikeee/ChocoPackages/icons/zls.png "ZLS Logo") [zls](https://chocolatey.org/packages/zls)

ZLS is a non-official implementation of the [Language Server Protocol](https://microsoft.github.io/language-server-protocol/) for [Zig](https://ziglang.org/). It provides developers with IDE features in their editor.

## Features

- Completions, hover and diagnostics
- Go to definition/declaration, find references and rename symbol
- Workspace and document symbols
- Formatting based on `zig fmt`
- Semantic token highlighting and inlay hints
- Code actions

## Getting Started

ZLS needs Zig, which this package does not install. The Zig and ZLS versions should be kept in sync: use a tagged release of Zig with the same minor version as ZLS, for example Zig 0.17.x with ZLS 0.17.x. Zig is available as the [zig](https://chocolatey.org/packages/zig) package.

See the [installation guide](https://zigtools.org/zls/install/) for editor setup and version compatibility.

**NOTE**: This package is automatically updated. If it is out of date and there is no newer package submitted, please use the `Contact Maintainers` functionality to alert me.
