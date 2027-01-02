# InfraToolBox

Scripts curtos em PowerShell e Python para conferir máquinas e conexões de rede.

[![Licença: MIT](https://img.shields.io/badge/licen%C3%A7a-MIT-blue)](LICENSE)
[![Espelho](https://github.com/WallanDavid/InfraToolBox/actions/workflows/mirror.yml/badge.svg)](https://gitlab.com/WallanDavid/InfraToolBox)

| Script | O que faz |
|---|---|
| [`verificar-ping-em-massa.ps1`](powershell/verificar-ping-em-massa.ps1) | Mostra quais hosts de uma lista respondem ao ping |
| [`powershellmonitor-recursos.ps1`](powershell/powershellmonitor-recursos.ps1) | Lista os 10 processos que mais usaram CPU, o uso atual da CPU e a memória livre |
| [`monitor_cpu_memoria.py`](python/monitor_cpu_memoria.py) | Mostra o uso de CPU e de memória |
| [`alerta_email_queda.py`](python/alerta_email_queda.py) | Envia um e-mail se um host não responder ao ping |

## Demo

```text
> .\powershell\verificar-ping-em-massa.ps1
8.8.8.8 está ONLINE
1.1.1.1 está ONLINE
google.com está ONLINE
```

## Instalação

Requer Windows com PowerShell 5.1 ou mais novo. Os scripts em Python pedem Python 3.

```powershell
git clone https://github.com/WallanDavid/InfraToolBox
cd InfraToolBox
pip install psutil
```

Se o Windows bloquear os scripts, libere-os só na janela atual:

```powershell
Set-ExecutionPolicy -Scope Process RemoteSigned
```

## Uso

```powershell
.\powershell\verificar-ping-em-massa.ps1
.\powershell\powershellmonitor-recursos.ps1
python python\monitor_cpu_memoria.py
```

Para testar outros hosts, edite a lista `$hosts` no início do script de ping.

O alerta por e-mail precisa ser configurado antes: edite remetente, destinatário e senha em `alerta_email_queda.py`. No Gmail, use uma senha de app. **Não envie o arquivo com a senha para o GitHub.**

## Arquitetura

Cada script é independente, faz uma verificação e termina. Para repetir, use o Agendador de Tarefas do Windows.

## Limitações conhecidas

- A configuração fica dentro dos scripts, sem parâmetros.
- `monitor_cpu_memoria.py` também roda em Linux e macOS; os outros são só para Windows.
- O alerta confere um host por vez e manda um novo e-mail a cada execução enquanto ele estiver fora.
- Não há testes automatizados.

## Licença

[MIT](LICENSE)
