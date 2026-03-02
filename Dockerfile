From python:3

WORKDIR /app

COPY . . 

CMD ["python", "app.py"]

FROM jenkins/jenkins:lts
USER root
RUN apt update && apt install -y docker.io && apt clean
USER jenkins