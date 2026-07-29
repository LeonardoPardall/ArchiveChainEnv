#!/bin/bash

set -e


CONFIG_FILE=$1

OUTPUT_DIR="./configs"


FCCN_PUBLIC_KEY="3059301306072a8648ce3d020106082a8648ce3d03010703420004e4a88d98f5ece99dae11bd4309307557e24876c2d389932c7b83f4c6012c41c803638b9aa38257f33d0a4137c9371fd59c13536ff807fa80261c8596d717d493"


mkdir -p "$OUTPUT_DIR"


echo "Generating ArchiveChain configs..."


NODE_COUNT=$(yq '.archive.nodes | length' $CONFIG_FILE)


for ((i=0; i<$NODE_COUNT; i++))
do

    ID=$(yq ".archive.nodes[$i].id" $CONFIG_FILE)

    TYPE=$(yq ".archive.nodes[$i].type" $CONFIG_FILE)

    HOST=$(yq ".archive.nodes[$i].host" $CONFIG_FILE)

    PORT=$(yq ".archive.nodes[$i].port" $CONFIG_FILE)


    CONFIG="$OUTPUT_DIR/application${PORT}.yaml"


    echo "Creating $CONFIG"


    if [ "$TYPE" = "timelord" ]; then
        TIMELORD=true
    else
        TIMELORD=false
    fi


    cat > "$CONFIG" <<EOF

spring:
  threads:
    virtual:
      enabled: true

  servlet:
    multipart:
      max-file-size: 500MB
      max-request-size: 500MB


app:

  id: $ID

  timelord: $TIMELORD


  storagePath: ./nodes/\${app.id}

  filesToPlotPath: ./nodes/files


  farmerAddress: "http://${HOST}"


  seedNodes:
EOF

    SEEDS=$(yq ".archive.nodes[$i].seeds[]" $CONFIG_FILE)


    echo "    - http://$HOST:$PORT" >> "$CONFIG"
    while IFS= read -r seed
    do
        echo "    - http://$seed" >> "$CONFIG"
    done <<< "$SEEDS"



cat >> "$CONFIG" <<EOF

  fccnPublicKey: "$FCCN_PUBLIC_KEY"

  fccnNetworkAddress: "http://$(yq '.fccn.host' $CONFIG_FILE):$(yq '.fccn.port' $CONFIG_FILE)"


  dedicatedStorage: $(yq '.archive.dedicatedStorage' $CONFIG_FILE)

  initializeStorage: true

  initialVDFIterations: $(yq '.archive.initialVDFIterations' $CONFIG_FILE)

EOF


done  


echo "Creating FCCN config"

FCCN_CONFIG="$OUTPUT_DIR/application$(yq '.fccn.port' $CONFIG_FILE).yaml"

cat > "$FCCN_CONFIG" <<EOF
server:
  port: $(yq '.fccn.port' $CONFIG_FILE)

spring:
  threads:
    virtual:
      enabled: false

  servlet:
    multipart:
      max-file-size: 500MB
      max-request-size: 500MB

app:
  storagePath: ./fccn/files

  seedNodes:

  fccnMnemonic: "$(yq '.fccn.mnemonic' $CONFIG_FILE)"

  convertCDXJ: false

  cdxjFolder: "fccn/files"



  archiveBaseUrl: "$(yq '.fccn.archiveBaseUrl' $CONFIG_FILE)"
EOF


echo "Configs generated successfully."