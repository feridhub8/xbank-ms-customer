# xbank-ms-customer

Customer service of the XBank project: registration and customer profiles.

Specs and changes for this repository live in the `xbank-specs` repository.

## Requirements

JDK 25 must be installed. Gradle finds it by itself, even when the terminal uses another Java version.

## Build, test, and run

```bash
./gradlew build
./gradlew test
./gradlew bootRun
```

`build` also runs the tests. `bootRun` starts the service on `http://localhost:8081`.

## Graphify

[Graphify](https://pypi.org/project/graphifyy/) builds a knowledge graph of this repo in `graphify-out/`, which is not committed. The `graphify` command must be on your `PATH`.

After cloning the repo:

1. Run `graphify hook install`.
2. Remove the `graphify-out/graph.json` rule it adds to `.gitattributes`, and delete the file if nothing else is left in it.
3. Run `/graphify` in Claude Code to build the graph.

The git hooks skip Markdown files. After changing them, run `/graphify --update`.
