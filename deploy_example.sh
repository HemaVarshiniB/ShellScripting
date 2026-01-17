#!/bin/bash


<< task
Deploying Django App and handle errors
task

code_clone() {
	echo "Cloning...."
	git clone https://github.com/LondheShubham153/django-notes-app.git
}

installing_requirements() {
	echo "Installing Dependencies..."
	sudo apt-get install docker.io nginx -y docker-compose
}

required_restart() {
	sudo chown $USER /var/run/docker.sock
	sudo systemctl enable docker
	sudo systemctl enable nginx
	sudo systemctl restart docker
}

deploy() {
	docker build -t notes-app .
	#docker run -d -p 8000:8000 notes-app:latest
	docker-compose up -d
}

echo "************ DEPLOYMENT STARTED **********"

if ! code_clone; then 
	echo "Code Directory already exists"
	cd django-notes-app
fi

if ! installing_requirements; then
	echo "Installation failed"
	exit 1
fi

if ! required_restart; then
	echo "System fault identified"
	exit 1
fi

if ! deploy; then
	echo "Deployment failed, mailing the admin"
	# sendmail
	exit 1
fi

echo "************* DEPLOYMENT DONE *************"
