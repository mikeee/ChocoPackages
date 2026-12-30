# ![amd-ryzen-master Logo](https://cdn.jsdelivr.net/gh/mikeee/ChocoPackages/icons/amd-ryzen-master.png "amd-ryzen-master Logo") [amd-ryzen-master](https://chocolatey.org/packages/amd-ryzen-master)

AMD Ryzen Master is a tool for enthusiast users who:

‒ Use the controls to experiment with processor and system configurations

‒ May with to use their system outside of the normal warrantied range of operation

‒ Attempt to further optimize general performance or performance of a specific application or set of tasks

‒ Accept the risk that some control settings may result in lower performance or system instability

## Which version do I need?

Each version of Ryzen Master only supports some CPUs. AMD currently lists:

| CPU | Version |
|---|---|
| Ryzen 5000 Series processors and later | 3.1.2.5621 |
| Ryzen 3000 Series to 4000 Series processors | 2.14.3.5040 |
| Ryzen 2000 Series processors and earlier | 2.13.1.3097 |

The latest version is installed by default. For an older CPU, install the version listed for it and pin it, so that `choco upgrade all` doesn't replace it:

    choco install amd-ryzen-master --version VERSION --allow-downgrade
    choco pin add --name amd-ryzen-master

**NOTE**: This package is automatically updated. If it is out of date and there is no newer package submitted, please use the `Contact Maintainers` functionality to alert them.
