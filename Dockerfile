FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive

RUN export TERM=dumb ; apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates gnupg wget \
    && wget -qO- 'https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xC8EC952E2A0E1FBDC5090F6A2C277A0A352154E5' \
      | gpg --dearmor -o /usr/share/keyrings/ubuntu-toolchain-r-ppa.gpg \
    && echo 'deb [signed-by=/usr/share/keyrings/ubuntu-toolchain-r-ppa.gpg] https://ppa.launchpadcontent.net/ubuntu-toolchain-r/ppa/ubuntu resolute main' \
      > /etc/apt/sources.list.d/ubuntu-toolchain-r.list \
    && apt-get update \
    && apt-get install -y \
    python3 \
    python3.14=3.14.11-2ubuntu1~26.04 \
    python3-pip \
    python3-boto3 \
    python3-dateutil \
    python3-dotenv \
    python3-flask \
    python3-matplotlib \
    python3-numpy \
    python3-opencv \
    python3-pandas \
    python3-pil \
    python3-psutil \
    python3-psycopg2 \
    python3-pymysql \
    python3-requests \
    python3-scipy \
    python3-sklearn \
    python3-sqlalchemy \
    python3-yaml \
  && apt-get purge -y gnupg wget \
  && apt-get autoremove -y \
  && apt-get clean && rm -rf /var/lib/apt/lists/*

# Init script
COPY assets/init.sh /
RUN chmod u+x /init.sh

CMD /init.sh
