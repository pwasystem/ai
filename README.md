# Projeto AI - Ambiente Local com Docker

Este projeto configura um ambiente completo de Inteligência Artificial rodando localmente na sua máquina utilizando Docker e Docker Compose. O ambiente inclui serviços populares de geração de texto, imagem e pesquisa na web, todos interconectados através do Open WebUI.

## Serviços Incluídos

*   **[Ollama](https://ollama.com/):** Motor local para execução de LLMs (Large Language Models) como Llama 3, Mistral, etc.
*   **[SearXNG](https://github.com/searxng/searxng):** Motor de metabusca focado em privacidade, que serve como ferramenta de pesquisa na internet (Web Search/RAG) para os modelos de linguagem.
*   **[ComfyUI](https://github.com/comfyanonymous/ComfyUI):** Interface baseada em nós para Stable Diffusion avançada, utilizada para geração e manipulação de imagens.
*   **[Open WebUI](https://github.com/open-webui/open-webui):** Interface frontend moderna (similar ao ChatGPT) que integra todos os serviços acima, fornecendo um portal único para conversação com IA, pesquisa na web e geração de imagens.

## Pré-requisitos

1.  **Docker Desktop** (ou Docker Engine) instalado e rodando.
2.  **Docker Compose**.
3.  **Git** (para baixar os recursos do ComfyUI).
4.  Máquina com suporte a **NVIDIA GPU** (devido ao uso do runtime `nvidia` nos containers Ollama e ComfyUI).

## Instalação e Execução Automática

Para facilitar a preparação de todo o ambiente, o projeto conta com um script automatizado `run.bat`.

### Como rodar:

1. Dê um duplo clique no arquivo `run.bat` ou execute-o via terminal:
   ```cmd
   .\run.bat
   ```

### O que o script faz:
*   Cria automaticamente as pastas necessárias para mapeamento dos volumes dos containers (`ollama`, `searxng`, `open-webui`).
*   Configura e instala automaticamente o **ComfyUI** clonando o repositório oficial em uma pasta local (`comfyui`).
*   Baixa o modelo base **Stable Diffusion v1.5** (`v1-5-pruned-emaonly.safetensors`) e o prepara na pasta do ComfyUI.
*   Inicia a criação de todas as imagens e containers através do comando `docker-compose up -d --build`.

## Acesso e Uso

Após a execução bem-sucedida do script e a inicialização de todos os containers, você poderá acessar a interface unificada abrindo no seu navegador:

*   **Open WebUI:** [http://localhost](http://localhost) (ou a porta exposta no seu docker-compose.yaml)

Lembre-se de baixar um modelo no Ollama (como `llama3`) pela própria interface do Open WebUI ou acessando o terminal do container do Ollama.

## Arquitetura e Comunicação

O `docker-compose.yaml` configura uma rede interna exclusiva chamada `ai-network`. O Open WebUI é configurado via variáveis de ambiente para se comunicar com:
*   **SearXNG:** Em `http://searxng:8080/search?q=<query>`
*   **Ollama:** Em `http://ollama:11434`
*   **ComfyUI:** Em `http://comfyui:8188` com suporte habilitado de geração de imagens.
