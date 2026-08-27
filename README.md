# Linux DevOps Labs

## Sobre o projecto

Laboratórios práticos de Linux focados em competências essenciais para DevOps: permissões, utilizadores, processos, SSH e automação com Bash.

## Tecnologias

- Linux (Ubuntu/Debian ou qualquer distro)
- Bash
- SSH
- Cron

## Estrutura

```
linux-devops-labs/
├── scripts/
│   ├── user_management.sh
│   ├── permissions_lab.sh
│   ├── process_monitor.sh
│   ├── ssh_setup.sh
│   ├── system_report.sh
│   └── automation_cron_example.sh
├── labs/
│   ├── 01_permissions.md
│   ├── 02_users_and_groups.md
│   ├── 03_processes.md
│   ├── 04_ssh.md
│   └── 05_bash_automation.md
└── README.md
```

## Labs

| Lab | Tema                    | Ficheiro                    |
|-----|-------------------------|-----------------------------|
| 01  | Permissions             | `labs/01_permissions.md`    |
| 02  | Users and Groups        | `labs/02_users_and_groups.md` |
| 03  | Processes               | `labs/03_processes.md`      |
| 04  | SSH                     | `labs/04_ssh.md`            |
| 05  | Bash Automation         | `labs/05_bash_automation.md`|

## Como usar

```bash
chmod +x scripts/*.sh
```

### Criar lab de permissões

```bash
./scripts/permissions_lab.sh
```

### Gestão de utilizadores

```bash
./scripts/user_management.sh list
./scripts/user_management.sh create labuser
./scripts/user_management.sh info labuser
```

### Monitorizar processos

```bash
./scripts/process_monitor.sh
```

### Configurar SSH

```bash
./scripts/ssh_setup.sh
```

### Relatório do sistema

```bash
./scripts/system_report.sh
```

### Exemplo de automação + cron

```bash
./scripts/automation_cron_example.sh
crontab -e
# adicionar: 0 2 * * * /caminho/completo/automation_cron_example.sh
```

## O que aprendi

- Gestão de permissões e ownership
- Criação e administração de utilizadores e grupos
- Monitorização e controlo de processos
- Configuração segura de SSH com chaves
- Automação com Bash e agendamento com cron
- Leitura de documentação e resolução de problemas em Linux

## Licença

MIT
