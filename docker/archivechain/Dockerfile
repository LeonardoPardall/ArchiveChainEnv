FROM maven:3.9-eclipse-temurin-21

WORKDIR /workspace

COPY ArchiveChainUtils ./ArchiveChainUtils
RUN cd ArchiveChainUtils && mvn clean install -DskipTests

COPY ArchiveChain ./ArchiveChain

WORKDIR /workspace/ArchiveChain

COPY docker/archivechain/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]