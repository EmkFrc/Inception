NAME=inception
COMPOSE=docker compose -f srcs/docker-compose.yml

all: setup up

setup :
	sudo mkdir -p /home/emkfrc/data/wordpress
	sudo mkdir -p /home/emkfrc/data/mariadb
	
up:
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down

clean: down
	sudo rm -rf /home/emkfrc/data/db /home/emkfrc/data/wp

fclean: down clean
	docker system prune -af

re: fclean all