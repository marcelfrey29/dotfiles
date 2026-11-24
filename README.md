# Dotfiles

[![Dependabot Updates](https://github.com/marcelfrey29/dotfiles/actions/workflows/dependabot/dependabot-updates/badge.svg)](https://github.com/marcelfrey29/dotfiles/actions/workflows/dependabot/dependabot-updates)
[![SAST](https://github.com/marcelfrey29/dotfiles/actions/workflows/SAST.yml/badge.svg)](https://github.com/marcelfrey29/dotfiles/actions/workflows/SAST.yml)

> [!CAUTION]
> Installing the dotfiles will **override** some system configurations and certain files in your file system, for example in your home directory or your VS Code configuration.\
> **As with every script, make sure you understand the impact before executing it.**

> [!IMPORTANT]
> Currently all scripts only make sure that the packages that are defined in the list are installed.
> The package list **does not represent the target state** which means that installed packages that are no longer of the list are **not** removed.\
> If you want to remove a package that was removed from the list, uninstall it manually.

## Tenets

- Support for macOS, Linux, and VS Code Devcontainers
    - Work seamlessly across different operating systems and projects
    - Dev Containers must work out of the box (_see security_)
- Security as job zero
    - Force and prefer Dev Containers: Don't install programming languages, runtimes, and tools on the main OS
        - Limit the impact of Supply Chain Attacks against OSS dependencies (e.g. malware, credential theft)
        - Limit the radius of AI Agents / Autonomuous Systems (e.g. prevent out-of-project files access, limit impact of prompt injections to project / dev container)
- Idempotency
    - It's possible to run the dotfiles installation scripts as often as needed

## Installation

To install the dotfiles, simply clone the repository and run one of the install scripts.

- `install-dotfiles.sh`: Minimal installation, ideal for Devcontainers (ocerrides shell configurations)
- `install-full-os.sh`: Full OS Setup and Application configuration (incl. VS Code & Zed config, use with caution)
- `install-full-os-with-personal.sh`: Like `install-full-os.sh` but with setup of home directory (Not recommended if you're not me)
- `install.sh`: Common entrypoint, links to `install-dotfiles.sh`

> [!NOTE]
> To install the dotfiles on your main OS, you must run the installation script from outside the Devcontainer.

### Manual Installation

> [!IMPORTANT]
> To use `git` on macOS, the XCode Command Line Tools are required: Run `xcode-select --install` and install them.

```bash
# Clone the Repository
git clone https://github.com/marcelfrey29/dotfiles.git

# Change to dofiles directory
cd dotfiles

# Minimal Installation, ideal for Devcontainers
./install.sh

# Full System and Application Configuration
./install-full-os.sh
```

### Development Containers Manager Dotfiles

The [Development Containers Manager (`dcm`)](https://github.com/marcelfrey29/development-containers-manager) can automatically setup dotfiles in Devcontainers.
For automatic setup, simply add the following line to your configuration stored in `~/.devcontainer/dcm-config.json`.

```json
{
    "dotfiles": { "repo": "https://github.com/marcelfrey29/dotfiles", "path": ".dotfiles" }
}
```

### VS Code Dotfiles

VS Code Dev Containers support Dotfiles out of the box.
Simply add the following configuration to your VS Code Settings.
With this settings applied, VS Code will automatically clone the dotfiles repository into the Dev Container and run the install script.

```json
{
    "dotfiles.repository": "https://github.com/marcelfrey29/dotfiles",
    "dotfiles.targetPath": "~/.dotfiles"
}
```

## Documentation: Features & Configuration

- [Dev Container Setup](docs/devcontainer.md)
- [Acces Docker on Host from inside a Devcontainer](docs/docker-on-host-access.md)
- [Acces a remote Kubernetes Cluster](docs/remote-k8s-access.md)
- [Use Host SSH Keys and Config inside a Devcontainer](docs/share-ssh-keys-and-config.md)
- [OpenCode](docs/opencode.md)

## Components

### AI

Custom Agents, Skills, and Tools for OpenCode and VS Code / GitHub Copilot ([Docs](ai/README.md)).

## Credits

I got inspiration from following repositories:

- https://github.com/holman/dotfiles
- https://github.com/mathiasbynens/dotfiles
- https://github.com/paulirish/dotfiles

## Development

```bash
# Run SAST Scan locally
trivy fs --scanners vuln,secret,misconfig .
```
