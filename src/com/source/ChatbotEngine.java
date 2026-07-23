package com.source;

import opennlp.tools.namefind.NameFinderME;
import opennlp.tools.namefind.TokenNameFinderModel;
import opennlp.tools.tokenize.TokenizerME;
import opennlp.tools.tokenize.TokenizerModel;
import opennlp.tools.util.Span;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

public class ChatbotEngine {

    public static List<String> extractEntities(String userMessage, String modelPath) {
        List<String> entities = new ArrayList<String>();
        try {
            // 1. Load Tokenizer Model
            InputStream tokenStream = new FileInputStream(modelPath + "/en-token.bin");
            TokenizerModel tokenModel = new TokenizerModel(tokenStream);
            TokenizerME tokenizer = new TokenizerME(tokenModel);

            // 2. Tokenize the user's message
            String[] tokens = tokenizer.tokenize(userMessage);

            // 3. Load NER Model (Organization/Company names)
            InputStream nerStream = new FileInputStream(modelPath + "/en-ner-organization.bin");
            TokenNameFinderModel nerModel = new TokenNameFinderModel(nerStream);
            NameFinderME nameFinder = new NameFinderME(nerModel);

            // 4. Find Entities
            Span[] spans = nameFinder.find(tokens);
            for (Span s : spans) {
                StringBuilder entity = new StringBuilder();
                for (int i = s.getStart(); i < s.getEnd(); i++) {
                    entity.append(tokens[i]).append(" ");
                }
                entities.add(entity.toString().trim());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entities;
    }
    public static String getResponse(String userMessage) {

        userMessage = userMessage.toLowerCase();

        if(userMessage.contains("hi") ||
           userMessage.contains("hello") ||
           userMessage.contains("hey")) {

            return "Hi! How can I help you?";
        }

        if(userMessage.contains("how are you")) {
            return "Hi, I'm fine. How can I help you?";
        }

        return "Please ask me something related to business news.";
    }
}