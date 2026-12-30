require 'buildsystems/meson'

class Pkgconf < Meson
  description 'Package compiler and linker metadata toolkit'
  homepage 'https://github.com/pkgconf/pkgconf'
  version '3.0.12'
  license 'ISC'
  compatibility 'all'
  source_url 'https://github.com/pkgconf/pkgconf.git'
  git_hashtag "pkgconf-#{version}"
  source_sha256 '37d40b9eecd4ffae492ee458dd12047713baf245d2b653e82b81be3c735da0e6'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'edc47fac4520a238f2b33a6d41f2c90a808ef12a01d3839872b84a04c2dc5487',
     armv7l: 'edc47fac4520a238f2b33a6d41f2c90a808ef12a01d3839872b84a04c2dc5487',
       i686: 'd856dee36910148ddc9bd3161d46d8b08c4273a61aa089e0349b096ecdce6302',
     x86_64: '0840fd45c6d8c65e62d0a75f8a4c3b2150916d8f2d23e61a49a233605a070b82'
  })

  depends_on 'gcc_lib' # R
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  conflicts_ok # Conflicts with pkg_config

  meson_options "-Dwith-system-libdir=#{CREW_LIB_PREFIX} \
    -Dwith-system-includedir=#{CREW_PREFIX}/include"

  meson_install_extras do
    File.write 'pkgconf_envd', <<~PKGCONFEOF
      export PKG_CONFIG=#{CREW_PREFIX}/bin/pkgconf
    PKGCONFEOF
    FileUtils.install 'pkgconf_envd', "#{CREW_DEST_PREFIX}/etc/env.d/pkgconf", mode: 0o644
    FileUtils.ln_sf "#{CREW_PREFIX}/bin/pkgconf", "#{CREW_DEST_PREFIX}/bin/pkg-config"
  end
end
