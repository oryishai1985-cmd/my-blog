# Use Node.js
FROM node:18

# Set app directory
WORKDIR /app

# Copy package files first
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy rest of the project
COPY . .

# Expose server port
EXPOSE 3000

# Start the server
CMD ["npm", "start"]
