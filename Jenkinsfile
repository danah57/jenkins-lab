pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t python-app .'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f python-container || true
                    docker run -d --name python-container -p 5000:5000 python-app
                '''
            }
        }

        stage('Test') {
            steps {
                sh 'curl --fail --retry 10 --retry-connrefused http://localhost:5000'
            }
        }
    }
}
