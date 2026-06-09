FROM ruby:3.2

RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libsqlite3-dev \
    nodejs

WORKDIR /app

RUN gem install rails