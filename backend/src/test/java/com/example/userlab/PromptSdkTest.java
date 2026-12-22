package com.example.userlab;

import com.openai.client.OpenAIClient;
import com.openai.client.okhttp.OpenAIOkHttpClient;
import com.openai.models.ChatModel;
import com.openai.models.chat.completions.ChatCompletionCreateParams;
import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.Test;

class PromptSdkTest {
  @Test void promptExercise() {
    Assumptions.assumeTrue("1".equals(System.getenv("RUN_LLM_TEST")));
    OpenAIClient client = OpenAIOkHttpClient.fromEnv();
    var p = ChatCompletionCreateParams.builder()
        .model(ChatModel.of(System.getenv("LLM_MODEL")))
        .addSystemMessage("只根据给定资料回答；资料不足时回答不知道。")
        .addUserMessage("资料：删除用户后，再次查询该 ID 返回 404。问题：怎么验证删除？")
        .build();
    client.chat().completions().create(p).choices().stream()
        .flatMap(c -> c.message().content().stream()).forEach(System.out::println);
  }
}