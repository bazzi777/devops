pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Test') {
            steps {
                sh '''
                    python3 -m venv .venv
                    .venv/bin/pip install -r requirements.txt
                    .venv/bin/python -m pytest -q
                '''
            }
        }

        stage('Build') {
            steps {
                sh 'docker build -t devops-flask:jenkins .'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f flask-jenkins || true
                    docker run -d --name flask-jenkins \
                      -p 5002:5000 devops-flask:jenkins
                '''
            }
        }
    }
}
