FROM node:22

WORKDIR /app

RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

ARG FRONTEND_REPO=https://github.com/LeonardoPardall/ArchiveChainFrontend.git
ARG FRONTEND_BRANCH=Archive-Env

RUN git clone --branch ${FRONTEND_BRANCH} --single-branch ${FRONTEND_REPO} ArchiveChainFrontend

WORKDIR /app/ArchiveChainFrontend

RUN npm install

COPY docker/frontend/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 4200

ENTRYPOINT ["/entrypoint.sh"]