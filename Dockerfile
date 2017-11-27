FROM logstash:8.19.27

USER root

ENV LOGSTASH_PATH="/usr/share/logstash"
ENV PATH="/usr/share/logstash/vendor/jruby/bin:/usr/share/logstash/jdk/bin:${PATH}"

# Point RubyGems/Bundler to Logstash's pre-bundled gem directory
ENV GEM_HOME="/usr/share/logstash/vendor/bundle/jruby/3.1.0"
ENV GEM_PATH="/usr/share/logstash/vendor/bundle/jruby/3.1.0"

# Our Gemfile only references local sources when this ENV variable is set
ENV LOGSTASH_SOURCE=1

RUN gem install bundler rake

WORKDIR /plugin
