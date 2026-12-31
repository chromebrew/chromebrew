require 'buildsystems/pip'

class Py3_wcwidth < Pip
  description 'WCWidth measures the displayed width of unicode strings in a terminal.'
  homepage 'https://github.com/jquast/wcwidth/'
  version "0.9.7-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1d22d753ae1c7fd6f71fa6e8a1519144f6ad4d8abe0f146c187f513f521312dd',
     armv7l: '1d22d753ae1c7fd6f71fa6e8a1519144f6ad4d8abe0f146c187f513f521312dd',
       i686: 'ae266535aff619cbf47619add9cfd87f4a1af017720436981801f9d816b00787',
     x86_64: '52525f7b830056cde0558f0394740c6882b9e447274e0eb42060af78460b99db'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
