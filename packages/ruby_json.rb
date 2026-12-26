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
    aarch64: 'c623712dfbb729e7dc477a2ac2651bc554eea45fef4d62058a278226fd0cafc4',
     armv7l: 'c623712dfbb729e7dc477a2ac2651bc554eea45fef4d62058a278226fd0cafc4',
       i686: 'fd39992046b3e8a9646d02987d65ccfce38bbe4984351cd401eccc597d180b61',
     x86_64: '85e28347b914f376852b97d6eafb3ea07cf359f36a533533bb11b883533a5452'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end
