# Use an official Node.js runtime as a parent image
FROM node:20-alpine

# Set the working directory in the container
WORKDIR /app

# Copy package.json to the working directory
COPY package.json .

# Install any needed packages specified in package.json
RUN npm install

# Copy the current directory contents into the container at /app
COPY . ./


# Run script.js when the container launches
CMD ["npm", "run","start"]
