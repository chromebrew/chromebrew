require 'package'

class Shellcheck < Package
  description 'Static analysis tool for shell scripts'
  homepage 'https://www.shellcheck.net/'
  version '0.12.0'
  license 'GPL-3.0'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/koalaman/shellcheck/releases/download/v#{version}/shellcheck-v#{version}.linux.armv6hf.tar.xz",
     armv7l: "https://github.com/koalaman/shellcheck/releases/download/v#{version}/shellcheck-v#{version}.linux.armv6hf.tar.xz",
       i686: "https://github.com/koalaman/shellcheck/releases/download/v#{version}/shellcheck-v#{version}.linux.x86_64.tar.xz",
     x86_64: "https://github.com/koalaman/shellcheck/releases/download/v#{version}/shellcheck-v#{version}.linux.x86_64.tar.xz"
  })
  source_sha256({
    aarch64: 'ebefe1e1ec65f38e6679d8158e3f67bb5554415e8b2ff1e8252e5265bd7b2bef',
     armv7l: 'ebefe1e1ec65f38e6679d8158e3f67bb5554415e8b2ff1e8252e5265bd7b2bef',
       i686: '28827970d4166f58329182a0593f506ea54b40e34f18414ff43392baff9dc754',
     x86_64: '28827970d4166f58329182a0593f506ea54b40e34f18414ff43392baff9dc754'
  })

  no_compile_needed

  def self.install
    FileUtils.install 'shellcheck', "#{CREW_DEST_PREFIX}/bin/shellcheck", mode: 0o755
  end
end
