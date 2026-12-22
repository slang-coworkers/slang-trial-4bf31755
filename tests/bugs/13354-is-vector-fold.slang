// `__isVector<T>()` answers for `T` itself: true for a vector type such as
// `float3`, false for a scalar or a matrix. The `IsVector` fold used to test
// the element type after unwrapping the operand type, so every plain vector
// folded to `false`. (shader-slang/slang#13354)

//TEST:COMPARE_COMPUTE(filecheck-buffer=CHECK):-cpu -output-using-type

//TEST_INPUT: set outputBuffer = out ubuffer(data=[0 0 0 0], stride=4)
RWStructuredBuffer<int> outputBuffer;

[numthreads(1, 1, 1)]
void computeMain()
{
    outputBuffer[0] = __isVector<float3>() ? 1 : 0;
    outputBuffer[1] = __isVector<float>() ? 1 : 0;
    outputBuffer[2] = __isVector<float3x3>() ? 1 : 0;
    outputBuffer[3] = __isVector<vector<float2, 3>>() ? 1 : 0;

    // CHECK: 1
    // CHECK: 0
    // CHECK: 0
    // CHECK: 1
}
