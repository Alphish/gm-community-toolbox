function ArrayArgmaxTests(_run, _method) : VerrificMethodTest(_run, _method) constructor {
    static test_subject = "array_argmax";
    
    // testing for especially large arrays,
    // because original script_execute_ext(...) implementation crashed on stack overflow with ~60k items,
    static array_with_100k_items = array_create_ext(100_000, function(i) { return string_format(i, 1, 0); });
    
    static should_handle_empty_array = function() {
        given_array([]);
        when_array_argmax_runs();
        then_result().should_be(-1);
    }
    
    static should_handle_one_entry_array = function() {
        given_array(["7"]);
        when_array_argmax_runs();
        then_result().should_be(0); //"7"
    }
    
    static should_handle_multi_entry_array = function() {
        given_array(["7", "-5", "10", "0"]);
        when_array_argmax_runs();
        then_result().should_be(2); //"10"
    }
    
    static should_handle_large_array = function() {
        given_array(array_with_100k_items);
        when_array_argmax_runs();
        then_result().should_be(99999); //"99999"
    }
    
    static should_handle_offset_only = function() {
        given_array(["4", "6", "5", "1", "3", "2"]);
        given_offset(3); // should take ["1", "3", "2"]
        when_array_argmax_runs();
        then_result().should_be(4); //"3"
    }
    
    static should_handle_positive_offset_and_length = function() {
        given_array(["1", "6", "2", "7", "3", "8", "4", "9", "5", "0"]);
        given_offset_and_length(3, 4); // should take ["7", "3", "8", "4"]
        when_array_argmax_runs();
        then_result().should_be(5); //"8"
    }
    
    static should_handle_negative_offset = function() {
        given_array(["1", "6", "2", "7", "3", "8", "4", "9", "5", "0"]);
        given_offset_and_length(-5, 3); // should take ["8", "4", "9"]
        when_array_argmax_runs();
        then_result().should_be(7); //"9"
    }
    
    static should_handle_negative_length = function() {
        given_array(["1", "6", "2", "7", "3", "8", "4", "9", "5", "0"]);
        given_offset_and_length(5, -3); // should take ["8", "3", "7"]
        when_array_argmax_runs();
        then_result().should_be(5); //"8"
    }
    
    static should_handle_large_subsection = function() {
        given_array(array_with_100k_items);
        given_offset_and_length(20_000, 70_000); // should take [20000, 20001, ..., 89998, 89999]
        when_array_argmax_runs();
        then_result().should_be(89_999); //"89999"
    }
    
    static should_handle_overshooting = function() {
        given_array(["1", "6", "2", "7", "3", "8", "4", "9", "5", "0"]);
        given_offset_and_length(7, 5); // should take [9, 5, 0]
        when_array_argmax_runs();
        then_result().should_be(7); //"9"
    }
    
    static should_handle_large_array_overshooting = function() {
        given_array(array_with_100k_items);
        given_offset_and_length(90_000, 20_000); // should take [90000, 90001, ..., 99998, 99999]
        when_array_argmax_runs();
        then_result().should_be(99_999); //"99999"
    }
    
    // -----
    // Setup
    // -----
    
    array = [];
    offset = undefined;
    length = undefined;
    result = "";
    
    static given_array = function(_array) {
        array = _array;
    }
    
    static given_offset = function(_offset) {
        offset = _offset;
        length = undefined;
    }
    
    static given_offset_and_length = function(_offset, _length) {
        offset = _offset;
        length = _length;
    }
    
    static when_array_argmax_runs = function() {
        if (is_undefined(offset))
            result = array_argmax(array, function(v) { return real(v); });
        else if (is_undefined(length))
            result = array_argmax(array, function(v) { return real(v); }, offset);
        else
            result = array_argmax(array, function(v) { return real(v); }, offset, length);
    }
    
    static then_result = function() {
        return new VerrificNumericAssertion(test_asserter, result);
    }
}
