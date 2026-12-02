# Docker Phira MP

This is [Phira Multiplayer][phira-mp] server docker image.

## Docker Compose

```yml
services:
  phira_mp:
    container_name: phira_mp
    image: ghcr.io/docker-collection/phira-mp:latest
    ports:
      - 8080:12346
    # environment:
    #   PORT: 12346
    #   RUST_LOG: info
    # volumes:
    #   - ./server_config.yml:/app/server_config.yml:ro
    #   - ./log:/app/log
```

## Configuration

| Environment | Default | Description                                         |
| ----------- | ------- | --------------------------------------------------- |
| `PORT`      | `12346` | Listening port (same as upstream `--port` argument) |
| `RUST_LOG`  | `info`  | Log level printed to stdout                         |

The server reads `server_config.yml` from `/app`. Mount it to set the monitor user IDs:

```yml
monitors:
  - 2
```

Logs are also written hourly to `/app/log`. If you bind mount this folder, make sure it is writable by UID `65532`.

## Reference

- [Phira][phira]
- [TeamFlos/phira-mp][phira-mp]

[phira]: https://github.com/TeamFlos/phira
[phira-mp]: https://github.com/TeamFlos/phira-mp
