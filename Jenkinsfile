pipeline {

    agent any

    parameters {
        choice(
            name: 'ENV',
            choices: ['dev', 'uat', 'prod'],
            description: 'Select Environment'
        )

        choice(
            name: 'ACTION',
            choices: ['plan', 'apply', 'destroy'],
            description: 'Select Terraform Action'
        )

        string(
            name: 'BRANCH',
            defaultValue: 'dev',
            description: 'Enter Git Branch'
        )
    }

    environment {
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Checkout') {
            steps {
                echo "Checking out branch: ${params.BRANCH}"

                checkout([
                    $class: 'GitSCM',
                    branches: [[name: "*/${params.BRANCH}"]],
                    userRemoteConfigs: [[
                        url: 'https://github.com/kunda03/my-terraform-project1.git'
                    ]]
                ])
            }
        }

        stage('Terraform Init') {
            steps {
                echo "Initializing Terraform for ${params.ENV}"

                sh '''
                    terraform --version

                    terraform init -reconfigure \
                    -backend-config="key=${ENV}/terraform.tfstate"
                '''
            }
        }

        stage('Terraform Validate') {
            steps {
                echo 'Validating Terraform configuration...'

                sh 'terraform validate'
            }
        }

        stage('Terraform Action') {
            steps {
                script {

                    def tfvarsFile = "envs/${params.ENV}.tfvars"

                    if (params.ACTION == 'plan') {

                        echo "Running Terraform PLAN for ${params.ENV}"

                        sh """
                            terraform plan \
                            -var-file=${tfvarsFile}
                        """

                    } else if (params.ACTION == 'apply') {

                        echo "Running Terraform APPLY for ${params.ENV}"

                        sh """
                            terraform apply \
                            -auto-approve \
                            -var-file=${tfvarsFile}
                        """

                    } else if (params.ACTION == 'destroy') {

                        echo "Running Terraform DESTROY for ${params.ENV}"

                        sh """
                            terraform destroy \
                            -auto-approve \
                            -var-file=${tfvarsFile}
                        """
                    }
                }
            }
        }
    }

    post {

        success {
            echo "Terraform ${params.ACTION} completed successfully for ${params.ENV}"
        }

        failure {
            echo "Terraform ${params.ACTION} failed for ${params.ENV}"
        }

        always {
            echo 'Pipeline execution completed.'
        }
    }
}
