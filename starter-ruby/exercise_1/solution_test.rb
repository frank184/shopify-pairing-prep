ENV["MT_NO_PLUGINS"] = "1"
require "minitest/autorun"
require_relative "solution"

class SolutionTest < Minitest::Test
  def test_summarize_with_valid_and_invalid_events
    orders = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":100},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":300},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":90},
      {"event_id":"e4","service":"orders","status":"ok","duration_ms":-1}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 2, 
          total: 400, 
          failed: 1, 
          average: 200.0
        }, 
        "catalog" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }
      }, 
      invalid_indices: [3]
    }
    
    assert_equal expected_summary, summarize(orders)
  end

  def test_summarize_with_all_valid_events
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":100},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":300},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 2, 
          total: 400, 
          failed: 1, 
          average: 200.0
        }, 
        "catalog" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }
      }, 
      invalid_indices: []
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_all_invalid_events
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":-100},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":-300},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":-90}
    ]
    
    expected_summary = {
      services: {},
      invalid_indices: [0, 1, 2]
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_empty_events
    events = []
    
    expected_summary = {
      services: {},
      invalid_indices: []
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_zero_duration_events
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":0},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":0},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":0}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 2, 
          total: 0, 
          failed: 1, 
          average: 0.0
        }, 
        "catalog" => {
          count: 1, 
          total: 0, 
          failed: 0, 
          average: 0.0
        }
      }, 
      invalid_indices: []
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_nil_duration_events
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":nil},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":nil},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":nil},
      {"event_id":"e4","service":"orders","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 1,
          total: 90,
          failed: 0,
          average: 90.0
        }
      },
      invalid_indices: [0, 1, 2]
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_string_duration_events
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":"100"},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":"300"},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":"90"},
      {"event_id":"e4","service":"orders","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }
      },
      invalid_indices: [0, 1, 2]
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_floating_duration_events
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":100.5},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":300.2},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":90.8},
      {"event_id":"e4","service":"orders","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: { 
        "orders" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }
      }, 
      invalid_indices: [0, 1, 2]
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_invalid_status_events
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":100},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":300},
      {"event_id":"e3","service":"catalog","status":"invalid_status","duration_ms":90},
      {"event_id":"e4","service":"orders","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 3, 
          total: 490, 
          failed: 1, 
          average: 163.33333333333334
        }
      }, 
      invalid_indices: [2]
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_invalid_event_id_events
    events = [
      {"event_id":nil,"service":"orders","status":"ok","duration_ms":100},
      {"event_id":" ","service":"orders","status":"failed","duration_ms":300},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":90},
      {"event_id":"e4","service":"orders","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }, 
        "catalog" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }
      }, 
      invalid_indices: [0, 1]
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_invalid_service_events
    events = [
      {"event_id":"e1","service":nil,"status":"ok","duration_ms":100},
      {"event_id":"e2","service":" ","status":"failed","duration_ms":300},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":90},
      {"event_id":"e4","service":"orders","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }, 
        "catalog" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }
      }, 
      invalid_indices: [0, 1]
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_duplicate_event_ids
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":100},
      {"event_id":"e1","service":"orders","status":"failed","duration_ms":300},
      {"event_id":"e2","service":"catalog","status":"ok","duration_ms":90},
      {"event_id":"e3","service":"orders","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 2, 
          total: 190, 
          failed: 0, 
          average: 95.0
        }, 
        "catalog" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }
      }, 
      invalid_indices: []
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_duplicate_event_ids_and_invalid_events
    events = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":100},
      {"event_id":"e1","service":"orders","status":"failed","duration_ms":300},
      {"event_id":"e2","service":"orders","status":"ok","duration_ms":-90},
      {"event_id":"e2","service":"orders","status":"ok","duration_ms":90}
    ]
    
    expected_summary = {
      services: {
        "orders" => {
          count: 2, 
          total: 190, 
          failed: 0, 
          average: 95.0
        }
      },
      invalid_indices: [2]
    }
    
    assert_equal expected_summary, summarize(events)
  end

  def test_summarize_with_duplicate_event_ids_between_calls
    events1 = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":100},
      {"event_id":"e2","service":"orders","status":"failed","duration_ms":300}
    ]
    
    events2 = [
      {"event_id":"e1","service":"orders","status":"ok","duration_ms":100},
      {"event_id":"e3","service":"catalog","status":"ok","duration_ms":90}
    ]
    
    expected_summary1 = {
      services: {
        "orders" => {
          count: 2, 
          total: 400, 
          failed: 1, 
          average: 200.0
        }
      }, 
      invalid_indices: []
    }
    
    expected_summary2 = {
      services: {
        "orders" => {
          count: 1,
          total: 100,
          failed: 0,
          average: 100.0
        },
        "catalog" => {
          count: 1, 
          total: 90, 
          failed: 0, 
          average: 90.0
        }
      }, 
      invalid_indices: []
    }
    
    assert_equal expected_summary1, summarize(events1)
    assert_equal expected_summary2, summarize(events2)
  end
end