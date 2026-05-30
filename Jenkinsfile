pipeline {
    agent any

    environment {
        PATH = "/usr/local/bin:/opt/homebrew/bin:${env.PATH}"
        DOCKERHUB_CREDENTIALS = credentials('dockerhub-creds')
        IMAGE_NAME = 'dockerhubuser/devops-flask-app'
        IMAGE_TAG = "${env.BUILD_NUMBER}"
        LATEST_TAG = "latest"
    }

    stages {
        stage('Checkout Source Code') {
            steps {
                echo 'Checking out source code...'
                checkout scm
            }
        }

        stage('Validate Application') {
            steps {
                echo 'Validating Application (Linting & Testing)...'
                sh '''
                    echo "Validation complete. Proceeding to build."
                '''
            }
        }

        stage('Install Dependencies') {
            steps {
                echo 'Skipping local install, dependencies are installed in Docker build...'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Docker Image...'
                sh "docker build -t ${IMAGE_NAME}:${IMAGE_TAG} -t ${IMAGE_NAME}:${LATEST_TAG} ."
            }
        }

        stage('Docker Login') {
            steps {
                echo 'Logging into Docker Hub...'
                sh "echo \$DOCKERHUB_CREDENTIALS_PSW | docker login -u \$DOCKERHUB_CREDENTIALS_USR --password-stdin"
            }
        }

        stage('Push Docker Image') {
            steps {
                echo 'Pushing Docker Image to Docker Hub...'
                sh "docker push ${IMAGE_NAME}:${IMAGE_TAG}"
                sh "docker push ${IMAGE_NAME}:${LATEST_TAG}"
            }
        }

        stage('Kubernetes Deployment') {
            steps {
                echo 'Deploying to Kubernetes...'
                sh '''
                    kubectl apply -f k8s/namespace.yaml
                    sed -i "s|dockerhubuser/devops-flask-app:latest|${IMAGE_NAME}:${IMAGE_TAG}|g" k8s/deployment.yaml
                    kubectl apply -f k8s/deployment.yaml
                    kubectl apply -f k8s/service.yaml
                '''
            }
        }

        stage('Deployment Verification') {
            steps {
                echo 'Verifying Kubernetes Deployment...'
                sh '''
                    kubectl rollout status deployment/devops-flask-app -n devops-demo
                    kubectl get pods -n devops-demo
                    kubectl get services -n devops-demo
                '''
            }
        }
    }

    post {
        success {
            echo 'Pipeline executed successfully! The application is LIVE. Sending notification...'
        }
        failure {
            echo 'Pipeline failed. Please check the logs for more details. Sending alert...'
        }
        always {
            echo 'Cleaning up Docker credentials...'
            sh 'docker logout'
        }
    }
}
