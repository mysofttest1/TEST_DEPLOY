pipeline {
    agent any

    environment {
        REMOTE_USER = 'root'
        REMOTE_HOST = '10.0.0.251'
        REMOTE_PATH = '/root/opt/tomcat9092/webapps/'
        IMAGE_NAME = 'login-html-test'
    }

    stages {
        stage('Checkout') {
            steps {
                git 'https://github.com/your-username/your-repo.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    docker.build(IMAGE_NAME)
                }
            }
        }

        stage('Run Docker Container (Test)') {
            steps {
                script {
                    docker.image(IMAGE_NAME).inside {
                        // Optionally run a quick test or curl localhost
                        sh 'curl -f http://localhost:8086'
                    }
                }
            }
        }

        stage('Deploy to Server') {
            steps {
                // Copy login.html to remote server
                sh '''
                scp -o StrictHostKeyChecking=no login.html ${REMOTE_USER}@${REMOTE_HOST}:${REMOTE_PATH}
                '''
            }
        }
    }
}
