import { testBasic } from "./basic.uts";
import { testRestParameters } from "./restParameters.uts";
import { testDiscriminatedUnion } from "./discriminatedUnion.uts";
import { testParameterUnion } from "./parameterUnion.uts";
import { testIn } from "./in.uts";
import { testTypeof } from "./typeof.uts";
import { testEqualityNarrowing } from "./equalityNarrowing.uts";
import { testInstanceofNarrowing } from "./instanceofNarrowing.uts";
import { testAssignments } from "./assignments.uts";
import { testControlFlowAnalysis } from "./controlFlowAnalysis.uts";

export function testSyntaxUnion() {
    testBasic();
    const result = {
        testDiscriminatedUnion: testDiscriminatedUnion(),
        testParameterUnion: testParameterUnion(),
        testIn: testIn(),
        testTypeof: testTypeof(),
        testInstanceofNarrowing: testInstanceofNarrowing(),
        testAssignments: testAssignments(),
        testControlFlowAnalysis: testControlFlowAnalysis(),
    };





    return result;
}
