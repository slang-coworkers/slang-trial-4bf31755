//META: generated=true
//META: model=claude-opus-5[1m]
//META: generated_at=2026-08-04T00:00:00+00:00
//META: source_commit=7e725f15572c6589ee6d738a8856fb3348f11617
//META: doc_ref=docs/generated/design/ir-reference/misc.md#type-queries-and-predicates
//META: doc_section_digest=cab621016e64a7e1c7e309a2dec68b9f941414337db801f7d55a994e5fdebe08
//META: purpose=`__isVector<T>()` answers for the queried type itself: true for a vector such as `float2` or a nested `vector<float2, 2>`, false for a scalar or a matrix.
//META: intent=boundary
//META: pipeline_stage=lower
//META: warning=Auto-generated. May drift from source. Do not edit by hand.

// Verifies that `IsVector` answers for the operand type itself, not its
// element. The shader asks the predicate about a scalar, a two-component
// vector, a four-component vector, a matrix and a nested vector and sums the
// affirmative answers; the asserted total of 3 shows the element-type unwrap
// that serves the scalar predicates does not apply to `IsVector`, so the
// plain vectors and the nested vector count while the scalar and the matrix
// do not.

//TEST:COMPARE_COMPUTE(filecheck-buffer=CHECK):-cpu -output-using-type

//TEST_INPUT:ubuffer(data=[0 0 0 0], stride=4):out,name=outputBuffer
RWStructuredBuffer<int> outputBuffer;

[numthreads(1, 1, 1)]
void computeMain()
{
    int yes = 0;
    if (__isVector<float>()) yes += 1;
    if (__isVector<float2>()) yes += 1;
    if (__isVector<float4>()) yes += 1;
    if (__isVector<float2x2>()) yes += 1;
    if (__isVector<vector<float2, 2>>()) yes += 1;
    outputBuffer[0] = yes;
}

// CHECK: 3
