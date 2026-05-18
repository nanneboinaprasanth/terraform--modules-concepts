pipeline {
    agent any

    parameters {
        choice(
            name: 'action',
            choices: ['create', 'destroy'],
            description: 'Create or destroy the infrastructure'
        )
    }

    environment {
        AWS_ACCESS_KEY_ID = credentials('AWS_ACCESS_KEY_ID')
        AWS_SECRET_ACCESS_KEY = credentials('AWS_SECRET_KEY_ID')
        TFVARS_FILE = './config/dev.tfvars'
    }

    stages {
        stage('Git Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/nanneboinaprasanth/terraform--modules-concepts.git'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            when {
                expression { params.action == 'create' }
            }
            steps {
                sh 'terraform plan -var-file=$TFVARS_FILE -out=tfplan'
            }
        }

        stage('Terraform Apply') {
            when {
                expression { params.action == 'create' }
            }
            steps {
                input message: 'Apply this Terraform plan?', ok: 'Apply'
                sh 'terraform apply -auto-approve tfplan'
            }
        }

        stage('Terraform Destroy Plan') {
            when {
                expression { params.action == 'destroy' }
            }
            steps {
                sh 'terraform plan -destroy -var-file=$TFVARS_FILE -out=tfdestroyplan'
            }
        }

        stage('Terraform Destroy') {
            when {
                expression { params.action == 'destroy' }
            }
            steps {
                input message: 'Destroy this infrastructure?', ok: 'Destroy'
                sh 'terraform apply -auto-approve tfdestroyplan'
            }
        }
    }
}
