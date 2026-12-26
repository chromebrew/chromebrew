require 'buildsystems/ruby'

class Ruby_rbs < RUBY
  description 'RBS is the language for type signatures for Ruby and standard library definitions.'
  homepage 'https://github.com/ruby/rbs'
  version "4.4.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '660f8c64c85500b315c0b368ade148f3116fa6421487c8bb88b095a0d6984591',
     armv7l: '660f8c64c85500b315c0b368ade148f3116fa6421487c8bb88b095a0d6984591',
       i686: '05052c36756aacac3627055fed5c8f3b56d1739064dbe18afde5867eb8b903cd',
     x86_64: 'bfdcaadbe7f3478da18b68f48284435d678123dcca8919aca3dd0469112112f4'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical
  depends_on 'ruby_logger' # R
  depends_on 'ruby_tsort' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end
