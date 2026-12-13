require 'buildsystems/autotools'

class Which < Autotools
  description 'which shows the full path of (shell) commands.'
  homepage 'https://carlowood.github.io/which/'
  version '2.26'
  license 'GPL-3'
  compatibility 'all'
  source_url "https://ftp.gnu.org/gnu/which/which-#{version}.tar.gz"
  source_sha256 '758dc7d6fb44b9a2812a2884cacc6d19227dd3258d165357381a752cfa94f4b2'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2cab1727bd932ced9043a460ed00bcfaf8f742f18707df3d9401ce8349e4537f',
     armv7l: '2cab1727bd932ced9043a460ed00bcfaf8f742f18707df3d9401ce8349e4537f',
       i686: '2803017103ad70779a9dcbf6a934f84dce824f11550885159d983bb49fa69b73',
     x86_64: 'a3fb4cde9cc7adce2ab2ec32228c7fc8bba1bf74bb2585ad7662fdd99e8ec30a'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  autotools_skip_autoreconf
end
