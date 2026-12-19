-- Show the text of a link, but not the link, when its target is known to
-- be unsafe today. The Markdown keeps the spec text unchanged.
-- wamp.ws: the domain has lapsed and now sends visitors to a gambling site.
local unsafe = {
  "^https?://wamp%.ws",
}

function Link(link)
  for _, pattern in ipairs(unsafe) do
    if link.target:match(pattern) then
      return link.content
    end
  end
end
