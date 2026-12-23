FROM lsiobase/ubuntu:resolute@sha256:18482e8b0c807b3fbcf43194be124d1d08da1b02f5997c68f81fad30e77668e7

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

# The ubuntu base image ships Canonical's pebble service manager
# outside dpkg, so apt-get upgrade never updates it, and the scan
# reports the Go vulnerabilities in its binary. The image runs s6
# (/init), not pebble, so remove it.
RUN rm -rf /usr/bin/pebble /var/lib/pebble

COPY --chmod=u=rwX,go=rX root /

VOLUME ["/config/www/nut"]
