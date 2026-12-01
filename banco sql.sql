-- 1. Cria o banco de dados (se ainda não existir) e o seleciona
CREATE DATABASE IF NOT EXISTS manufatura_digital;
USE manufatura_digital;

-- 2. Criação das tabelas
CREATE TABLE projetos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL,
    nome_projeto VARCHAR(100) NULL,
    data_projeto DATE NULL,
    versao VARCHAR(20) NULL
);

CREATE TABLE mapeamento_pinos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    projeto_id INT NOT NULL,
    modulo_shield VARCHAR(100) NULL,
    sub_sistema VARCHAR(100) NULL,
    pino_shield VARCHAR(50) NULL,
    pino_esp32 VARCHAR(50) NULL,
    pino_fisico VARCHAR(30) NULL,
    tipo_sinal_protocolo VARCHAR(100) NULL,
    funcao_manufatura TEXT NULL,
    observacoes_requisitos TEXT NULL,
    FOREIGN KEY (projeto_id) REFERENCES projetos(id)
);

-- 3. Inserção dos dados
INSERT INTO projetos (id, titulo, nome_projeto, data_projeto, versao)
VALUES (1, 'INDD - MANUFATURA DIGITAL 2026/2', NULL, NULL, NULL);

INSERT INTO mapeamento_pinos (
    projeto_id, 
    modulo_shield, 
    sub_sistema, 
    pino_shield, 
    pino_esp32, 
    pino_fisico, 
    tipo_sinal_protocolo, 
    funcao_manufatura, 
    observacoes_requisitos
) VALUES
(1, 'Alimentação Geral', 'Energia', '5V / VIN', 'VIN', NULL, 'Alimentação DC (5V)', 'Entrada de energia principal da placa', 'Tensão recomendada: 5V regulado externo (fonte industrial)'),
(1, 'Alimentação Geral', 'Aterramento', 'GND', 'GND', NULL, 'Referência 0V', 'Aterramento comum do circuito', 'Unificar GND do ESP32 com fonte de atuadores e sensores'),
(1, 'Alimentação Geral', 'Energia', '3V3', 'V', NULL, 'alimentação DC (3V)', 'Saida alimentação', NULL),
(1, 'Umidade/Temperatura', 'Sensor DHT22', 'SDA', 'GPIO 21', 'PINO 33', 'I2C (SDA)', 'Comunicação de dados do display de status', 'Exibe métricas de produção e alarmes em tempo real'),
(1, 'Servo Motor SG90', 'Servo motor (PWM) (MG90D)', 'SCL', 'GPIO 22', 'PINO 36', 'I2C (SCL)', 'Clock do barramento I2C', 'Compartilhado com sensor de telemetria de energia'),
(1, NULL, NULL, NULL, 'GPIO 25', NULL, NULL, NULL, NULL),
(1, 'Controle de Movimento', 'Ponte H 1N1 (L298N)', '1N1', 'GPIO 26', NULL, 'Saída Digital (PWM/Pulso)', 'Pulso de passo do motor do Eixo X', 'Frequência determina a velocidade de deslocamento'),
(1, 'Controle de Movimento', 'Ponte H 1N2 (L298N)', '1N2', 'GPIO 27', NULL, 'Saída Digital', 'Direção de rotação do Eixo X', 'Nível HIGH/LOW para sentido horário/anti-horário'),
(1, 'Controle de Movimento', 'Ponte H 1N3 (L298N)', '1N3', 'GPIO 14', NULL, 'Saída Digital (PWM/Pulso)', 'Pulso de passo do motor do Eixo Y', 'Frequência determina a velocidade de deslocamento'),
(1, 'Controle de Movimento', 'Ponte H 1N4 (L298N))', '1N4', 'GPIO 12', NULL, 'Saída Digital', 'Direção de rotação do Eixo Y', 'Nível HIGH/LOW para sentido'),
(1, NULL, NULL, NULL, 'GPIO 33', NULL, 'Saída Digital', 'Habilitação/Desabilitação dos drivers', 'Ativo em nível LOW (corta corrente dos motores quando inativo)'),
(1, 'Sensores Industriais', 'Fim de Curso garfo superior (REDE RELE)', 'NO (normalmente NA)', 'GPIO 34', NULL, 'Entrada Digital (GPI)', 'Detecção de posição inicial (Home X)', 'Pino exclusivo de ENTRADA. Requer resistor pull-up externo (10k)'),
(1, 'Sensores Industriais', 'Fim de Curso garfo inferior (REDE RELE)', 'NO (normalmente NA)', 'GPIO 35', NULL, 'Entrada Digital (GPI)', 'Detecção de posição inicial (Home Y)', 'Pino exclusivo de ENTRADA. Requer resistor pull-up externo (10k)'),
(1, 'Segurança Industrial', 'Botão Parada de Emergência', 'Contato NO (normalmente aberto)', 'GPIO 39', NULL, 'Entrada Digital / Interrupção', 'Interrupção imediata de segurança (E-Stop)', 'Pino exclusivo de ENTRADA. Configurado com interrupção por hardware'),
(1, 'RFID MISO', 'RFID (RC522)', 'MISO', 'GPIO 19', 'PINO 31', 'SPI (MISO)', 'Leitura de dados de temperatura do processo', 'Monitoramento térmico de extrusora/ferramenta'),
(1, 'RFID SCK', 'RFID (RC522)', 'SCK', 'GPIO 18', 'PINO 30', 'SPI (SCK)', 'Clock da comunicação SPI', 'Barramento SPI'),
(1, 'RFID SS', 'RFID (RC522)', 'SS/SDA', 'GPIO 5', 'PINO 29', 'Saída Digital (SPI CS)', 'Habilitação da leitura do MAX6675', 'Ativo em nível LOW'),
(1, 'RFID MOSI', 'RFID MOSI (RC522)', 'MOSI', 'GPIO 23', 'PINO 37', 'I2C (Barramento)', 'Monitoramento de consumo da célula de manufatura', 'Endereço I2C 0x40. Mede corrente V/I dos motores e atuadores'),
(1, 'RFID RST', 'RFID RST (RC522)', 'RST', 'GPIO 13', 'PINO 20', 'Saída Digital / PWM', 'Acionamento do Spindle / Ferramenta Principal', 'Isolado por optoacoplador para evitar ruído magnético'),
(1, 'Buzzer', 'Buzzer (PWM)', 'PWM', 'GPIO 15', 'PINO 23', 'Saída Digital', 'Indicador visual: Máquina em Execução', 'Aciona lâmpada verde da torre status'),
(1, 'LED (yellow)', 'LED direito', 'LED amarelo', 'GPIO 4', NULL, 'Saída Digital', 'Indicador visual/sonoro: Alarme / Parada', 'Aciona lâmpada vermelha / buzzer de alerta'),
(1, 'Radar Trigler', 'Sensor Ultrasonic (HC-S04)', 'Trigler', 'GPIO 16 (RX2)', NULL, 'UART RX', 'Recepção de dados Modbus RTU', 'Conexão com CLP / Inversor de Frequência industrial'),
(1, 'Radar Echo', 'Transceiver RS485 (HC-SR04)', 'Echo', 'GPIO 17 (TX2)', NULL, 'UART TX', 'Transmissão de dados Modbus RTU', 'Comunicação serial para rede industrial de campo'),
(1, 'LEd (yellow)', 'Led esquerdo', 'LED amarelo', 'GPIO 32', NULL, 'Saída Digital', 'Controle de direção Half-Duplex RS485', 'HIGH = Transmitindo / LOW = Recebendo'),
(1, 'LED (green)', 'LED-Maquina ligado', 'LED Verde', 'GPIO 2', NULL, 'Saída Digital', 'Status de conectividade Wi-Fi / Heartbeat', 'LED integrado na placa ESP32 DevKit V1');


SELECT * FROM mapeamento_pinos;