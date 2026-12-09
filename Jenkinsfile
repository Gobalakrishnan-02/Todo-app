pipeline {
    agent any

    environment {
        PATH = "C:\\Users\\GOVIND KNT\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin;C:\\Terraform;${env.PATH}"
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
        stage('Deploy to AWS') {
            environment {
                AWS_ACCESS_KEY_ID     = credentials('aws-access-key')
                AWS_SECRET_ACCESS_KEY = credentials('aws-secret-key')
                AWS_DEFAULT_REGION    = 'ap-south-1'
            }
            steps {
                dir('terraform') {
                    bat 'terraform init'
                    bat 'terraform apply -auto-approve'
                }
            }
        }
    }
}