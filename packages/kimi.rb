require 'package'
require_relative 'kimi_cli'
require_relative 'kimi_desktop'

class Kimi < Package
  description 'Kimi Code is an intelligent programming service for developers'
  homepage 'https://www.kimi.com/code'
  kimi_cli_ver = Object.const_get('Kimi_cli').version.to_s
  kimi_desktop_ver = Object.const_get('Kimi_desktop').version.to_s
  version "#{kimi_cli_ver}-#{kimi_desktop_ver}"
  license 'MIT'
  compatibility 'x86_64'
  min_glibc '2.28'

  is_fake

  def self.preflight
    puts '1 = Kimi CLI'
    puts '2 = Kimi Desktop'
    puts '0 = Cancel'
    print 'Select package [0]: '

    while (pkg = $stdin.gets.chomp.downcase.to_i)
      pkg = 0 if pkg.negative? || pkg > 2
      case pkg
      when 1
        depends_on 'kimi_cli'
        break
      when 2
        depends_on 'kimi_desktop'
        break
      when 0
        abort
      end
    end
  end
end
