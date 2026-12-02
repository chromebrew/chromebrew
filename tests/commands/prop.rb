require 'minitest/autorun'
require_relative '../../commands/prop'
require_relative '../../lib/package'

# Add lib to LOAD_PATH
$LOAD_PATH << File.join(CREW_LIB_PATH, 'lib')

class PropCommandTest < Minitest::Test
  def test_no_arguments
    expected_output = <<~EOT
      Explain the purpose of various package boolean properties, and give a property of a package if specified.
      Usage: crew prop <property> <name>
      Available properties: arch_flags_override, cache_build, conflicts_ok, git_clone_deep, git_fetchtags, gem_compile_needed, gnome, ignore_updater, is_fake, is_musl, is_static, no_compile_needed, no_compress, no_env_options, no_fhs, no_filefix, no_git_submodules, no_links, no_lto, no_mold, no_patchelf, no_shrink, no_source_build, no_strip, no_update_deps, no_upstream_update, no_zstd, patchelf, prerelease, print_source_bashrc, run_tests
    EOT
    assert_output expected_output, nil do
      Command.prop(nil)
    end
  end

  def test_no_env_options_property
    expected_output = <<~EOT
      Use the 'no_env_options' property for packages that do not require
      environment options or to override the default options.
    EOT
    assert_output expected_output, nil do
      Command.prop('no_env_options')
    end
  end

  def test_is_static_property
    expected_output = "Use the 'is_static' property for packages which do not require shared dependencies.\n"
    assert_output expected_output, nil do
      Command.prop('is_static')
    end
  end

  def test_is_fake_property_retrieval
    assert_output "true\n", nil do
      Command.prop('is_fake', 'core')
    end

    assert_output "false\n", nil do
      Command.prop('is_fake', 'ruby')
    end
  end

  def test_git_clone_deep_property_retrieval
    assert_output "true\n", nil do
      Command.prop('git_clone_deep', 'gn')
    end

    assert_output "false\n", nil do
      Command.prop('git_clone_deep', 'bzip3')
    end
  end
end
