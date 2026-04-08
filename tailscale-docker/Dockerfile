FROM tailscale/tailscale:latest

RUN apk update && apk add socat
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD ["/bin/sh", "/entrypoint.sh"]
