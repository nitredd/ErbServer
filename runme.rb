# frozen_string_literal: true

# if __FILE__ == $0
#
# end

require 'rackup'
require_relative 'router'

handler = Rackup::Handler.default
handler.run(Router.route, Port: 9292)