require 'buildsystems/pip'

class Py3_markdown < Pip
  description 'Markdown is a Python implementation of Markdown.'
  homepage 'https://python-markdown.github.io/'
  version "3.11.5-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0b7e023833f2e13232947eed2f8741b3c345e9be0809922936436ce91a68badc',
     armv7l: '0b7e023833f2e13232947eed2f8741b3c345e9be0809922936436ce91a68badc',
       i686: 'aedc2f5195b005f7945633d7b1d64e7f34c456724bfb58122751488cfc1705af',
     x86_64: 'd0beeaa4988b18cb49618cb92409495d698d2385edb578cc7355125b318ff590'
  })

  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
