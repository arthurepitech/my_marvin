# my_marvin

A Jenkins server configured entirely as code and run in Docker. Users, roles, plugins and jobs
are all defined in files, so the whole server can be rebuilt from scratch with one command.

The goal of the project was to automate the setup of a CI server: no clicks in the web
interface, everything versioned and reproducible.

## Features

- Jenkins in Docker, with the setup wizard disabled.
- **Configuration as Code** (JCasC, `my_marvin.yml`): local users, a system message, and four
  roles with different permissions through role based access control.
- **Jobs as code** with Job DSL (`job_dsl.groovy`): a `Tools` folder with a job that clones a
  repository, and a `SEED` job that creates a build job for any GitHub repository. Each
  generated job polls the repository every minute and runs `make` and `make tests_run`.
- Plugins installed from `my_marvin_plugins.txt`, and the C toolchain with Criterion installed
  in the image so that C projects can be built and tested.
- Passwords are read from environment variables, never written in the configuration.

## Run

Requirements: Docker with Compose.

```bash
cp .env.example .env    # then set the four passwords
docker compose up --build
```

Jenkins is then available at http://localhost:8080.

## About

Epitech project (DevOps module, 2024). I wrote all of its commits.
