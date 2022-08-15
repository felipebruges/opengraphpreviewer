# README

This is a quick test app to preview an Open Graph image meta tag given a URL.

## Breakdown ? [replay commit history in my head]

new app with latest rails, Postgres............. basically commit history ???

reading takes time....

latest things !!!

tried turbostimulus.... no luck, stick to good old JS

non-RESTful route 'preview'

obviously setInterval would not be left looping forever in prod...

## How It Works

Nokogiri is used to fetch...

## Known Issues

For some reason some URLs that do have the og:image meta content can't be read from Nokogiri, not sure if this is because the number of nodes returned are limited, this is something I would look into after first release / after doing happy path

error logging on failure!

## Dependencies

- REDIS
- Sidekiq...


- Bootstrap 5
- Nokogiri
- Postgres (pg `1.4.3`)
- Rails 7 (`7.0.3.1`)
- Ruby 3 (`3.0.2`)

## Configuration

...

## Database

Postgres

## Tests

## Jobs (Sidekiq)

## Deployment

???
