# frozen_string_literal: true
module Router
  class << self
    attr_accessor :route
  end

  # We use a lambda instead of a Proc so we can use "return" statements
  @route = lambda do |env|
    req_path = env['REQUEST_PATH']
    case req_path

    # Home page
    when '/'
      if File.exist?('index.erb')
        content = File.read('index.erb')
        content = ERB.new(content).result(binding)
        return [200, {'content-type' => 'text/html'}, [content]]
      end

    # Public static resources, but can also be ERB
    when %r{\A/public/(.*)\z}
      content = File.read('public/' + $1)
      if $1.end_with?('.erb')
        content = ERB.new(content).result(binding)
      end
      return [200, {'content-type' => 'text/html'}, [content]]

    # Style sheets
    when %r{\A/styles/(.*).css\z}
      content = File.read('styles/' + $1)
      return [200, {'content-type' => 'text/css'}, [content]]

    # Javascript
    when %r{\A/scripts/(.*).js\z}
      content = File.read('scripts/' + $1)
      return [200, {'content-type' => 'application/x-javascript'}, [content]]

    # Images
    when %r{\A/images/(.*).(jpg|jpeg|png|gif|svg|ico)\z}
      content = File.read('images/' + $1 + '.' + $2)
      return [200, {'content-type' => ('image/' + $2)}, [content]]

    else
        # An ERB file
        if req_path.end_with?('.erb')
          content = File.read('.' + req_path)
          content = ERB.new(content).result(binding)
          return [200, {'content-type' => 'text/html'}, [content]]

        # An ERB file, minus the file extension
        elsif File.exist?('.' + req_path + '.erb')
          content = File.read('.' + req_path + '.erb')
          content = ERB.new(content).result(binding)
          return [200, {'content-type' => 'text/html'}, [content]]
        else

          # File not found
          return [404, {'content-type' => 'text/plain'}, ['Not found']]
        end

    end
  end
end
