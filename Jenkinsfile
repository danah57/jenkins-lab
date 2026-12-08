pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'danah57/python-app'
    }

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t $DOCKER_IMAGE:latest .'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f python-container || true
                    docker run -d --name python-container -p 5000:5000 $DOCKER_IMAGE:latest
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

        stage('Push to Docker Hub') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_TOKEN'
                    )
                ]) {
                    sh '''
                        set +x
                        echo "$DOCKER_TOKEN" | docker login -u "$DOCKER_USER" --password-stdin
                        trap 'docker logout' EXIT
                        docker push $DOCKER_IMAGE:latest
                    '''
                }
            }
        }
    }
}
