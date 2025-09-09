docker stop $(docker ps -aq) 2>/dev/null; \
docker rm -f $(docker ps -aq) 2>/dev/null; \
docker rmi -f $(docker images -q) 2>/dev/null; \
docker volume rm $(docker volume ls -q) 2>/dev/null; \
docker network rm $(docker network ls -q) 2>/dev/null; \
docker stack rm $(docker stack ls --format '{{.Name}}') 2>/dev/null; \
docker system prune -a --volumes -f
