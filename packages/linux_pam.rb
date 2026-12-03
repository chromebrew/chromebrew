require 'buildsystems/meson'

class Linux_pam < Meson
  description 'Linux PAM (Pluggable Authentication Modules for Linux) project'
  homepage 'https://github.com/linux-pam/linux-pam'
  version '1.7.4'
  license 'BSD-3'
  compatibility 'all'
  source_url 'https://github.com/linux-pam/linux-pam.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'eefea8fb64037a4c23b9c3ea4cb9d15b0d7c84126e5decd89f3329efe547ed39',
     armv7l: 'eefea8fb64037a4c23b9c3ea4cb9d15b0d7c84126e5decd89f3329efe547ed39',
       i686: '52bc68704a9fd8318107bc8c2e82122356f63d712d676a4d8c81c4d281d53261',
     x86_64: '49a47219a7670273759c6eb88ee76b4691857a95f23357bb2fe12ac6e9d48add'
  })

  depends_on 'gdbm' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libeconf' => :library
  depends_on 'libxcrypt' => :logical

  no_mold

  meson_options '-Ddb=gdbm \
      -Ddocs=disabled \
      -Dselinux=disabled \
      -Dnis=disabled'

  meson_build_extras do
    # We need to move libcrypt.so out of the way so libxcrypt is used.
    FileUtils.mv "#{CREW_LIB_PREFIX}/libcrypt.so.bak", "#{CREW_LIB_PREFIX}/libcrypt.so" if File.file? "#{CREW_LIB_PREFIX}/libcrypt.so.bak"
  end

  def self.prebuild
    # We need to move libcrypt.so out of the way so libxcrypt is used.
    FileUtils.mv "#{CREW_LIB_PREFIX}/libcrypt.so", "#{CREW_LIB_PREFIX}/libcrypt.so.bak" if File.file? "#{CREW_LIB_PREFIX}/libcrypt.so"
  end
end
