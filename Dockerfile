FROM node:latest

WORKDIR /app

ADD ./package.json package.json
RUN npm install

EXPOSE 7000

COPY ./lib /app/lib
COPY ./views /app/views
COPY ./app.js /app/app.js
COPY ./idp-public-cert.pem /app/idp-public-cert.pem
COPY ./idp-private-key.pem /app/idp-private-key.pem
COPY ./public /app/public

ENTRYPOINT [ "node",  "app.js", "--host", "0.0.0.0", "--acsUrl", "http://saml-idp.default.svc.mykube.lan:7000/saml/sso", "--audience", "redash" ]
