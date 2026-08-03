# test-ruby

This is an intentionally vulnerable Ruby dependency fixture for dependency scanning
and security-tool testing.

Do not deploy it, expose it to the internet, or copy these dependency versions into
a real application.

## Contents

- `Gemfile` pins old gems with known advisories.
- `config.ru` defines a tiny Rack app so the directory has a runnable Ruby entrypoint.
- `vulnerable_dependencies.yml` records the intended advisory coverage.

## Usage

Install and scan only in an isolated test environment:

```sh
bundle install
bundle exec bundle-audit check --update
```

Depending on your Ruby and native build toolchain, very old gems such as Nokogiri
may require extra build dependencies.

## Expected vulnerable gems

- `rails` `5.2.0`, including `railties` and `actionpack`
- `rack` `2.0.8`
- `nokogiri` `1.10.4`
- `loofah` `2.2.3`
- `rails-html-sanitizer` `1.0.4`
- `sidekiq` `6.1.3`
- `actionpack-page_caching` `1.2.0`
- `gibbon` `3.4.3`
