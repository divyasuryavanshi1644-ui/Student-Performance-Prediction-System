package edu.spps.config;
import jakarta.annotation.PostConstruct;

import org.slf4j.bridge.SLF4JBridgeHandler;

public class LoggingConfig {
	@PostConstruct
	public void init() {
	    SLF4JBridgeHandler.removeHandlersForRootLogger();
	    SLF4JBridgeHandler.install();
	}
}
