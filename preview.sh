#!/bin/bash
# Preview the ARC Lab website on your Mac:   bash preview.sh
cd "$(dirname "$0")" || exit 1

for brew_ruby in /opt/homebrew/opt/ruby@3.3/bin /usr/local/opt/ruby@3.3/bin; do
  [ -x "$brew_ruby/ruby" ] && export PATH="$brew_ruby:$PATH"
done

if ! command -v ruby >/dev/null 2>&1; then
  echo "Ruby is not installed. See README.md, section 'Preview on your Mac'."; exit 1
fi
echo "Using $(ruby -v)"

if ! ruby -e 'v = Gem::Version.new(RUBY_VERSION); exit(v >= Gem::Version.new("3.0") && v < Gem::Version.new("4.0") ? 0 : 1)'; then
  echo "This site previews with Ruby 3.x (macOS ships 2.6). Run:  brew install ruby@3.3"
  echo "Then run this script again."; exit 1
fi

export BUNDLE_PATH="vendor/bundle"
bundle install || { echo "bundle install failed. See the messages above."; exit 1; }
echo "Open http://127.0.0.1:4000 in your browser. Press Control+C to stop."
bundle exec jekyll serve --livereload
