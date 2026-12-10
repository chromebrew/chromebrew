require 'package'
require_relative 'devin_cli'
require_relative 'devin_desktop'

class Devin < Package
  description 'Agent Development Environment for local and cloud agents'
  homepage 'https://devin.ai/'
  devin_cli_ver = Object.const_get('Devin_cli').version.to_s
  devin_desktop_ver = Object.const_get('Devin_desktop').version.to_s
  version "#{devin_cli_ver}-#{devin_desktop_ver}"
  license 'Cognition Terms of Service'
  compatibility 'x86_64'

  is_fake

  def self.preflight
    puts '1 = Devin CLI'
    puts '2 = Devin Desktop'
    puts '0 = Cancel'
    print 'Select package [0]: '

    while (pkg = $stdin.gets.chomp.downcase.to_i)
      pkg = 0 if pkg.negative? || pkg > 2
      case pkg
      when 1
        depends_on 'devin_cli'
        break
      when 2
        min_glibc '2.28'
        depends_on 'devin_desktop'
        break
      when 0
        abort
      end
    end
  end
end
