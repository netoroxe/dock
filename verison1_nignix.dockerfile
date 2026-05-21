FROM debian:latest

LABEL VERSION="1.0"

RUN apt upgrade && apt update 

COPY /script /usr/root/bin/ #scripte dexecution de guincar et py ,django
COPY static/ /var/www/static/

ENV PATH="/usr/root/bin/script:$PATH" 

ENTRYPOINT ["gunicron"]