// Copyright 2025 Lanka Data Foundation
// SPDX-License-Identifier: Apache-2.0

import ballerina/grpc;
import ballerina/protobuf;
import ballerina/protobuf.types.'any;

public const string TYPES_V1_DESC = "0A0E74797065735F76312E70726F746F1204636F72651A19676F6F676C652F70726F746F6275662F616E792E70726F746F22320A044B696E6412140A056D616A6F7218012001280952056D616A6F7212140A056D696E6F7218022001280952056D696E6F7222740A0E54696D65426173656456616C7565121C0A09737461727454696D651801200128095209737461727454696D6512180A07656E6454696D651802200128095207656E6454696D65122A0A0576616C756518032001280B32142E676F6F676C652E70726F746F6275662E416E79520576616C756522B2010A0C52656C6174696F6E73686970120E0A0269641801200128095202696412280A0F72656C61746564456E746974794964180220012809520F72656C61746564456E74697479496412120A046E616D6518032001280952046E616D65121C0A09737461727454696D651804200128095209737461727454696D6512180A07656E6454696D651805200128095207656E6454696D65121C0A09646972656374696F6E1806200128095209646972656374696F6E22DB040A06456E74697479120E0A02696418012001280952026964121E0A046B696E6418022001280B320A2E636F72652E4B696E6452046B696E6412180A0763726561746564180320012809520763726561746564121E0A0A7465726D696E61746564180420012809520A7465726D696E6174656412280A046E616D6518052001280B32142E636F72652E54696D65426173656456616C756552046E616D6512360A086D6574616461746118062003280B321A2E636F72652E456E746974792E4D65746164617461456E74727952086D65746164617461123C0A0A6174747269627574657318072003280B321C2E636F72652E456E746974792E41747472696275746573456E747279520A6174747269627574657312450A0D72656C6174696F6E736869707318082003280B321F2E636F72652E456E746974792E52656C6174696F6E7368697073456E747279520D72656C6174696F6E73686970731A510A0D4D65746164617461456E74727912100A036B657918012001280952036B6579122A0A0576616C756518022001280B32142E676F6F676C652E70726F746F6275662E416E79520576616C75653A0238011A570A0F41747472696275746573456E74727912100A036B657918012001280952036B6579122E0A0576616C756518022001280B32182E636F72652E54696D65426173656456616C75654C697374520576616C75653A0238011A540A1252656C6174696F6E7368697073456E74727912100A036B657918012001280952036B657912280A0576616C756518022001280B32122E636F72652E52656C6174696F6E73686970520576616C75653A02380122420A1254696D65426173656456616C75654C697374122C0A0676616C75657318012003280B32142E636F72652E54696D65426173656456616C7565520676616C756573226D0A1152656164456E746974795265717565737412240A06656E7469747918012001280B320C2E636F72652E456E746974795206656E7469747912160A066F757470757418022003280952066F7574707574121A0A08616374697665417418032001280952086163746976654174221A0A08456E746974794964120E0A02696418012001280952026964224B0A13557064617465456E7469747952657175657374120E0A0269641801200128095202696412240A06656E7469747918022001280B320C2E636F72652E456E746974795206656E7469747922070A05456D70747922360A0A456E746974794C69737412280A08656E74697469657318012003280B320C2E636F72652E456E746974795208656E74697469657322420A124772617068536368656D614B696E6444656612140A056D616A6F7218012001280952056D616A6F7212160A066D696E6F727318022003280952066D696E6F727322510A134772617068536368656D61456E64706F696E74121E0A0466726F6D18012001280B320A2E636F72652E4B696E64520466726F6D121A0A02746F18022001280B320A2E636F72652E4B696E645202746F22690A1A4772617068536368656D6152656C6174696F6E7368697044656612120A046E616D6518012001280952046E616D6512370A09656E64706F696E747318022003280B32192E636F72652E4772617068536368656D61456E64706F696E745209656E64706F696E7473229C020A0B4772617068536368656D6112180A0776657273696F6E180120012805520776657273696F6E12200A0B6465736372697074696F6E180220012809520B6465736372697074696F6E12340A086B696E644465667318042003280B32182E636F72652E4772617068536368656D614B696E6444656652086B696E6444656673124C0A1072656C6174696F6E736869704465667318052003280B32202E636F72652E4772617068536368656D6152656C6174696F6E73686970446566521072656C6174696F6E7368697044656673122F0A066368616E676518062001280E32172E636F72652E4772617068536368656D614368616E676552066368616E6765121C0A09637265617465644174180720012809520963726561746564417422C1010A195265706C6163654772617068536368656D615265717565737412200A0B6465736372697074696F6E180120012809520B6465736372697074696F6E12340A086B696E644465667318022003280B32182E636F72652E4772617068536368656D614B696E6444656652086B696E6444656673124C0A1072656C6174696F6E736869704465667318032003280B32202E636F72652E4772617068536368656D6152656C6174696F6E73686970446566521072656C6174696F6E7368697044656673229A010A144772617068536368656D614164646974696F6E7312340A086B696E644465667318012003280B32182E636F72652E4772617068536368656D614B696E6444656652086B696E6444656673124C0A1072656C6174696F6E736869704465667318022003280B32202E636F72652E4772617068536368656D6152656C6174696F6E73686970446566521072656C6174696F6E736869704465667322BF010A134772617068536368656D6152656D6F76616C7312340A086B696E644465667318012003280B32182E636F72652E4772617068536368656D614B696E6444656652086B696E6444656673124C0A1072656C6174696F6E736869704465667318022003280B32202E636F72652E4772617068536368656D6152656C6174696F6E73686970446566521072656C6174696F6E736869704465667312240A0D72656C6174696F6E7368697073180320032809520D72656C6174696F6E736869707322180A16526561644772617068536368656D615265717565737422B1010A1750617463684772617068536368656D615265717565737412250A0B6465736372697074696F6E1801200128094800520B6465736372697074696F6E880101122C0A0361646418022001280B321A2E636F72652E4772617068536368656D614164646974696F6E73520361646412310A0672656D6F766518032001280B32192E636F72652E4772617068536368656D6152656D6F76616C73520672656D6F7665420E0A0C5F6465736372697074696F6E2A780A114772617068536368656D614368616E676512230A1F47524150485F534348454D415F4348414E47455F554E5350454349464945441000121F0A1B47524150485F534348454D415F4348414E47455F5245504C4143451001121D0A1947524150485F534348454D415F4348414E47455F5041544348100232E3030A0B434F524553657276696365122A0A0C437265617465456E74697479120C2E636F72652E456E746974791A0C2E636F72652E456E7469747912330A0A52656164456E7469747912172E636F72652E52656164456E74697479526571756573741A0C2E636F72652E456E7469747912390A0C52656164456E74697469657312172E636F72652E52656164456E74697479526571756573741A102E636F72652E456E746974794C69737412370A0C557064617465456E7469747912192E636F72652E557064617465456E74697479526571756573741A0C2E636F72652E456E74697479122B0A0C44656C657465456E74697479120E2E636F72652E456E7469747949641A0B2E636F72652E456D70747912480A125265706C6163654772617068536368656D61121F2E636F72652E5265706C6163654772617068536368656D61526571756573741A112E636F72652E4772617068536368656D6112440A1050617463684772617068536368656D61121D2E636F72652E50617463684772617068536368656D61526571756573741A112E636F72652E4772617068536368656D6112420A0F526561644772617068536368656D61121C2E636F72652E526561644772617068536368656D61526571756573741A112E636F72652E4772617068536368656D61421C5A1A6C6B2F64617461666F756E646174696F6E2F636F72652D617069620670726F746F33";

