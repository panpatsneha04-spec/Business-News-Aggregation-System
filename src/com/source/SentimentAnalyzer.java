package com.source;

import edu.stanford.nlp.pipeline.*;
import edu.stanford.nlp.ling.*;
import edu.stanford.nlp.sentiment.*;
import edu.stanford.nlp.util.*;
import java.util.*;

public class SentimentAnalyzer {
    private static StanfordCoreNLP pipeline;

    public static synchronized void init() {
        if (pipeline == null) {
            try {
                Properties props = new Properties();
                // CRITICAL ORDER: tokenize -> ssplit (Sentence Split) -> pos -> lemma -> ner -> parse -> sentiment
                // If 'ssplit' or 'parse' is missing, Sentiment WILL FAIL.
                props.setProperty("annotators", "tokenize, ssplit, pos, lemma, ner, parse, sentiment");
                
                // Point specifically to the grammar model inside your models.jar
                props.setProperty("parse.model", "edu/stanford/nlp/models/lexparser/englishPCFG.ser.gz");
                
                pipeline = new StanfordCoreNLP(props);
                System.out.println("--- AI MODELS LOADED SUCCESSFULLY ---");
            } catch (Exception e) {
                pipeline = null; 
                System.err.println("CRITICAL: AI Failed to load. Check if models.jar is in WEB-INF/lib");
                e.printStackTrace();
            }
        }
    }

    public static int calculateSentiment(String text) {
        // SAFETY SHIELD: If AI failed to load, return Neutral (2)
        if (pipeline == null || text == null || text.trim().isEmpty()) {
            return 2; 
        }
        
        try {
            Annotation annotation = new Annotation(text);
            pipeline.annotate(annotation);
            List<CoreMap> sentences = annotation.get(CoreAnnotations.SentencesAnnotation.class);
            
            if (sentences != null && !sentences.isEmpty()) {
                // Get the sentiment of the most descriptive sentence
                String sentiment = sentences.get(0).get(SentimentCoreAnnotations.SentimentClass.class);
                
                if (sentiment.contains("Positive")) return 3; // Bullish
                if (sentiment.contains("Negative")) return 1; // Bearish
            }
        } catch (Exception e) {
            System.err.println("Sentiment Error: " + e.getMessage());
        }
        return 2; 
    }

    public static String extractKeywords(String text) {
        // SAFETY SHIELD: Prevent NullPointerException
        if (pipeline == null || text == null || text.trim().isEmpty()) {
            return "General News"; 
        }
        
        Set<String> keywords = new HashSet<String>();
        try {
            Annotation doc = new Annotation(text);
            pipeline.annotate(doc);
            for (CoreMap sentence : doc.get(CoreAnnotations.SentencesAnnotation.class)) {
                for (CoreLabel token : sentence.get(CoreAnnotations.TokensAnnotation.class)) {
                    String ne = token.get(CoreAnnotations.NamedEntityTagAnnotation.class);
                    // Extract Companies, Locations, and People
                    if ("ORGANIZATION".equals(ne) || "LOCATION".equals(ne) || "PERSON".equals(ne)) {
                        keywords.add(token.word());
                    }
                }
            }
        } catch (Exception e) { 
            System.err.println("NER Keyword Error: " + e.getMessage());
        }

        // FALLBACK: Use category if AI found nothing
        return keywords.isEmpty() ? "" : String.join(", ", keywords);
    }
}