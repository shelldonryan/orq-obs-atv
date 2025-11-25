# Melhorias Realizadas

## Melhorias de Configuração

1. Script install-dependencias.bat 
    - sem as aspas na linha 9 no argumento do command 'set'
    - Adicionei as aspas

2. Versão da biblioteca criptography errada
    - Usuários service e Post service dependem da lib Cryptography, porém uma versão inexistente, 41.0.8, estava presente no arquivo
    - Alterei para a versão 41.0.7, presente no histórico de lançamentos do site oficial de [libs d python](https://pypi.org/project/cryptography/#history)

3. Script de start-complete com erro na linha 34
    - '#' a frente do comando 'call' evitando o script de setup de monitoramento ser executado
    - Removi para que possa ser chamado o script de configuração do monitoramento

4. Erro no script monitoring-setup na linha 17
    - Devido a quebra de linha o comando para executar o código python não estava funcionando
    - Criei um script python com o código em questão no diretório do prometheus e o executo na linha de comando

5. Erro no script setup-grafana ao executar comandos powershell
    - Problemas de quebra de linha não permitia rodar o código escrito com powershell
    - Criei dois scripts com extensão .ps1, grafana-datasource.ps1 e grafana-dashboard.ps1, no caminho grafana/scripts e os executo invés de executar o código diretamente

6. Erro de Comandos no container do kafka
    - No script check-kafka encontramos alguns erros em duas linhas onde utilizamos os comandos docker exec, uma para a produção de uma mensagem e outra para consumi-la
    - Na primeira linha errada, linha 25, temos a ausência de uma key já que possue o parse.key = true e também um json mal formatado. Para resolver defini uma key no json e criei um script produce-kafka.sh que é copiado para o container e rodado.
    - Na segunda linha o erro na tentativa de execução de timeout 5 dentro do container, já que esse timeout é um comando windows e também na falta do bash -c para o 2>/dev/null funcionar, ou apenas substituir por 2>nul que funciona em windows

## Melhorias de Infraestrutura

1. porta do serviço Kafka no docker compose não era 29092
    - A porta estava como sendo a 9092, porém a porta correta seria a 29092

2. Serviço Consul não estava sendo feito o healthcheck
    - Outros serviços dependiam da inicialização segura do Consul para fazerem sua inicialização
    - Adicionei no serviço do Consul a configuração necessária para que fosse atendido esse quesito, fazendo healthcheck com o endpoint http://localhost:8500/v1/status/leader

3. Serviços sem dependência de inicialização segura do kafka
    - Alguns serviços estavam configurados para apenas esperar o kafka iniciar, sem ser checado a sua saúde, mesmo tendo configuração para isso
    - troquei o depends_on.kafka.condition de service_started para service_healthy

4. Erro de recurso ocupado no serviço de prometheus
    - No docker compose tem um bloco de configuração do prometheus que é ambíguo com o conteúdo do arquivo prometheus/prometheus.yml
    - Deixei a configuração apenas na implementação do volumes do serviço do prometheus