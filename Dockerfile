FROM lsiobase/ubuntu:noble

ARG DEBIAN_FRONTEND=noninteractive

ENV \
	HOME=/config \
	TZ=UTC

RUN \
	echo "**** install packages ****" && \
	apt-get update && \
	apt-get upgrade -y && \
	apt-get install -y --no-install-recommends \
		fcgiwrap nut-cgi && \
	echo "**** clean up ****" && \
	apt-get clean && \
	apt-get autoremove -y && \
	rm -rf /var/lib/apt/lists/*

COPY root /

VOLUME ["/config/www/nut"]
