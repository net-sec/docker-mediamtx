#!/bin/sh

#echo "$WEBDAV_URL $WEBDAV_USER $WEBDAV_PASSWORD" >> /etc/davfs2/secrets
#mount -t davfs $WEBDAV_URL /recordings/

rclone mount webdav:Familie\ CCTV /recordings \
  --config /config/rclone/rclone.conf \
  --vfs-cache-mode writes \
  --daemon

/mediamtx
