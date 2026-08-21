pipeline {

    agent any

    triggers {
        cron('0 0 * * *')
    }

    stages {

        stage('Checkout Source Code') {
            steps {
                checkout scm
            }
        }

        stage('System Maintenance') {
            steps {
                sh '''
                    echo "===== Starting System Maintenance ====="
                    echo "Running as user:"
                    whoami

                    echo ""
                    echo "===== Executing Maintenance Script ====="

                    chmod +x system-maintenance.sh

                    ./system-maintenance.sh 2>&1 | tee system-maintenance.log
                '''
            }
        }
    }

    post {

        success {
            echo "System maintenance completed successfully."
        }

        failure {
            echo "System maintenance script failed."

            echo "Performing cleanup..."

            sh '''
                rm -f system-maintenance.log.tmp
            '''
        }

        always {
            echo "Archiving maintenance log..."

            archiveArtifacts artifacts: 'system-maintenance.log',
                             allowEmptyArchive: true

            echo "Pipeline execution completed."
        }
    }
}
