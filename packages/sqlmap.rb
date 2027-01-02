require 'buildsystems/pip'

class Sqlmap < Pip
  description 'sqlmap is an open source penetration testing tool that automates the process of detecting and exploiting SQL injection flaws and taking over of database servers.'
  homepage 'https://sqlmap.org/'
  version "2.0-#{CREW_PY_VER}"
  license 'GPL-2'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '78576d3cd22334c1adae6ceb79a027738ba28bf42e97ce69c5f7692ec196d8a7',
     armv7l: '78576d3cd22334c1adae6ceb79a027738ba28bf42e97ce69c5f7692ec196d8a7',
       i686: 'd76daba565b359e778116c4f983c36b8595a17545ac32d486190d02dfc21558b',
     x86_64: '69935551219da38a3fe466e4974e53430dc9485bfd97a2ee65f70d9eecc60fbf'
  })

  depends_on 'python3' => :logical
  depends_on 'python3', '>= 3.12.0'

  no_source_build
end
