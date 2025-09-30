FROM alpine:edge
RUN apk add --update \
	ipython \
	scapy \
	tcpdump

CMD ["sleep","3600"]