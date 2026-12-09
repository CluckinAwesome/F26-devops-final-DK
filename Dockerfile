FROM node:24

#Established working directory
WORKDIR /app

#Copying necessary application files
COPY package*.json ~/clonedDir/

#Installing necessary dependencies
RUN npm install

COPY . .

# Using port 3000 for the server
EXPOSE 3000

#Defined command to start the app
CMD ["node", "server.js"]