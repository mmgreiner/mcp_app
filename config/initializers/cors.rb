Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins '*'  # You can restrict this to MCP Inspector’s origin later

    resource '/mcp*',
      headers: :any,
      methods: [:get, :post, :options],
      expose: ['Content-Type'],
      max_age: 600
  end
end
