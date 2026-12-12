require 'buildsystems/autotools'

class Magic < Autotools
  description 'Magic is a venerable VLSI layout tool'
  homepage 'http://opencircuitdesign.com/magic/'
  version '8.3.714'
  license 'HPND-UC-export-US'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/RTimothyEdwards/magic.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7e3a147863f6895d99e1b9d886c56ca7974527d6123c7ccaab52c16ef71fb7ec',
     armv7l: '7e3a147863f6895d99e1b9d886c56ca7974527d6123c7ccaab52c16ef71fb7ec',
     x86_64: '677909bfd594eed58b7e5c990dda1f222961db34c8f189385b189a07c4b9bc18'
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
