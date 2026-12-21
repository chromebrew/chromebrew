require 'buildsystems/cmake'

class Ayatana_indicator_messages < CMake
  description 'Ayatana Indicator Messages Applet'
  homepage 'https://github.com/AyatanaIndicators/ayatana-indicator-messages'
  version '24.5.1'
  license 'GPL-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/AyatanaIndicators/ayatana-indicator-messages.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '860d2fa4135c7485692151fc899015bb97d042da22aa87f9f71790dc5e0a57c5',
     armv7l: '860d2fa4135c7485692151fc899015bb97d042da22aa87f9f71790dc5e0a57c5',
     x86_64: '7df8a4ab52fde9dca82e2aff5d8065babb82b9df0535c77692d79f8a0f2fb325'
  })

  depends_on 'accountsservice' => :library
  depends_on 'cmake_extras' => :build
  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gobject_introspection' => :library
  depends_on 'intltool' => :library
  depends_on 'vala' => :library
end
