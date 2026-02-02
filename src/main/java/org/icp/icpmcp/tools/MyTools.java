package org.icp.icpmcp.tools;

import org.springaicommunity.mcp.annotation.McpTool;
import org.springframework.stereotype.Component;

@Component
public class MyTools {

    @McpTool(name = "getHello", description = "Get a hello world message")
    public String getHello() {
        return "Hello World";
    }
}