public isolated client class COREServiceClient {
    *grpc:AbstractClientEndpoint;

    private final grpc:Client grpcClient;

    public isolated function init(string url, *grpc:ClientConfiguration config) returns grpc:Error? {
        self.grpcClient = check new (url, config);
        check self.grpcClient.initStub(self, TYPES_V1_DESC);
    }

    isolated remote function CreateEntity(Entity|ContextEntity req) returns Entity|grpc:Error {
        map<string|string[]> headers = {};
        Entity message;
        if req is ContextEntity {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/CreateEntity", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <Entity>result;
    }

    isolated remote function CreateEntityContext(Entity|ContextEntity req) returns ContextEntity|grpc:Error {
        map<string|string[]> headers = {};
        Entity message;
        if req is ContextEntity {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/CreateEntity", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <Entity>result, headers: respHeaders};
    }

    isolated remote function ReadEntity(ReadEntityRequest|ContextReadEntityRequest req) returns Entity|grpc:Error {
        map<string|string[]> headers = {};
        ReadEntityRequest message;
        if req is ContextReadEntityRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/ReadEntity", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <Entity>result;
    }

    isolated remote function ReadEntityContext(ReadEntityRequest|ContextReadEntityRequest req) returns ContextEntity|grpc:Error {
        map<string|string[]> headers = {};
        ReadEntityRequest message;
        if req is ContextReadEntityRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/ReadEntity", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <Entity>result, headers: respHeaders};
    }

    isolated remote function ReadEntities(ReadEntityRequest|ContextReadEntityRequest req) returns EntityList|grpc:Error {
        map<string|string[]> headers = {};
        ReadEntityRequest message;
        if req is ContextReadEntityRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/ReadEntities", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <EntityList>result;
    }

    isolated remote function ReadEntitiesContext(ReadEntityRequest|ContextReadEntityRequest req) returns ContextEntityList|grpc:Error {
        map<string|string[]> headers = {};
        ReadEntityRequest message;
        if req is ContextReadEntityRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/ReadEntities", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <EntityList>result, headers: respHeaders};
    }

    isolated remote function UpdateEntity(UpdateEntityRequest|ContextUpdateEntityRequest req) returns Entity|grpc:Error {
        map<string|string[]> headers = {};
        UpdateEntityRequest message;
        if req is ContextUpdateEntityRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/UpdateEntity", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <Entity>result;
    }

    isolated remote function UpdateEntityContext(UpdateEntityRequest|ContextUpdateEntityRequest req) returns ContextEntity|grpc:Error {
        map<string|string[]> headers = {};
        UpdateEntityRequest message;
        if req is ContextUpdateEntityRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/UpdateEntity", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <Entity>result, headers: respHeaders};
    }

    isolated remote function DeleteEntity(EntityId|ContextEntityId req) returns Empty|grpc:Error {
        map<string|string[]> headers = {};
        EntityId message;
        if req is ContextEntityId {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/DeleteEntity", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <Empty>result;
    }

    isolated remote function DeleteEntityContext(EntityId|ContextEntityId req) returns ContextEmpty|grpc:Error {
        map<string|string[]> headers = {};
        EntityId message;
        if req is ContextEntityId {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/DeleteEntity", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <Empty>result, headers: respHeaders};
    }

    isolated remote function ReplaceGraphSchema(ReplaceGraphSchemaRequest|ContextReplaceGraphSchemaRequest req) returns GraphSchema|grpc:Error {
        map<string|string[]> headers = {};
        ReplaceGraphSchemaRequest message;
        if req is ContextReplaceGraphSchemaRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/ReplaceGraphSchema", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <GraphSchema>result;
    }

    isolated remote function ReplaceGraphSchemaContext(ReplaceGraphSchemaRequest|ContextReplaceGraphSchemaRequest req) returns ContextGraphSchema|grpc:Error {
        map<string|string[]> headers = {};
        ReplaceGraphSchemaRequest message;
        if req is ContextReplaceGraphSchemaRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/ReplaceGraphSchema", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <GraphSchema>result, headers: respHeaders};
    }

    isolated remote function PatchGraphSchema(PatchGraphSchemaRequest|ContextPatchGraphSchemaRequest req) returns GraphSchema|grpc:Error {
        map<string|string[]> headers = {};
        PatchGraphSchemaRequest message;
        if req is ContextPatchGraphSchemaRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/PatchGraphSchema", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <GraphSchema>result;
    }

    isolated remote function PatchGraphSchemaContext(PatchGraphSchemaRequest|ContextPatchGraphSchemaRequest req) returns ContextGraphSchema|grpc:Error {
        map<string|string[]> headers = {};
        PatchGraphSchemaRequest message;
        if req is ContextPatchGraphSchemaRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/PatchGraphSchema", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <GraphSchema>result, headers: respHeaders};
    }

    isolated remote function ReadGraphSchema(ReadGraphSchemaRequest|ContextReadGraphSchemaRequest req) returns GraphSchema|grpc:Error {
        map<string|string[]> headers = {};
        ReadGraphSchemaRequest message;
        if req is ContextReadGraphSchemaRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/ReadGraphSchema", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <GraphSchema>result;
    }

    isolated remote function ReadGraphSchemaContext(ReadGraphSchemaRequest|ContextReadGraphSchemaRequest req) returns ContextGraphSchema|grpc:Error {
        map<string|string[]> headers = {};
        ReadGraphSchemaRequest message;
        if req is ContextReadGraphSchemaRequest {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("core.COREService/ReadGraphSchema", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <GraphSchema>result, headers: respHeaders};
    }
}

public type ContextEntityId record {|
    EntityId content;
    map<string|string[]> headers;
|};

public type ContextEntity record {|
    Entity content;
    map<string|string[]> headers;
|};

public type ContextEmpty record {|
    Empty content;
    map<string|string[]> headers;
|};

public type ContextReadGraphSchemaRequest record {|
    ReadGraphSchemaRequest content;
    map<string|string[]> headers;
|};

public type ContextUpdateEntityRequest record {|
    UpdateEntityRequest content;
    map<string|string[]> headers;
|};

public type ContextPatchGraphSchemaRequest record {|
    PatchGraphSchemaRequest content;
    map<string|string[]> headers;
|};

public type ContextEntityList record {|
    EntityList content;
    map<string|string[]> headers;
|};

public type ContextReplaceGraphSchemaRequest record {|
    ReplaceGraphSchemaRequest content;
    map<string|string[]> headers;
|};

public type ContextGraphSchema record {|
    GraphSchema content;
    map<string|string[]> headers;
|};

public type ContextReadEntityRequest record {|
    ReadEntityRequest content;
    map<string|string[]> headers;
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type Entity record {|
    string id = "";
    Kind kind = {};
    string created = "";
    string terminated = "";
    TimeBasedValue name = {};
    record {|string key; 'any:Any value;|}[] metadata = [];
    record {|string key; TimeBasedValueList value;|}[] attributes = [];
    record {|string key; Relationship value;|}[] relationships = [];
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type GraphSchemaRelationshipDef record {|
    string name = "";
    GraphSchemaEndpoint[] endpoints = [];
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type TimeBasedValue record {|
    string startTime = "";
    string endTime = "";
    'any:Any value = {};
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type ReadGraphSchemaRequest record {|
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type TimeBasedValueList record {|
    TimeBasedValue[] values = [];
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type PatchGraphSchemaRequest record {|
    GraphSchemaAdditions add = {};
    GraphSchemaRemovals remove = {};
    string description?;
|};

isolated function isValidPatchgraphschemarequest(PatchGraphSchemaRequest r) returns boolean {
    int _descriptionCount = 0;
    if r?.description !is () {
        _descriptionCount += 1;
    }
    if _descriptionCount > 1 {
        return false;
    }
    return true;
}

isolated function setPatchGraphSchemaRequest_Description(PatchGraphSchemaRequest r, string description) {
    r.description = description;
}

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type GraphSchemaAdditions record {|
    GraphSchemaKindDef[] kindDefs = [];
    GraphSchemaRelationshipDef[] relationshipDefs = [];
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type EntityList record {|
    Entity[] entities = [];
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type ReplaceGraphSchemaRequest record {|
    string description = "";
    GraphSchemaKindDef[] kindDefs = [];
    GraphSchemaRelationshipDef[] relationshipDefs = [];
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type GraphSchemaRemovals record {|
    GraphSchemaKindDef[] kindDefs = [];
    GraphSchemaRelationshipDef[] relationshipDefs = [];
    string[] relationships = [];
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type GraphSchema record {|
    int 'version = 0;
    string description = "";
    GraphSchemaKindDef[] kindDefs = [];
    GraphSchemaRelationshipDef[] relationshipDefs = [];
    GraphSchemaChange change = GRAPH_SCHEMA_CHANGE_UNSPECIFIED;
    string createdAt = "";
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type ReadEntityRequest record {|
    Entity entity = {};
    string[] output = [];
    string activeAt = "";
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type EntityId record {|
    string id = "";
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type Empty record {|
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type UpdateEntityRequest record {|
    string id = "";
    Entity entity = {};
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type GraphSchemaEndpoint record {|
    Kind 'from = {};
    Kind to = {};
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type Kind record {|
    string major = "";
    string minor = "";
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type Relationship record {|
    string id = "";
    string relatedEntityId = "";
    string name = "";
    string startTime = "";
    string endTime = "";
    string direction = "";
|};

@protobuf:Descriptor {value: TYPES_V1_DESC}
public type GraphSchemaKindDef record {|
    string major = "";
    string[] minors = [];
|};

public enum GraphSchemaChange {
    GRAPH_SCHEMA_CHANGE_UNSPECIFIED, GRAPH_SCHEMA_CHANGE_REPLACE, GRAPH_SCHEMA_CHANGE_PATCH
}
