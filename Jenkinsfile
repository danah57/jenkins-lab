pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'danah57/nodejs-app'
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
                    docker rm -f nodejs-container || true
                    docker run -d --name nodejs-container -p 3000:3000 $DOCKER_IMAGE:latest
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    sleep 3
                    docker exec nodejs-container node -e "fetch('http://localhost:3000').then(async r => { if (!r.ok) throw new Error(r.status); console.log(await r.text()); }).catch(e => { console.error(e); process.exit(1); })"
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
