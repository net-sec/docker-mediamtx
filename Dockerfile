FROM docker.io/bluenviron/mediamtx:latest-ffmpeg

# install needed packages
RUN apk add --no-cache davfs2 tzdata rclone fuse3

COPY ./ignition.sh /

RUN mkdir /recordings
RUN chmod +x /ignition.sh

ENTRYPOINT "/ignition.sh"
