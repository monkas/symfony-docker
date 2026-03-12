# symfony-docker

This project contains a Docker environment configured for Symfony projects with the following tools
* php8.5
* mariadb
* nginx-alpine
* redis
* adminer

## Create .env file
* Create a .env file in the root directory of the project
* Copy all the parameters from .env.dist into your .env file and adapt these parameters as needed.

## Symfony and api-platform installation
If Symfony is already present in the project, proceed to the next step; otherwise, in the project root directory, run the commands below :
* php /usr/local/bin/composer create-project symfony/skeleton app
* cd app
* php /usr/local/bin/composer req api

## Docker environment installation (php, mariadb, nginx, adminer, redis)
First, check that the ports used by the various development tools are available, then run the following commands in the project root directory:
* sudo docker compose build --no-cache
* sudo docker compose up -d

## Access to the application
* To access the application : http://localhost
* To access the API : http://localhost/api
* To access adminer : http://localhost:8080




