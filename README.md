# GitHub → Jenkins Integration Demo

## Overview

This project demonstrates GitHub and Jenkins integration using webhooks. Every push to the `main` branch triggers a Jenkins freestyle job automatically, enabling a simple continuous integration flow for DevOps automation labs.

The demo includes:
- Jenkins prerequisite installation script
- Jenkins freestyle job configuration (primary demo)
- GitHub webhook setup
- Automatic job trigger on `main` branch pushes
- Optional sample pipeline code for future automation labs

![Jenkins Dashboard](screenshots/jenkins-dash.png)

## Prerequisites

This repository includes `java-wget-jenkins-git-install.sh`, a shell script designed for DNF-based Linux distributions. It installs:
- Java 21 OpenJDK
- Git
- wget
- Jenkins

Run the installer with:

```bash
sudo bash java-wget-jenkins-git-install.sh
```

After the script completes, verify Jenkins is running:

```bash
sudo systemctl status jenkins
```

Then open:

```text
http://<jenkins-host>:8080
```

> Replace `<jenkins-host>` with your server IP or hostname.

## Jenkins Freestyle Job Setup

1. Open Jenkins in your browser and log in as an administrator.
2. Click `New Item`.
3. Enter a job name such as `github-webhook-demo`.
4. Select `Freestyle project` and click `OK`.
5. Under `Source Code Management`, choose `Git`.
6. Enter your repository URL.
7. Set `Branch Specifier` to `*/main`.
8. Under `Build Triggers`, enable `GitHub hook trigger for GITScm polling`.
9. Under `Build`, add an `Execute shell` step and provide your build commands.
10. Save the job.

![Jenkins Freestyle Job Configuration](screenshots/gitscm-job-configure.png)

### Example build step

```bash
#!/bin/bash
set -e

echo "Starting CI build..."
# Add your actual build/test commands here
mvn -version || true
./gradlew clean build || true

echo "CI build finished."
```

## GitHub Webhook Setup

1. Open your GitHub repository.
2. Go to `Settings` > `Webhooks`.
3. Click `Add webhook`.
4. Set the `Payload URL` to:

```text
http://<jenkins-host>:8080/github-webhook/
```

5. Set `Content type` to `application/json`.
6. Optionally add a webhook secret for security.
7. Select `Just the push event`.
8. Click `Add webhook`.

When GitHub receives a push to `main`, the webhook notifies Jenkins and the configured job runs automatically.

![GitHub Webhook Deliveries](screenshots/git-webhook-deliveries.png)

## Sample Jenkins Pipeline Reference

This project demonstrates a Jenkins freestyle job configuration. The following `Jenkinsfile` is included only as an optional reference for future pipeline-based labs; the current integration uses freestyle jobs.

```groovy
pipeline {
  agent any

  triggers {
    githubPush()
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build') {
      steps {
        sh 'echo "Building application..."'
        sh './gradlew clean build'
      }
    }

    stage('Test') {
      steps {
        sh 'echo "Running tests..."'
        sh './gradlew test'
      }
    }
  }

  post {
    success {
      echo 'Build completed successfully.'
    }
    failure {
      echo 'Build failed. Review console output.'
    }
  }
}
```

## Validation

- Push a commit or merge to the `main` branch.
- Confirm GitHub webhook delivery success in repository settings.
- Verify Jenkins received the webhook and started the job.
- Check the Jenkins console output for success.

![Jenkins Job Console Output](screenshots/jenkins-job(triggered by git)-console-output.png)
![Successful Job Status](screenshots/job-success-status.png)

## Best Practices

- Use the `main` branch filter to scope CI to production-ready code.
- Secure GitHub webhooks with a secret token.
- Store Jenkins credentials and repository access tokens securely.
- Keep build and test commands in version-controlled pipeline code where possible.

## Notes

- This repository is intended for DevOps lab demonstrations of GitHub-to-Jenkins CI integration.
- The installer script covers prerequisite setup so you can focus on webhook and job configuration.
- For security, update Jenkins and plugins regularly and limit webhook access to trusted sources.
