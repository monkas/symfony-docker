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

## Docker environment installation (php, mariadb, nginx, adminer, redis)
First, check that the ports used by the various development tools are available, then run the following commands in the project root directory:
* mkdir -p app/public
* sudo docker compose build --no-cache
* sudo docker compose up -d

> If no Symfony project is found in the `app/` directory, the PHP container will automatically install a fresh Symfony skeleton.
> `app/public` must be created manually beforehand — Docker would otherwise create it as root, preventing Composer from writing into it.

## Access to the application
* To access the application : http://localhost
* To access the API : http://localhost/api
* To access adminer : http://localhost:8080




