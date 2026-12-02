require 'buildsystems/pip'

class Py3_bcrypt < Pip
  description 'Modern password hashing for your software and your servers.'
  homepage 'https://github.com/pyca/bcrypt/'
  version "5.0.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cfbf9fccfdf243b513d01384b309a80cb3f932a9d2ca524ee4134ec5755ab938',
     armv7l: 'cfbf9fccfdf243b513d01384b309a80cb3f932a9d2ca524ee4134ec5755ab938',
       i686: '2398efe0f332b8627e28cc7ee02fc0644811e0b472723e09a209d177c9d85e4b',
     x86_64: '4aec51c5b449c9e673412b1ec8e3d30a1d60dbda8b9b9b7d745c70064b1d9af8'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3'
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end
