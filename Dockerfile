FROM node:18-alpine3.17

WORKDIR /app

COPY package*.json /app

COPY . . 

RUN npm install

ENV MONGO_URI='mongodb+srv://supercluster.d83jj.mongodb.net/superData'
ENV MONGO_USERNAME=REMOVED
ENV MONGO_PASSWORD=REMOVED

EXPOSE 3000

CMD ["npm", "start"]