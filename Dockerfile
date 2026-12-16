FROM lsiobase/ubuntu:resolute@sha256:c3af49086564fc6014fcc09e9ca1eed3c6869d61d9c6dadffb6808ebce65b266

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
