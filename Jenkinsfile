pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'danah57/nginx-app'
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
                    docker rm -f nginx-container || true
                    docker run -d --name nginx-container -p 8081:80 $DOCKER_IMAGE:latest
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    sleep 3
                    docker exec nginx-container wget -qO- http://127.0.0.1:80 | grep "Hello from Nginx!"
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

                        export DOCKER_CONFIG="$(mktemp -d)"
                        trap 'rm -rf "$DOCKER_CONFIG"' EXIT

                        echo "$DOCKER_TOKEN" | docker login -u "$DOCKER_USER" --password-stdin

                        docker push $DOCKER_IMAGE:latest
                    '''
                }
            }
        }
    }
}
