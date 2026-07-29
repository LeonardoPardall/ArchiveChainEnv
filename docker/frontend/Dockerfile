FROM node:22

WORKDIR /app

COPY ArchiveChainFrontEnd/package*.json ./

RUN npm install

COPY ArchiveChainFrontEnd/ .

COPY docker/frontend/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 4200

ENTRYPOINT ["/entrypoint.sh"]