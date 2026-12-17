# Adapted from Arch Linux python-markdown-it-py PKGBUILD at:
# https://github.com/archlinux/svntogit-community/raw/packages/python-markdown-it-py/trunk/PKGBUILD

require 'buildsystems/pip'

class Py3_markdown_it_py < Pip
  description 'Python port of markdown-it. Markdown parsing, done right!'
  homepage 'https://github.com/executablebooks/markdown-it-py'
  version '4.4.0'
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '42590b94fb1c1baa0e4faa1b265b45b969b599cfc5ed1a019bc4009c14fccfdc',
     armv7l: '42590b94fb1c1baa0e4faa1b265b45b969b599cfc5ed1a019bc4009c14fccfdc',
       i686: 'fbef2ee45cc1822907cef3ac3a179034f150283dbca67357c8ee5a2e019f3b07',
     x86_64: '85d2058980829b97f060737075e5f3890dbd14faefc52b7ce93039ed585fd02e'
  })

  depends_on 'py3_mdurl'
  depends_on 'python3' => :logical

  no_source_build
end
