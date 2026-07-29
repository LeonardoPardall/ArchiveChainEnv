FROM maven:3.9-eclipse-temurin-21

WORKDIR /app

COPY ArchiveChainUtils ./ArchiveChainUtils
RUN cd ArchiveChainUtils && mvn clean install -DskipTests

COPY ArchiveChainFCCN ./ArchiveChainFCCN


WORKDIR /app/ArchiveChainFCCN

COPY docker/fccn/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]