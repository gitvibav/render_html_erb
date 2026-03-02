# RenderHtmlErb

A simple to use gem for rendering ERB templates with locals.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'render_html_erb'
```

And then execute:
```bash
$ bundle install
```

Or install it yourself as:
```bash
$ gem install render_html_erb
```

## Usage

```ruby
require 'render_html_erb'

# Extend your class with the module
class MyRenderer
  extend RenderHtmlErb
end

# Render an ERB template with locals
renderer = MyRenderer.new
html_output = renderer.render_html_template('path/to/template.html.erb', 
  name: 'John',
  age: 30,
  city: 'New York'
)

puts html_output
```

## Example Template

Given a template file `template.html.erb`:

```html
<h1>Hello <%= name %>!</h1>
<p>You are <%= age %> years old and live in <%= city %>.</p>
```

The rendered output would be:

```html
<h1>Hello John!</h1>
<p>You are 30 years old and live in New York.</p>
```

## Methods

### `render_html_template(file_path, **locals)`

Renders an ERB template file with the provided local variables.

- **file_path**: Path to the ERB template file (supports `.html.erb` extension)
- **locals**: Hash of local variables to pass to the template

## Development

After checking out the repo, run `bin/setup` to install dependencies. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run:
```bash
bundle exec rake install
```

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/render_html_erb.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).