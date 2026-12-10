require 'buildsystems/autotools'

class Mcelog < Autotools
  description 'logs and accounts machine checks (in particular memory, IO, and CPU hardware errors) on modern x86 Linux systems.'
  homepage 'https://www.mcelog.org/'
  version '214'
  license 'GPL-2'
  compatibility 'all'
  source_url "https://git.kernel.org/pub/scm/utils/cpu/mce/mcelog.git/snapshot/mcelog-#{version}.tar.gz"
  source_sha256 'a2fa4b75e4634e87dcc3e532f32b40450d22d7010614dda1f7fccde764cf0ea0'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f909b6f134fda54afbd65743ca19c58af68d873c0dd36dd383e7dd3b988b492b',
     armv7l: 'f909b6f134fda54afbd65743ca19c58af68d873c0dd36dd383e7dd3b988b492b',
       i686: '6dc6c89e9ca3a36dcd59c26e2b76e5bc0bb203b33692f0c59ab7ca35c9e22f3d',
     x86_64: 'fe65878d4839eaa7dfe14416d1096f2f3000fdffa0c7d645008a96d60b34ae74'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  def self.patch
    system "sed -i 's,prefix := /usr,prefix := #{CREW_PREFIX},' Makefile"
    system "sed -i 's,etcprefix :=,etcprefix := #{CREW_PREFIX},' Makefile"
  end

  autotools_skip_configure
end
