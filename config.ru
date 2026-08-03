# frozen_string_literal: true

require "rack"

app = lambda do |_env|
  [
    200,
    { "Content-Type" => "text/plain" },
    ["Intentionally vulnerable Ruby dependency fixture\n"]
  ]
end

run app
