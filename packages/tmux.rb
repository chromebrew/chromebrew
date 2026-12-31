require 'buildsystems/autotools'

class Tmux < Autotools
  description 'tmux is a terminal multiplexer'
  homepage 'https://tmux.github.io/'
  version '3.8b'
  license 'ISC'
  compatibility 'all'
  source_url 'https://github.com/tmux/tmux.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '37b3d48aca1f1ad78a15cc882f5f89491308f50018066ea92744c76303a8124d',
     armv7l: '37b3d48aca1f1ad78a15cc882f5f89491308f50018066ea92744c76303a8124d',
       i686: '045cbd88bde0405dfd7e40e2ff3094ef33ceb9ef624e43d6bee50640e8119616',
     x86_64: '79e8ef765268cf16d034662d045eeeb9881ba9cd361cc21494c88cea78e335b9'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libevent' => :executable
  depends_on 'ncurses' => :executable
end
