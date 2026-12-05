require 'buildsystems/pip'

class Py3_sqlalchemy < Pip
  description 'SQLalchemy is a database toolkit for Python.'
  homepage 'https://sqlalchemy.org'
  version "2.1.10-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0356b7527b7c9eccfc6bfc4b597c478c8804099d1eea1a08f81e6fb1bfb9c812',
     armv7l: '0356b7527b7c9eccfc6bfc4b597c478c8804099d1eea1a08f81e6fb1bfb9c812',
       i686: 'b4f3f91d89c4a1f93452111adc181a63c66a0615105cb8d34c27251097e62f9a',
     x86_64: 'a39173b4fd4272111398382924441edbda1e8dfe65ae8b737e86631b69e0b96c'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
