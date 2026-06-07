FROM ruby:3.2

# Install system dependencies
RUN apt-get update -qq && apt-get install -y build-essential libvips bash bash-completion

# Set the working directory inside the container
WORKDIR /app

# Install Rails version 8.1.0
RUN gem install rails -v 8.1.0

# Copy the Gemfile and Gemfile.lock first (optimizes Docker build caching)
COPY Gemfile Gemfile.lock ./

# Install project dependencies
RUN bundle install

# Copy the rest of the application code into the container
COPY . .

# Default command
CMD ["bash"]