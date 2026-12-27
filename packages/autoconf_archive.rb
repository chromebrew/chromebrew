require 'buildsystems/autotools'

class Autoconf_archive < Autotools
  description 'GNU Autoconf Archive is a collection of freely re-usable Autoconf macros.'
  homepage 'https://www.gnu.org/software/autoconf-archive/'
  version '2026.12.26'
  license 'GPL-3'
  compatibility 'all'
  source_url "https://ftp.gnu.org/gnu/autoconf-archive/autoconf-archive-#{version}.tar.xz"
  source_sha256 '82195c897bde411400d15addbf7c6df8c39237e3ae324b336f1beaf3b47349a9'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c2269f65cb6a1865bdab19f021874c83f9f25e1eb769ac19de5d9cf6b739443a',
     armv7l: 'c2269f65cb6a1865bdab19f021874c83f9f25e1eb769ac19de5d9cf6b739443a',
       i686: '012a30110fc5e8274fdb9bb19c59781b946cecdf77cd185cd4293b9751893a97',
     x86_64: '6fd6970f21e1b9106a2e11cd0a2bf33463be8787d02896fc1fab3363397d345e'
  })
end
