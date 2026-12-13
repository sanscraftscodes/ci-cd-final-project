# Counter API · Continuous integration

A Flask exercise based on the IBM Skills Network CI/CD course. The service stores counters in memory. Restarting it resets state.

## Run the nine route tests

Use Python 3.11 in an activated virtual environment.

```sh
python -m pip install Flask==3.1.2 ruff==0.11.12
python -m ruff check --select E9,F63,F7,F82 service tests
python -m unittest discover -s tests -v
```

The [suite](tests/test_routes.py) checks health, creation, duplicate names, reads, updates, missing counters and deletion.

## Try the container

```sh
docker build -t counter-api .
docker run --rm -p 127.0.0.1:8000:8000 counter-api
```

In a second terminal, use `curl http://127.0.0.1:8000/health`. Expect HTTP 200 and a JSON status of OK. Create a named counter with `curl -X POST http://127.0.0.1:8000/counters/demo`, then increment it with PUT to the same URL.

## Automation

- [GitHub Actions](.github/workflows/workflow.yml) runs lint and tests, builds the image and checks its health locally on the runner.
- [Tekton](.tekton/tasks.yml) provides a v1 Task for lint and tests. Bind a checked-out repository to the source workspace on a Tekton cluster.
- The container installs runtime packages only. The original course dependency list is retained for reference. No registry push or deployment is configured.

<details>
<summary>Original course instructions and attribution</summary>

# CI/CD Tools and Practices Final Project Template

This repository contains the template to be used for the Final Project for the Coursera course **CI/CD Tools and Practices**.

## Usage

This repository is to be used as a template to create your own repository in your own GitHub account. No need to Fork it as it has been set up as a Template. This will avoid confusion when making Pull Requests in the future.

From the GitHub **Code** page, press the green **Use this template** button to create your own repository from this template.

Name your repo: `ci-cd-final-project`.

## Setup

After entering the lab environment you will need to run the `setup.sh` script in the `./bin` folder to install the prerequisite software.

```bash
bash bin/setup.sh
```

Then you must exit the shell and start a new one for the Python virtual environment to be activated.

```bash
exit
```

## Tasks


## License

Licensed under the Apache License. See [LICENSE](/LICENSE)

## Author

Skills Network

## <h3 align="center"> © IBM Corporation 2023. All rights reserved. <h3/>

</details>
