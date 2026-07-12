pipeline {

    agent any


    stages {


        stage('Install Dependencies') {

            steps {

                bat 'pip install -r requirements.txt'

            }

        }



        stage('Run Robot Tests') {

            steps {

                bat 'robot --outputdir reports tests'

            }

        }

    }



    post {


        always {

            archiveArtifacts artifacts:
            'reports/*',
            allowEmptyArchive: true


            publishHTML([

                reportDir: 'reports',

                reportFiles: 'report.html',

                reportName: 'Robot Framework Report'

            ])

        }

    }
}