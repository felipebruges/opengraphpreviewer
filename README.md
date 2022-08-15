# README

This is a quick showcase app to preview the image from an [Open Graph](https://ogp.me/) meta tag given a URL.

## Dependencies

- Ruby 3 (`3.0.2`)
- Rails 7 (`7.0.3.1`)
- Postgres (pg `1.4.3`)
- Nokogiri (`1.13.8`)
- Sidekiq 6 (`6.5.4`)
- Redis

To run this app Redis (`redis-server`) and Sidekiq (`bundle exec sidekiq`) should be running before starting the Rails server.

## How It Works

A website is parsed as HTML using the Nokogiri gem so it can be queried for the `og:image` meta property using [xpath](https://www.w3schools.com/xml/xpath_intro.asp). Each time a URL is parsed a database record is created to be processed by a background job using Sidekiq and ActiveJob. The URL of the fetched image is updated to the record once a job is successful so it can be previewed later.

## Breakdown

I started by creating a new Rails 7 app which I've worked with before but hadn't had the chance to start from zero. I wanted to use the latest Rails and compatible Ruby to take this as an opportunity to update my knowledge of new technologies.

The app was started with the `postgres` flag to use Postgres as database as advised. Besides skipping MiniTest (because I had planned to add Rspec later) nothing else was changed from the usual `rails new` command.

On top of the standard gems that come from Rails 7, the following were added:

- [bootstrap](https://github.com/twbs/bootstrap)
  - Because I'm familiar with it, setup is quick and you can get a pretty decent page just by adding some divs
- [nokogiri](https://github.com/sparklemotion/nokogiri)
  - I'm also familiar with this one, setup could be tricky sometimes but seems to be an issue only with older versions. I considered using the more recent [Oga](https://github.com/YorickPeterse/oga) because it was the one used by [a gem I found](https://github.com/jcouture/ogp) that parses Open Graph that I used as reference but when testing different websites sometimes I could get the image with Nokogiri and not with Oga
- [rubocop](https://github.com/rubocop/rubocop) (and [rubocop-rails](https://github.com/rubocop/rubocop-rails))
  - Always add it to all my projects to help me surface issues early that could go easily unnoticed and to use best practices as much as possible
- [sidekiq](https://github.com/mperham/sidekiq) (with [Redis](https://redis.io/))
  - Well-known and tested tool for me so it was a no-brainer to use given the background job requirement
- [annotate](https://github.com/ctran/annotate_models)
  - Not necessary at all but I've grown used to it and miss it if I don't see the model's attributes on the model file

Only one controller is needed, `UrlProcessingsController`, with actions for `new`, `create`, `show` and `preview`. The action for `new` is the home of the app.

![image](https://user-images.githubusercontent.com/33966423/184757212-4f0f134a-29e3-45f7-be74-d2b52fbdc886.png)

A URL text field is used for HTML5 validation (the input URL presence is validated on the backend). Upon submitting a new instance of the model `UrlProcessing` is created, this model saves the given URL and has a default status of `pending` (Rails enum). Other statuses are `in_progress`, `success` and `failure`.

The `create` action also triggers a background job (`UrlProcessingJob`) with the id of the `UrlProcessing` record that was created. This job calls the `UrlProcessor` service which is the one that actually does the processing and also updates the `UrlProcessing` instance with the proper status. If there are no errors then there's a redirection to the `show` page where a preview of the image will be displayed.

![image](https://user-images.githubusercontent.com/33966423/184759146-72283ecc-5fe6-4921-a6b1-2a1ecea6b4b8.png)

After this initial state the associated job should be running in the background. To refresh the preview without reloading the page Javascript was added (`app/javascript/application.js`) to poll the `preview` endpoint in `UrlProcessingsController`. This non-RESTful `preview` action was added so it could be used solely to render the `preview.html.erb` partial. This partial has data attributes for the id of the `UrlProcessing` instance and its status. The partial also renders the OG image if present. When the image is not present it renders a notification message with the status of the processing. These messages are defined in the model.

![image](https://user-images.githubusercontent.com/33966423/184762966-388e1947-734c-4c8f-9a5f-f3a0534f7c9e.png)

If for some reason the image cannot be fetched in this process an error message is shown. On a successful fetch notification messages are cleared and the image is finally displayed.

![image](https://user-images.githubusercontent.com/33966423/184780690-b56d986e-de86-44c2-9b31-88aad0dba0d6.png)

The javascript polling that happens is done with the use of `setInterval`. When the show page is loaded there's a fetch every second for the preview partial until the interval is cleared on a timeout after 5 seconds. This is a large timeout given the actual processing done but it was chosen to easily see requests happening in the browser's console, a much shorter timeout would be used in production.

Also, ideally if this app were to go to production I would preferably use the new tools given by Rails 7 to do things like this. I tried to set up the Hotwire + Turbo + Stimulus combo and felt that I got close but decided against it since I didn't want to spend more time reading new documentation to get it to work. Given the time limits of this test I decided to better spend time just making it work with ES6 JS + `fetch` + `setInterval` + partial rendering.

## Considerations, Known Issues

For some reason some URLs that **do** have the `og:image` meta tag can't be read from Nokogiri, not sure if this is because there's a limit to the number of nodes returned or there's something else going on but the most websites that were tested did work. This is one of the first things to look into when going to production.

Logging done by `UrlProcessingJob` is extremely crude and would be replaced in production for a more robust solution for error tracking like [DataDog](https://www.datadoghq.com/) or [BugSnag](https://www.bugsnag.com/). I'd also add more detailed error messages in `UrlProcessor`, which may be saved to the processing instance.

I know the image is not displayed on exactly the same page where the URL was entered, because on submit you go from the home page which is the _new_ action `/url_processings/new` to the _show_ action `/url_processings/ID`, this was done because it's easier to think of it this way while developing. With more time I could easily adapt the same logic used in the show page to the new/home page so everything happens there.

I initially planned on using [Rspec](https://rspec.info/) to have tests for the model, controller, service and job but I saved this for last and unfortunately didn't have enough time to do so. I think tests are **essential** even in local development apps to discover edge cases, early issues and have a reliable, solid logic that can be easier to update down the road but I also do them after finishing the main development of a task, and in this case I decided to invest the short remaining time I had on writing this README :)

Also for production I would add these gems:
- [Brakeman](https://github.com/presidentbeef/brakeman)
  - To track possible vulnerabilities
- [Bullet](https://github.com/flyerhzm/bullet)
  - To track possible N+1 queries
