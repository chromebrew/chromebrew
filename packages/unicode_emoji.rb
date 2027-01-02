require 'package'

class Unicode_emoji < Package
  description 'Unicode Emoji Data Files'
  homepage 'https://www.unicode.org/emoji/'
  version '18.0.0'
  license 'unicode'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3ec987a42709f761abbf5cf11d4a8e62b67c5a90cb1dcedb6abc811cf9bb5cd6',
     armv7l: '3ec987a42709f761abbf5cf11d4a8e62b67c5a90cb1dcedb6abc811cf9bb5cd6',
       i686: 'c5e083c8aabfb18dd32a4254a4e958deeecba3f64248d29029d7203ee10b6daf',
     x86_64: 'b192212e857ba9593cd700b569ed3cc84acb952d409393feebe2f6e82bd05405'
  })

  depends_on 'unicode_character_database' => :logical

  no_source_build

  def self.install
    FileUtils.mkdir_p("#{CREW_DEST_PREFIX}/share/unicode/emoji")
    %w[sequences test zwj-sequences].each do |sequence|
      system "curl -Lsf https://www.unicode.org/Public/#{version}/emoji/emoji-#{sequence}.txt -o #{CREW_DEST_PREFIX}/share/unicode/emoji/emoji-#{sequence}.txt"
    end
  end
end
