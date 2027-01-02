require 'buildsystems/python'

class Sshuttle < Python
  description 'Full-featured VPN over an SSH tunnel'
  homepage 'https://github.com/sshuttle/sshuttle'
  version '2.1.0'
  license 'LGPL-2.1+'
  compatibility 'all'
  source_url 'https://github.com/sshuttle/sshuttle.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c7b08d47dcc5b0cb73b162ded0c96956805724d57215593da4f657c43235b2b4',
     armv7l: 'c7b08d47dcc5b0cb73b162ded0c96956805724d57215593da4f657c43235b2b4',
       i686: '797075f04a988a1b2bbfe2c0d74a53b6c8ed201b66d1f4915d21cda330d92c3c',
     x86_64: 'ba46c71350351e4845f31c956a68984f262fee9f43f34f95c24f703a9f39ab20'
  })

  depends_on 'py3_hatchling'
  depends_on 'py3_psutil'
  depends_on 'python3' => :logical
end
