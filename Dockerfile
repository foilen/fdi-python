FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive

RUN export TERM=dumb ; apt-get update && apt-get install -y \
    python3=3.14.3-0ubuntu2 \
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
  && apt-get clean && rm -rf /var/lib/apt/lists/*

# Init script
COPY assets/init.sh /
RUN chmod u+x /init.sh

CMD /init.sh
