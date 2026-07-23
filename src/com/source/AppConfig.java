/*package com.source;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppConfig implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("--- SYSTEM STARTING: LOADING AI MODELS ---");
        // Pre-load the AI models at startup so the Servlet doesn't lag later
        SentimentAnalyzer.init(); 
        System.out.println("--- AI MODELS LOADED SUCCESSFULLY ---");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Cleanup resources if needed
    }
}*/