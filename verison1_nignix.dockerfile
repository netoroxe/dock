FROM debian:latest

LABEL VERSION="1.0"

RUN apt update && apt upgrade 

COPY /script /usr/local/bin/ #scripte d'installaiton de guincar et py ,django
COPY /execution /usr/local/bin/ #scripte d'execution de guincar et py ,django
COPY static/ /var/www/static/

ENV PATH="/usr/root/local/script:$PATH" 
ENV PATH="/usr/root/local/execution:$PATH" 

ENTRYPOINT ["gunicorn"]