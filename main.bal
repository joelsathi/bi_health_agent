import ballerina/ai;
import ballerina/http;

listener ai:Listener HealthcareAgentListener = new (listenOn = check http:getDefaultListener());

service /HealthcareAgent on HealthcareAgentListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check _HealthcareAgentAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}
