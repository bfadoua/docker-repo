# 1. Use a lightweight, stable Node.js base image  
FROM node:lts-alpine

# 2. Set the working directory inside the container  
WORKDIR /app

# 3. Copy package files first.   
# (Doing this before copying the rest of the code speeds up builds by caching dependencies)  
COPY package*.json ./

# 4. Install dependencies inside the container  
RUN npm install

# 5. Copy the rest of your application code into the container  
COPY . .

# 6. Expose the port your app runs on (Matches the PORT in server.js)  
EXPOSE 8080

# 7. The command to start the application  
CMD ["npm", "start"]