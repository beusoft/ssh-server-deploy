#FROM alpine:latest
FROM alpine:3.14

RUN apk add --no-cache --update bash openssh sshpass openssh-client


COPY entrypoint.sh /
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]

