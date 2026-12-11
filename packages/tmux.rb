require 'buildsystems/autotools'

class Tmux < Autotools
  description 'tmux is a terminal multiplexer'
  homepage 'https://tmux.github.io/'
  version '3.8a'
  license 'ISC'
  compatibility 'all'
  source_url 'https://github.com/tmux/tmux.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5ec2cd1e52616bab02a66d712580e3fd91dec3b6935f805880c25d8915bcf190',
     armv7l: '5ec2cd1e52616bab02a66d712580e3fd91dec3b6935f805880c25d8915bcf190',
       i686: 'bf657954159dd49611b574316bd489e2d9e532c43f71793d941f6cdd0538adf9',
     x86_64: 'ade93be7bbc38bf25d386748dbcec12bbc0921df9cefee801fc4250f12e7341e'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libevent' => :executable
  depends_on 'ncurses' => :executable
end
