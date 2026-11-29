require 'package'

class Act < Package
  description 'Run your GitHub Actions locally'
  homepage 'https://github.com/nektos/act'
  version '0.2.99'
  license 'MIT'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/nektos/act/releases/download/v#{version}/act_Linux_armv7.tar.gz",
     armv7l: "https://github.com/nektos/act/releases/download/v#{version}/act_Linux_armv7.tar.gz",
       i686: "https://github.com/nektos/act/releases/download/v#{version}/act_Linux_i386.tar.gz",
     x86_64: "https://github.com/nektos/act/releases/download/v#{version}/act_Linux_x86_64.tar.gz"
  })
  source_sha256({
    aarch64: 'ef748a8f89f47bc288c19b445b550f013c2654fece24920f3f96f831589b78c0',
     armv7l: 'ef748a8f89f47bc288c19b445b550f013c2654fece24920f3f96f831589b78c0',
       i686: '446348607a7677a99134fbfb3db98f44e30bac42ea590bdccb1fe8a1f9433551',
     x86_64: '244abf6b011257ae959be907d618a8243863991020190c9107e151b545e32cdd'
  })

  no_compile_needed
  no_shrink

  def self.install
    FileUtils.install 'act', "#{CREW_DEST_PREFIX}/bin/act", mode: 0o755
  end
end
