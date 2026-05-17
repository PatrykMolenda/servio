# Servio

A lightweight service installation manager written in Lua. Servio allows you to install, uninstall, and list services provided as packages under the `services/` directory and provides a simple configuration mechanism.

## Features

- **Install**: install services with `servio install <service_name>`.
- **Uninstall**: remove services with `servio uninstall <service_name>`.
- **Auto-update**: optionally update the system before installing a service (configurable).

## Requirements

- **Lua**: a Lua interpreter available on the system (e.g. Lua 5.1 / 5.3).
- Access to system tools used by service installers (e.g. `apt`, `yum`, depending on platform).

## Installation / Usage

- Clone the repository or download the project files.
- Run commands from the project directory. Example commands:

```bash
lua servio install redis --port=6379
lua servio uninstall redis
lua servio list
```

- If you want you can also install servio as CLI command:

```bash
./install.sh
```

## Configuration

- Configuration file: `servio.cfg`.
- Example setting in the repo: `auto_update = true` — when set to `true`, Servio will attempt to update the system before installing a service.

## Project structure

- `servio.lua` — main entry script and command parser.
- `servio.cfg` — project configuration.
- `core/` — core libraries (e.g. `config.lua`, `fs.lua`, `parser.lua`, `platform.lua`, `system.lua`, `updater.lua`).
- `services/` — directory with service modules; each service should provide its own installer module, e.g. `services/redis/install.lua`.

## How to add a new service

1. Create a directory `services/<service_name>`.
2. Add an `install.lua` file (and optionally `uninstall.lua`) that implements `install(ctx)` / `uninstall(ctx)` according to the project's API. The `ctx` table includes `flags`, `platform`, `exec`, `fs`, and `config` among others.
3. Run `lua servio install <service_name>` to test the installer.

## Example

- Install the example `redis` service:

```bash
lua servio install redis --port=6379
```

## Contributing

Report issues and submit pull requests. Describe changes and test installers on target platforms.

## License

[Check LICENSE](LICENSE)
