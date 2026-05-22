#front
FROM node:20 AS front
 
    WORKDIR /prj
    COPY [projet] .
    RUN npm install 
    RUN npm run build

FROM nginx:latest

    COPY --from=front /prj/dist /usr/share/nginx/html
#implementaiotn de guincrne dnas la ct 
#intercaiotn de guin avec nginx


#back 
FROM python:3.12.3 
#le from d'insert sulement l'interprteur 
#les depence fournie sur git lab 
#requiement . 
COPY requiement.txt /app
RUN pip install -r requiement.txt


#redis 


