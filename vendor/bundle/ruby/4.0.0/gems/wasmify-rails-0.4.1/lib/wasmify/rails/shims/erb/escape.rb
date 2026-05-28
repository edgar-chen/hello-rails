# Pure Ruby fallback for WASM - replaces erb/escape C extension
require "cgi/escape"

class ERB
  module Escape
    def html_escape(s)
      CGI.escapeHTML(s.to_s)
    end
    module_function :html_escape
  end
end
