#!/bin/bash

podman rm -f mediamtx
podman run -it -d \
  --network host \
  --device /dev/fuse \
  --cap-add SYS_ADMIN \
  --security-opt apparmor=unconfined \
  --name mediamtx \
  --env-file .env \
  -v $(pwd)/rclone.conf:/config/rclone/rclone.conf:ro,z \
  -v $(pwd)/mediamtx.yml:/mediamtx.yml:z \
  localhost/mediamtx:dev