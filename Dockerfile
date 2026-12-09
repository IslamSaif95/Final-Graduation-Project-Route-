FROM node:18-alpine3.17

WORKDIR /app

COPY package*.json /app

COPY . . 

RUN npm install

EXPOSE 3000

CMD ["npm", "start"]