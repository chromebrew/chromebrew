require 'buildsystems/autotools'

class Lttng_tools < Autotools
  description 'Linux Trace Toolkit: next generation is a modern toolkit for tracing Linux systems and applications.'
  homepage 'https://lttng.org/'
  version '2.16.1'
  license 'LGPL-2.1-only, MIT, GPL-2.0-only, GPL-3.0-or-later, BSD-2-Clause, BSD-3-Clause'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://lttng.org/files/lttng-tools/lttng-tools-#{version}.tar.bz2"
  source_sha256 '5cb7e2c74303a5544202f5e487e8d80b747733cf979d7ef04a9aa7795fc92f52'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '48b2e39c3644f24cd6848275cef107809ce6fbb971c45cf060c621375d80b877',
     armv7l: '48b2e39c3644f24cd6848275cef107809ce6fbb971c45cf060c621375d80b877',
     x86_64: 'a09299cec72aa0c5fafde6a796ee29a9d5ffff70ec62a46d85606bb5f5abf609'
  })

  depends_on 'babeltrace' => :build
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libkmod' => :executable
  depends_on 'liburcu' => :library
  depends_on 'libxml2' => :library
  depends_on 'lttng_ust' => :library
  depends_on 'numactl' => :library
  depends_on 'popt' => :executable
end
