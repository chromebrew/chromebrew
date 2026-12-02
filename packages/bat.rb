require 'buildsystems/rust'

class Bat < RUST
  description 'Clone of cat with syntax highlighting and Git integration'
  homepage 'https://github.com/sharkdp/bat'
  version '0.27.0'
  license 'Apache-2.0, MIT'
  compatibility 'all'
  source_url 'https://github.com/sharkdp/bat.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '37f80ac4c45e4147623b5d593da4b6a412bfd504ef45b8c8c8cd2f7af786de61',
     armv7l: '37f80ac4c45e4147623b5d593da4b6a412bfd504ef45b8c8c8cd2f7af786de61',
       i686: 'af39fc2b0daa7d5ac8ad3031dbd90520e94ef956eefbc28e8d42926b69e6fa6b',
     x86_64: 'beaaba669a348143f327a89e6711bcd93d15156cea926240bf33ff6c3ac2ef90'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'rust' => :build

  print_source_bashrc

  # This is how the bat CI generates assets.
  pre_rust_options 'BAT_ASSETS_GEN_DIR=generated'
  rust_install_extras do
    FileUtils.install 'generated/assets/completions/bat.bash', "#{CREW_DEST_PREFIX}/etc/bash.d/10-bat", mode: 0o644
    FileUtils.install 'generated/assets/manual/bat.1', "#{CREW_DEST_MAN_PREFIX}/man1/bat.1", mode: 0o644
  end
end
