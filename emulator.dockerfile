FROM node:latest

WORKDIR /home/echonet/elemu

COPY ./elemu-1.1.0 /home/echonet/elemu

RUN npm install

EXPOSE 8880

ENTRYPOINT ["npm", "start"]
