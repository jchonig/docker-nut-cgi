FROM lsiobase/ubuntu:noble@sha256:4c2d74092d4a5b404233a4bf567ef63f5088e4c1e9e113e71635dc3a63adc882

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

COPY --chmod=u=rwX,go=rX root /

VOLUME ["/config/www/nut"]
