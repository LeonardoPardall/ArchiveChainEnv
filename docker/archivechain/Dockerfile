FROM maven:3.9-eclipse-temurin-21

WORKDIR /workspace

RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

ARG UTILS_REPO=https://github.com/LeonardoPardall/ArchiveChainUtils.git
ARG UTILS_BRANCH=Archive-Env

ARG ARCHIVECHAIN_REPO=https://github.com/LeonardoPardall/ArchiveChain.git
ARG ARCHIVECHAIN_BRANCH=Archive-Env

RUN git clone --branch ${UTILS_BRANCH} --single-branch ${UTILS_REPO} ArchiveChainUtils
RUN cd ArchiveChainUtils && mvn clean install -DskipTests

RUN git clone --branch ${ARCHIVECHAIN_BRANCH} --single-branch ${ARCHIVECHAIN_REPO} ArchiveChain

WORKDIR /workspace/ArchiveChain

COPY docker/archivechain/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]