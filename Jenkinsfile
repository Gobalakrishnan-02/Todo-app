pipeline {
    agent any

    environment {
        PATH = "C:\\Users\\GOVIND KNT\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin;${env.PATH}"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Build Docker Image') {
            steps {
                bat 'docker build -t todo-jenkins .'
            }
        }
        stage('Run Container') {
            steps {
                bat 'docker rm -f todo-jenkins-app || exit /b 0'
                bat 'docker run -d -p 9002:5000 --name todo-jenkins-app todo-jenkins'
            }
        }
    }
}