require 'buildsystems/autotools'

class Tk < Autotools
  description 'Tk is a graphical user interface toolkit that takes developing desktop applications to a higher level than conventional approaches.'
  homepage 'https://www.tcl-lang.org'
  version '9.1.0'
  license 'tcltk'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://downloads.sourceforge.net/project/tcl/Tcl/#{version}/tk#{version}-src.tar.gz"
  source_sha256 '772ce7a97c07c2db4c957c93af7ab4dff4bd3037772836b6afbcd0974023b3d6'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3b6fae3bb22580af17c7b81cde2d009325ceae920c33f46a372c37498968d224',
     armv7l: '3b6fae3bb22580af17c7b81cde2d009325ceae920c33f46a372c37498968d224',
     x86_64: 'da87c608f95e7b88aba6ac74e421359595e65a73b24741abc460128d6dc387aa'
  })

  binary_sha256({
    aarch64: '8d9a9dbbdabb8da61543a49d34fac357d9496fed5f66e5ae4d618042f5ad08ff',
     armv7l: '8d9a9dbbdabb8da61543a49d34fac357d9496fed5f66e5ae4d618042f5ad08ff',
     x86_64: '2e4c900d96f5ae9fb2a5d360b0f1f40344ddd6fb6105ca4e0fdd371b0f5224c3'
  })

  depends_on 'fontconfig' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'harfbuzz' => :library
  depends_on 'libx11' => :library
  depends_on 'libxext' => :library
  depends_on 'libxft' => :library
  depends_on 'libxrender' => :library
  depends_on 'libxss' => :library
  depends_on 'tcl' => :executable
  depends_on 'zlib' => :library

  no_lto

  autotools_build_relative_dir 'unix'
  autotools_pre_configure_options "CFLAGS='-I#{CREW_PREFIX}/include/tcl#{version.rpartition('.')[0]}'"
  autotools_configure_options "--with-tcl=#{CREW_LIB_PREFIX} \
          --enable-threads \
          --#{ARCH == 'x86_64' ? 'enable' : 'disable'}-64bit"

  autotools_install_extras do
    FileUtils.ln_s "#{CREW_PREFIX}/bin/wish#{version.rpartition('.')[0]}", "#{CREW_DEST_PREFIX}/bin/wish"
    if ARCH.eql?('x86_64')
      # FileUtils.mkdir_p  CREW_DEST_LIB_PREFIX
      FileUtils.mv Dir["#{CREW_DEST_PREFIX}/lib/tk#{version.rpartition('.')[0]}/*"], "#{CREW_DEST_LIB_PREFIX}/tk#{version.rpartition('.')[0]}"
    end
    Dir['../library/*.tcl'].each do |tclpath|
      tcl = File.basename(tclpath)
      FileUtils.install tclpath, "#{CREW_DEST_LIB_PREFIX}/#{tcl}", mode: 0o644
    end
    Dir['../library/ttk/*.tcl'].each do |tclpath|
      tcl = File.basename(tclpath)
      FileUtils.install tclpath, "#{CREW_DEST_LIB_PREFIX}/ttk/#{tcl}", mode: 0o644
    end
  end
end
