require 'buildsystems/autotools'

class Cc65 < Autotools
  description 'Complete cross development package for 65(C)02 systems'
  homepage 'https://cc65.github.io/'
  version '2fa92f9'
  license 'Zlib'
  compatibility 'all'
  source_url 'https://github.com/cc65/cc65.git'
  git_hashtag '2fa92f96007ef62a6b1a3d09a582f8330413e895'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a40ef6bf799254568874b4ef724483ffaeb695f63829e1f3722480b1ee9f8907',
     armv7l: 'a40ef6bf799254568874b4ef724483ffaeb695f63829e1f3722480b1ee9f8907',
       i686: 'e2f41e3472fe50f61ae4d10cdfe7b50e3bb829a14231aad867ac9d3ed5bc3462',
     x86_64: 'fcd5ec38685a6c4061cffe47123fe420c852709d9af3a0a4c2114f46154cc69d'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  no_fhs

  autotools_skip_configure
  autotools_pre_make_options 'PREFIX=.'
  autotools_install_extras do
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/include/cc65"
    FileUtils.install Dir['bin/*'], "#{CREW_DEST_PREFIX}/bin", mode: 0o755
    FileUtils.mv Dir['include/*'], "#{CREW_DEST_PREFIX}/include/cc65"
    FileUtils.mv 'cfg', CREW_DEST_PREFIX
  end
end
