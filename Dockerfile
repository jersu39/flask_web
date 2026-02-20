# FROM tells which OS to use
# image like harddrive
FROM ubuntu:16.04
# ver: YY.MM

# MAINTAINER Jeremy S "jersu@lambda.compute.cmc.edu"
# doesnt do anything anymore

LABEL maintainer="Jeremy Su <jersu@cmc.edu>"

# "failed to solve" = command returned non-zero exit code
RUN apt-get update -y && \
    apt-get install -y python-pip python-dev

# We copy just the requirements.txt first to leverage Docker cache
COPY ./requirements.txt /app/requirements.txt

WORKDIR /app

RUN pip install -r requirements.txt
# figure out dependencies

COPY . /app

ENTRYPOINT [ "python" ]

CMD [ "app.py" ]
