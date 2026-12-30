# xbank-ms-customer

Customer service of the XBank project: registration and customer profiles.

Specs and changes for this repository live in the `xbank-specs` repository.

## Environments

| Environment | Runs in | Spring profile | Address |
|---|---|---|---|
| local | IDE or Gradle | none | `http://localhost:8081` |
| dev | Docker (`docker-compose.dev.yml`) | `dev` | `ms-customer-dev:8081` on `xbank_network` |
| prod | Docker (`docker-compose.yml`) | `prod` | `ms-customer:8081` on `xbank_network` |

The containers open no port on the host machine.

## Requirements

JDK 25 must be installed. Gradle finds it by itself, even when the terminal uses another Java version.

## Build, test, and run

```bash
./gradlew build
./gradlew test
./gradlew bootRun
```

`build` also runs the tests. `bootRun` starts the service on `http://localhost:8081`.

## Run in Docker

Every machine that runs the containers needs the shared Docker network. Create it once:

```bash
docker network create xbank_network
```

Dev:

```bash
docker compose -f docker-compose.dev.yml up -d --build
docker compose -f docker-compose.dev.yml down
```

Prod:

```bash
docker compose up -d --build
docker compose down
```

Do not add `--remove-orphans` to any of these commands: it would also remove the other XBank containers, including PostgreSQL.

## Container tests

With dev and prod both running:

```bash
docker compose -f tests/docker-compose.yml run --rm tests
```

The command exits with an error if a test fails.

## Graphify

[Graphify](https://pypi.org/project/graphifyy/) builds a knowledge graph of this repo in `graphify-out/`, which is not committed. The `graphify` command must be on your `PATH`.

After cloning the repo:

1. Run `graphify hook install`.
2. Remove the `graphify-out/graph.json` rule it adds to `.gitattributes`, and delete the file if nothing else is left in it.
3. Run `/graphify` in Claude Code to build the graph.

The git hooks skip Markdown files. After changing them, run `/graphify --update`.
