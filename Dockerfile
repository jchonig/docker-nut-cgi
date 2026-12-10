FROM lsiobase/ubuntu:resolute@sha256:3049e8baf760cd1a1b65698a9a1691b498e574abef652ceaf2cbe0995dcb882e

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
