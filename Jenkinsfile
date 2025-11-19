pipeline {
	agent any

	stages {
		stage('Install Dependencies') {
			steps {
				sh 'pip install -r app/requirements.txt'
			}
		}

		stage('Run Tests') {
			steps {
				sh 'pytest app/tests'
			}
		}

		stage('Terraform Init & Apply') {
			steps {
				dir('terraform') {
					sh 'terraform init'
					sh 'terraform apply -auto-approve'	
				}
			}
		}

		stage('Ansible Deploy') {
			steps {
				sh '''
				cd ansible
				echo "[web]" > inventory
				cat host_ip >> inventory
				ansible-playbook -i inventory playbook.yml
				'''
			}
		}
	}
}
