require 'buildsystems/ruby'

class Ruby_json < RUBY
  description 'This is a JSON implementation as a Ruby extension in C.'
  homepage 'https://flori.github.io/json'
  version "3.3.2-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '2e071c6d42c66ea0bf423634ba1542f4a498f514a787f6538618116bea5b88ec',
     armv7l: '2e071c6d42c66ea0bf423634ba1542f4a498f514a787f6538618116bea5b88ec',
       i686: '2b56fcf0a6659921ad77a763002261869f6c379e81cbc1feba08d69d1eb24170',
     x86_64: '79bbbb715a39edd9520657c19562659d6f513c52d7d3309deda673746a3c5d88'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end
