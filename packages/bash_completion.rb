require 'buildsystems/autotools'

class Bash_completion < Autotools
  description 'Programmable completion functions for bash'
  homepage 'https://github.com/scop/bash-completion'
  version '2.19.0'
  license 'GPL-2+'
  compatibility 'all'
  source_url 'https://github.com/scop/bash-completion.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e6cdea747aad6a7086080785ebd8acbe626d34e27ed36959455a8b0c269d4bbe',
     armv7l: 'e6cdea747aad6a7086080785ebd8acbe626d34e27ed36959455a8b0c269d4bbe',
       i686: '66dc9fbcd717b4f84d34e71e258b9ee64013416a4c1cfc04ca9af363d1824e01',
     x86_64: 'e0f18085df5f0e2ccf1921d5ab4ed0655be4ee00ae1130ef1201ccc2c0053a45'
  })

  depends_on 'bash' => :logical

  print_source_bashrc
end
