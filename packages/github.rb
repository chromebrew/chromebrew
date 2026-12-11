require 'package'
require_relative 'github_cli'
require_relative 'github_desktop'

class Github < Package
  description 'Official Github tools'
  homepage 'https://github.com/'
  github_cli_ver = Object.const_get('Github_cli').version.to_s
  github_desktop_ver = Object.const_get('Github_desktop').version.to_s
  version "#{github_cli_ver}-#{github_desktop_ver}"
  license 'MIT'
  compatibility 'all'

  is_fake

  def self.preflight
    puts '1 = Github CLI'
    puts '2 = Github Desktop'
    puts '0 = Cancel'
    print 'Select package [0]: '

    while (pkg = $stdin.gets.chomp.downcase.to_i)
      pkg = 0 if pkg.negative? || pkg > 2
      case pkg
      when 1
        depends_on 'github_cli'
        break
      when 2
        min_glibc '2.29'
        depends_on 'github_desktop'
        break
      when 0
        abort
      end
    end
  end
end
