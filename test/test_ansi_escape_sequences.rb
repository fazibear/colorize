# frozen_string_literal: true

require 'minitest/autorun'
require "#{File.dirname(__FILE__)}/../lib/colorize"
require "#{File.dirname(__FILE__)}/../lib/colorized_string"

class TestAnsiEscapeSequences < Minitest::Test
  ANSI_ERASE_LINE = "test\r\033[Kx"
  COLORIZED = "\033[0;31;49m#{ANSI_ERASE_LINE}\033[0m"

  def test_colorize_preserves_ansi_escape_sequence
    assert_equal COLORIZED, ANSI_ERASE_LINE.red
    assert_equal COLORIZED, ColorizedString[ANSI_ERASE_LINE].red
    assert_equal ANSI_ERASE_LINE, ANSI_ERASE_LINE.red.uncolorize
  end

  def test_readline_colorize_preserves_ansi_escape_sequence
    String.enable_readline_support = true
    ColorizedString.enable_readline_support = true

    colorized = "\001\033[0;31;49m\002#{ANSI_ERASE_LINE}\001\033[0m\002"

    assert_equal colorized, ANSI_ERASE_LINE.red
    assert_equal colorized, ColorizedString[ANSI_ERASE_LINE].red
  ensure
    String.enable_readline_support = false
    ColorizedString.enable_readline_support = false
  end
end
