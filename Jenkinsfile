
pipeline {
    agent any

    options {
        disableConcurrentBuilds()
        timestamps()
    }

    environment {
        APP_SERVER = '172.31.46.211'
        APP_USER = 'deploy'
        APP_DIR = '/opt/django-task-manager'
    }

    stages {

        stage('Checkout Code') {
            steps {
                echo 'Downloading source code from GitHub'
                checkout scm
            }
        }

        stage('Deploy to Django EC2') {
            steps {
                sshagent(credentials: ['django-deploy-key']) {

                    sh '''
                        set -e

                        echo "Testing SSH connection..."

                        ssh -o BatchMode=yes \
                            ${APP_USER}@${APP_SERVER} \
                            "echo SSH connection successful"

                        echo "Copying Django code..."

                        rsync -az \
                            --exclude='.git/' \
                            --exclude='.venv/' \
                            --exclude='venv/' \
                            --exclude='.env' \
                            --exclude='media/' \
                            --exclude='staticfiles/' \
                            --exclude='__pycache__/' \
                            ./ \
                            ${APP_USER}@${APP_SERVER}:${APP_DIR}/

                        echo "Running deployment script..."

                        ssh ${APP_USER}@${APP_SERVER} \
                            "cd ${APP_DIR} && bash deploy/deploy.sh"
                    '''
                }
            }
        }

    }

    post {
        success {
            echo 'Django deployment successful!'
        }

        failure {
            echo 'Django deployment failed. Check the console output.'
        }
    }
}
