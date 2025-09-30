FROM node:21

RUN apt-get update
RUN apt-get install libnss3-dev libgdk-pixbuf2.0-dev libgtk-3-dev libxss-dev libasound2 \ 
# RUN apt-get install git libx11-xcb1 libxcb-dri3-0 libxtst6 libnss3 libatk-bridge2.0-0 libgtk-3-0 libxss1 libasound2 \ 
#     libdrm2 libgbm1 \
    -yq --no-install-suggests --no-install-recommends \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /echonet/ssng

COPY ./ssng-electron /echonet/ssng

RUN chown -R node /echonet

USER node

RUN npm install

USER root
RUN chown root /echonet/ssng/node_modules/electron/dist/chrome-sandbox
RUN chmod 4755 /echonet/ssng/node_modules/electron/dist/chrome-sandbox

USER node
ENTRYPOINT ["npm", "start"]
