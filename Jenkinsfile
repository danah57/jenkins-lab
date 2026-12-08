pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t python-app:latest .'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f python-container || true
                    docker run -d --name python-container -p 5000:5000 python-app:latest
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    sleep 3
                    docker exec python-container python -c "import urllib.request; print(urllib.request.urlopen('http://localhost:5000').read().decode())"
                '''
            }
        }
    }
}
