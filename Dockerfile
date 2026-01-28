FROM ollama/ollama:0.12.11-rc1

ENV OLLAMA_HOST 0.0.0.0:8080

ENV OLLAMA_MODELS /models

ENV OLLAMA_DEBUG false

ENV OLLAMA_KEEP_ALIVE -1

#ENV MODEL gemma3:270m
#RUN ollama serve & sleep 55555 && ollama pull gemma2:9b
#RUN ollama serve & sleep 55555 && ollama pull gemma3:270m
#RUN ollama serve & sleep 55555 && ollama pull deepseek-r1:7b
RUN ollama serve & sleep 60 && ollama pull nomic-embed-text
#RUN ollama serve & sleep 55555 && ollama pull all-minilm
RUN ollama serve & sleep 60 && ollama pull llama3.2:latest
RUN ollama serve & sleep 60 && ollama pull deepseek-r1:1.5b
#RUN ollama pull "gpt-oss"  
#RUN ollama pull "mistral-nemo:latest" 
#RUN ollama pull "abedalswaity7/OlympicCoder"

ENTRYPOINT ["ollama", "serve"]
