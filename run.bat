@echo off
echo ==========================================
echo Criando as pastas do projeto...
echo ==========================================
if not exist "ollama" mkdir ollama
if not exist "searxng" mkdir searxng
if not exist "open-webui" mkdir open-webui

echo.
echo ==========================================
echo Configurando o ComfyUI...
echo ==========================================
if not exist "comfyui" (
    echo Clonando o repositorio do ComfyUI...
    git clone https://github.com/comfyanonymous/ComfyUI.git comfyui
) else (
    if not exist "comfyui\main.py" (
        echo Diretório comfyui existe mas parece vazio. Clonando repositório...
        git clone https://github.com/comfyanonymous/ComfyUI.git temp_comfyui
        xcopy /s /e /y temp_comfyui\* comfyui\
        rmdir /s /q temp_comfyui
    ) else (
        echo ComfyUI ja esta configurado.
    )
)

echo.
echo ==========================================
echo Verificando recursos (Modelos)...
echo ==========================================
if not exist "comfyui\models\checkpoints" mkdir "comfyui\models\checkpoints"
if not exist "comfyui\models\checkpoints\v1-5-pruned-emaonly.safetensors" (
    echo Baixando o modelo Stable Diffusion v1.5 (Isso pode demorar um pouco)...
    curl -L -o "comfyui\models\checkpoints\v1-5-pruned-emaonly.safetensors" "https://huggingface.co/runwayml/stable-diffusion-v1-5/resolve/main/v1-5-pruned-emaonly.safetensors"
) else (
    echo Modelo Stable Diffusion ja baixado.
)

echo.
echo ==========================================
echo Iniciando os containers Docker...
echo ==========================================
docker-compose up -d --build
pause