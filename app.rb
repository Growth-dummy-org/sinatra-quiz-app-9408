# Ruby Sinatra quiz app (build variant 3)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-quiz-123"

ITEMS = []

get "/quizs" do
  ITEMS.join("\n")
end

post "/quizs" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
