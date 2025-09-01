# Base image – Node on Alpine
FROM ubuntu:rolling 

# install git, node, npm and the CA certificates package
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        nodejs npm && \
    rm -rf /var/lib/apt/lists/*

# Clone the repo and set workdir
COPY reflector-workers/ /app/
WORKDIR /app

# Install dependencies
RUN npm install

# Expose the app port
EXPOSE 8787

# Run the development server
CMD ["npm", "run", "dev"]
