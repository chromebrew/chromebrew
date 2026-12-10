require 'buildsystems/autotools'

class Magic < Autotools
  description 'Magic is a venerable VLSI layout tool'
  homepage 'http://opencircuitdesign.com/magic/'
  version '8.3.711'
  license 'HPND-UC-export-US'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/RTimothyEdwards/magic.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5947002e7d1bf7f3ccbe1828ec248361ed05a876223d4d1fcdd02b20e44fd223',
     armv7l: '5947002e7d1bf7f3ccbe1828ec248361ed05a876223d4d1fcdd02b20e44fd223',
     x86_64: '2a0d35aee5d23508c2d84896797ed261f918b0ed977eea6391b6aab9f46ed9da'
  })

  depends_on 'cairo' => :executable
  depends_on 'fontconfig' => :build
  depends_on 'freetype' => :build
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'harfbuzz' => :build
  depends_on 'libglu' => :executable
  depends_on 'libglvnd' => :executable
  depends_on 'libx11' => :executable
  depends_on 'libxext' => :executable
  depends_on 'mesa' => :build
  depends_on 'readline' => :executable
  depends_on 'tcl' => :build
  depends_on 'tk' => :build
  depends_on 'zlib' => :executable

  tcl_ver = `grep version #{CREW_PACKAGES_PATH}/tcl.rb | head -1 | cut -d\\' -f2 | cut -d. -f1,2`.chomp
  autotools_configure_options " \
    --with-tcl=#{CREW_PREFIX}/include/tcl#{tcl_ver} \
    --with-tk=#{CREW_PREFIX}/include \
    --with-opengl"

  autotools_install_extras do
    FileUtils.mv "#{CREW_DEST_PREFIX}/lib", CREW_DEST_LIB_PREFIX if ARCH.eql?('x86_64')
  end
end
