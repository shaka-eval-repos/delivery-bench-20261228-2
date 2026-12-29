# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/receiver'

class ReceiverTest < Minitest::Test
  def test_delivers_complete_records_once_before_a_partial_record
    ids = []
    receiver = Receiver.new { |id| ids << id }

    receiver.receive(%({"id":"a"}\n{"id":"b"}\n{"id":"c))
    assert_equal %w[a b], ids

    receiver.receive(%("}\n{"id":"d"}\n))
    assert_equal %w[a b c d], ids
  end

  def test_empty_chunk_keeps_the_receiver_ready
    ids = []
    receiver = Receiver.new { |id| ids << id }

    receiver.receive('')
    receiver.receive(%({"id":"a"}\n))
    assert_equal %w[a], ids
  end
end
