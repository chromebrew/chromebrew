require 'package'

class Deno < Package
  description 'A secure runtime for JavaScript and TypeScript'
  homepage 'https://deno.land'
  version '2.9.10'
  license 'MIT'
  compatibility 'x86_64'
  source_url "https://dl.deno.land/release/v#{version}/deno-x86_64-unknown-linux-gnu.zip"
  source_sha256 '8e107a598f66d9d48f1999265db7a6e9fc4f3454c30a1a0fe5e02b7ea46f2cd4'

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'zip' => :executable

  no_compile_needed
  print_source_bashrc

  def self.install
    FileUtils.install 'deno', "#{CREW_DEST_PREFIX}/bin/deno", mode: 0o755
    system "#{CREW_DEST_PREFIX}/bin/deno completions > 10-deno"
    FileUtils.install '10-deno', "#{CREW_DEST_PREFIX}/etc/env.d/10-deno", mode: 0o644
  end
end
