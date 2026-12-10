pipeline {
    agent any

    environment {
        DOCKER_USER = 'prakashraju2402'
        DEPLOY_ENV  = "${env.BRANCH_NAME == 'master' ? 'prod' : 'dev'}"
    }

    stages {
        stage('Build') {
            when { anyOf { branch 'dev'; branch 'master' } }
            steps {
                sh '''
                    echo "Branch: $BRANCH_NAME -> repo: $DOCKER_USER/$DEPLOY_ENV"
                    ./build.sh $DEPLOY_ENV $BUILD_NUMBER
                    docker tag $DOCKER_USER/$DEPLOY_ENV:$BUILD_NUMBER $DOCKER_USER/$DEPLOY_ENV:latest
                '''
            }
        }

        stage('Push') {
            when { anyOf { branch 'dev'; branch 'master' } }
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds',
                                                  usernameVariable: 'DH_USER',
                                                  passwordVariable: 'DH_PASS')]) {
                    sh '''
                        echo "$DH_PASS" | docker login -u "$DH_USER" --password-stdin
                        docker push $DOCKER_USER/$DEPLOY_ENV:$BUILD_NUMBER
                        docker push $DOCKER_USER/$DEPLOY_ENV:latest
                    '''
                }
            }
        }

        stage('Deploy') {
            when { anyOf { branch 'dev'; branch 'master' } }
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds',
                                                  usernameVariable: 'DH_USER',
                                                  passwordVariable: 'DH_PASS')]) {
                    sh '''
                        echo "$DH_PASS" | docker login -u "$DH_USER" --password-stdin
                        ./deploy.sh $DEPLOY_ENV latest
                    '''
                }
            }
        }
    }

    post {
        always {
            sh 'docker logout || true'
        }
    }
}
