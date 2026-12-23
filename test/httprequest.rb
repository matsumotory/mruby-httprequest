assert 'HttpRequest#create_http_request leaves the Hash of headers as it is' do
  headers = { 'X-User' => 'bob' }
  http = HttpRequest.new

  request = http.create_http_request('POST', 'the body', headers)
  assert_equal({ 'X-User' => 'bob', 'body' => 'the body', 'Content-Length' => 8 }, request)
  assert_equal({ 'X-User' => 'bob' }, headers)

  # the next request has nothing of the one before it
  assert_equal({ 'X-User' => 'bob' }, http.create_http_request('GET', nil, headers))
  assert_equal({}, http.create_http_request('GET', nil, nil))
end
