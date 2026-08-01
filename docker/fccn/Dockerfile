FROM maven:3.9-eclipse-temurin-21

WORKDIR /app


RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

ARG UTILS_REPO=https://github.com/LeonardoPardall/ArchiveChainUtils.git
ARG UTILS_BRANCH=Archive-Env


ARG ARCHIVECHAINFCCN_REPO=https://github.com/LeonardoPardall/ArchiveChainFCCN.git
ARG ARCHIVECHAINFCCN_BRANCH=Archive-Env

RUN git clone --branch ${UTILS_BRANCH} --single-branch ${UTILS_REPO} ArchiveChainUtils
RUN cd ArchiveChainUtils && mvn clean install -DskipTests

RUN git clone --branch ${ARCHIVECHAINFCCN_BRANCH} --single-branch ${ARCHIVECHAINFCCN_REPO} ArchiveChainFCCN

RUN mkdir -p /app/ArchiveChainFCCN/fccn/files && \
    wget -S -O /app/ArchiveChainFCCN/fccn/files/archive.db \
    "https://www.dropbox.com/scl/fi/176bg3zesbqsgt44e189j/archive.db?rlkey=7s2sowx8nizrd68s6wmiquhvf&e=1&dl=1"

WORKDIR /app/ArchiveChainFCCN

COPY docker/fccn/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]