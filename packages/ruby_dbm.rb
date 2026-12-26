require 'buildsystems/ruby'

class Ruby_dbm < RUBY
  description 'Provides a wrapper for the UNIX-style Database Manager Library.'
  homepage 'https://github.com/ruby/dbm'
  version "1.1.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '7197f751d5453bc52b7a61d276899a94eaa47f558d1412a4d46ec9d4f76c3d35',
     armv7l: '7197f751d5453bc52b7a61d276899a94eaa47f558d1412a4d46ec9d4f76c3d35',
       i686: '8325d50d1663ab4aa08b1067035f1d7698622c4647d0fc325967dd033b2f810c',
     x86_64: '0ebc7226330551640326d67082be168deb12a158b099a06b87101d570fb9c375'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libdb' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end
