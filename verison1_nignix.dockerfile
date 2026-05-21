FROM debian:latest

LABEL VERSION="1.0"

RUN apt update && apt upgrade 

COPY /script /usr/root/bin/ #scripte d'installaiton de guincar et py ,django
COPY /execution /usr/root/bin/ #scripte d'execution de guincar et py ,django
COPY static/ /var/www/static/

ENV PATH="/usr/root/bin/script:$PATH" 
ENV PATH="/usr/root/bin/execution:$PATH" 

ENTRYPOINT ["gunicorn"]