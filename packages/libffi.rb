require 'buildsystems/autotools'

class Libffi < Autotools
  description 'The libffi library provides a portable, high level programming interface to various calling conventions.'
  homepage 'https://sourceware.org/libffi/'
  version '3.8.3-1'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/libffi/libffi.git'
  git_hashtag "v#{version.split('-').first}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '028baac55fec2cfcaa6bf116e39343cb44502c509a9d5627a408d5c666c25703',
     armv7l: '028baac55fec2cfcaa6bf116e39343cb44502c509a9d5627a408d5c666c25703',
       i686: '587ee65220c95fcf15bad11441b5fefb2193607cd6ee9d8782e9dacedade5fa7',
     x86_64: '0c33950ee07b2e9ec5891152ab3dcd09e304b9474443666afbffdc3cb9fb2299'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  # run_tests         # DejaGNU required

  # See https://git.launchpad.net/ubuntu/+source/libffi/tree/debian/rules?h=applied/ubuntu/plucky-devel
  autotools_configure_options "--build=#{CREW_TARGET}\
    --disable-builddir \
    --disable-docs \
    --disable-exec-static-tramp \
    --enable-shared \
    --enable-pax_emutramp=experimental \
    --host=#{CREW_TARGET} \
    --without-gcc-arch"

  def self.patch
    patches = [
      # Fix for glibc older than 2.34: -lpthread when needed for pthread_atfork()
      ['https://github.com/libffi/libffi/pull/1204.patch', 'fdb149cb18cf94efd7798dba5d70ff0018556d80f516d1ddc8f430d11da0a15d']
    ]
    ConvenienceFunctions.patch(patches)
  end

  autotools_install_extras do
    FileUtils.install '.libs/libffi_convenience.a', "#{CREW_DEST_LIB_PREFIX}/libffi_pic.a", mode: 0o644
  end
end
