function ArrayUtilsSuite() : VerrificSuiteGroup("Array utilities tests") constructor {
    array_foreach([
        IsNonemptyArrayTests,
        ArrayArgmaxTests,
        ArrayArgminTests,
        ArrayEmptyTests,
        ArrayFindItemTests,
        ArrayCloneTests,
        ArrayPushExtTests,
        ArrayInsertExtTests,
        ArrayDeleteItemTests,
        ArrayClearTests,
        ArrayMaxByTests,
        ArrayMaxTests,
        ArrayMinByTests,
        ArrayMinTests,
        ArrayMeanTests,
        ArrayMedianTests,
        ArraySumTests,
        ArrayGetRandomTests,
        ArrayPopRandomTests,
    ], function(test) {
        add_methods_from(test);
    });
}
