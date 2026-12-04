FROM alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

ENV GIT_CLONE_MODE=https

RUN apk --no-cache add aws-cli bash coreutils curl git github-cli jq openssh-client-default && \
    adduser -D -u 1000 backupper && \
    mkdir -p /app/backups && \
    chown backupper:backupper /app/backups

# Pinned GitHub host keys instead of trusting whatever ssh-keyscan returns at build time
COPY ssh_known_hosts /etc/ssh/ssh_known_hosts

WORKDIR /app

COPY *.sh ./

USER backupper

ENTRYPOINT ["/app/backup.sh"]
