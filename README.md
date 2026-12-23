# Django Task Manager – AWS CI/CD Deployment
A Django Task Manager application deployed on AWS EC2 using Jenkins CI/CD. Implements GitHub webhook-based automated deployments, Dockerized Jenkins, SSH, Gunicorn and Nginx.

# Django Task Manager – AWS CI/CD Deployment

A Django-based Task Manager application deployed on AWS EC2 using an automated CI/CD pipeline with Jenkins and GitHub Webhooks.

This project demonstrates how to automate application deployment from GitHub to an AWS EC2 instance using Jenkins, SSH and rsync.

## Architecture

```text
Developer
   |
   | Git push
   v
GitHub Repository
   |
   | GitHub Webhook
   v
Jenkins (Docker on EC2)
   |
   | Pipeline execution
   | Checkout source code
   | SSH + rsync
   v
AWS EC2 – Django Application
   |
   | Install dependencies
   | Run migrations
   | Collect static files
   | Restart Gunicorn
   v
Nginx
   |
   v
Django Task Manager
```

## Technologies Used

- **Application:** Python, Django
- **Cloud:** AWS EC2
- **CI/CD:** Jenkins Pipeline, GitHub Webhooks
- **Containerization:** Docker (for Jenkins)
- **Web Server:** Nginx
- **Application Server:** Gunicorn
- **Deployment:** SSH, rsync
- **Version Control:** Git, GitHub
- **Database:** PostgreSQL (if applicable to your current deployment)

## AWS Infrastructure

The deployment uses two EC2 instances:

**1. Jenkins Server**
- Jenkins running inside a Docker container.
- Jenkins Pipeline for automated deployments.
- GitHub webhook integration.
- SSH-based deployment to the application server.

**2. Django Application Server**
- Django application deployed directly on EC2.
- Python virtual environment for dependencies.
- Gunicorn as the application server.
- Nginx as the reverse proxy.

## CI/CD Workflow

1. Developer pushes code changes to GitHub.
2. GitHub webhook notifies Jenkins.
3. Jenkins automatically triggers the Pipeline job.
4. Jenkins checks out the latest source code.
5. Jenkins connects to the application EC2 through SSH.
6. rsync transfers application files.
7. Deployment script installs dependencies.
8. Django database migrations are applied.
9. Static files are collected.
10. Gunicorn is restarted.
11. Application health is verified.

## Repository Components

```text
repository/
│
├── Jenkinsfile
├── README.md
└── <django-project-folder>/
    ├── manage.py
    ├── requirements.txt
    ├── deploy/
    │   └── deploy.sh
    └── ...
```

Adjust this structure to match the actual location of your files.

## Key Implementation Highlights

- Automated deployment triggered by GitHub pushes.
- Jenkins hosted in Docker on a separate EC2 instance.
- Secure SSH-based communication between EC2 instances using private networking.
- Automated dependency installation and Django migrations.
- Gunicorn service restart after deployment.
- Nginx integration for serving the application.

## Security Considerations

- Application secrets and database credentials are maintained outside the Git repository.
- SSH access is restricted using security groups.
- Private IP communication is used between EC2 instances.
- Jenkins credentials are used for deployment authentication.

## Future Enhancements

- Automated unit testing before deployment.
- Deployment notifications.
- Rollback strategy.
- HTTPS configuration.
- Infrastructure provisioning using Terraform.
- Monitoring and centralized logging.

## Author

Developed as a hands-on AWS and DevOps learning project to implement an end-to-end Django CI/CD deployment workflow.
