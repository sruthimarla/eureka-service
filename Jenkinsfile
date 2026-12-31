
pipeline {

    agent any

    stages {

        // 1. Checkout private GitHub repository
        stage('Git Checkout') {
            steps {
                git branch: 'master',
                    credentialsId: 'github-creds',
                    url: 'https://github.com/sruthimarla/eureka-service.git'
            }
        }

        // 2. Build application
        stage('Maven Build') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }

        // 3. Build Docker image
        stage('Docker Build') {
            steps {
                sh 'docker build -t eureka-server:latest .'
            }
        }

        // 4. Run Docker container
        stage('Docker Run') {
            steps {
                sh '''
                    docker stop eureka-container || true
                    docker rm eureka-container || true

                    docker run -d \
                    --name eureka-container \
                    -p 8761:8761 \
                    eureka-server:latest
                '''
            }
        }
    }

    post {
        success {
            echo 'Pipeline executed successfully!'
        }

        failure {
            echo 'Pipeline failed!'
        }
    }
}
