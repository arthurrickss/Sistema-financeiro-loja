
CREATE TABLE TB_CATEGORIA (
  cod_categoria VARCHAR(255) PRIMARY KEY,
  nome_categoria VARCHAR(100)
);

CREATE TABLE TB_PRODUTO (
  cod_produto VARCHAR(255) PRIMARY KEY,
  nome_produto VARCHAR(100),
  cod_categoria VARCHAR(100),
  preco_unitario DECIMAL(10,2),
  FOREIGN KEY (cod_categoria)
    REFERENCES TB_CATEGORIA (cod_categoria)
);

-- INSERT

INSERT INTO TB_PRODUTO
(cod_produto, nome_produto, cod_categoria, preco_unitario)
VALUES
('P001', 'Notebook Dell Inspiron', 'CAT01', 4500.00),
('P003', 'Mouse sem fio Logitech', 'CAT02', 85.00),
('P005', 'Mochila para Notebook', 'CAT03', 150.00),
('P002', 'Monitor 27 IPS Dell', 'CAT01', 1300.00),
('P004', 'Teclado Mecânico RGB', 'CAT02', 250.00),
('P006', 'Headset gamer HyperX', 'CAT02', 350.00),
('P007', 'Webcam 4K UltraHD', 'CAT02', 480.00),
('P008', 'Cadeira ergonômica pro', 'CAT04', 1200.00),
('P009', 'All in One HP 23.8', 'CAT01', 3400),
('P010', 'Servidor ProLiant MicroServer', 'CAT01', 6500),
('P011', 'Mouse Sem Fio Logitech M280', 'CAT02', 85),
('P012', 'Teclado Mecânico RGB Redragon', 'CAT02', 250),
('P013', 'Headset Gamer HyperX Cloud', 'CAT02', 350),
('P014', 'Webcam 4K UltraHD Logitech', 'CAT02', 480),
('P015', 'Mouse Gamer Óptico Razer', 'CAT02', 220),
('P016', 'Teclado Sem Fio Ergonômico', 'CAT02', 180),
('P017', 'Headset Sem Fio Corsair', 'CAT02', 590),
('P018', 'Microfone Condensador USB', 'CAT02', 299),
('P019', 'Webcam Full HD 1080p', 'CAT02', 190),
('P020', 'Mousepad Gamer Extra Grande', 'CAT02', 75),
('P021', 'Mochila para Notebook Impermeável', 'CAT03', 150),
('P022', 'Hub USB-C 7 em 1', 'CAT03', 160),
('P023', 'Suporte Articulado para Monitor', 'CAT03', 190),
('P024', 'Suporte Ergonômico para Notebook', 'CAT03', 65),
('P025', 'Cabo HDMI 2.1 Ultra High Speed', 'CAT03', 45),
('P026', 'Filtro de Linha 8 Tomadas Clamper', 'CAT03', 95),
('P027', 'Case Rígido para HD Externo', 'CAT03', 40),
('P028', 'Adaptador Bluetooth 5.3 USB', 'CAT03', 35),
('P029', 'Pasta Executiva de Couro', 'CAT03', 210),
('P030', 'Base Cooler com 4 Fans', 'CAT03', 110),
('P031', 'Cadeira Ergonômica Pro Mesh', 'CAT04', 1200),
('P032', 'Mesa Gamer em L com LED', 'CAT04', 850),
('P033', 'Cadeira Presidente Couro Giratória', 'CAT04', 950),
('P034', 'Mesa com Regulagem Elétrica de Altura', 'CAT04', 1890),
('P035', 'Gaveteiro Volante 3 Gavetas', 'CAT04', 320),
('P036', 'Estante para Livros 5 Prateleiras', 'CAT04', 410),
('P037', 'Apoio Ergonômico para os Pés', 'CAT04', 89),
('P038', 'Armário Alto Escritório 2 Portas', 'CAT04', 620),
('P039', 'Cadeira Diretor com Braço Regulável', 'CAT04', 680),
('P040', 'Mesa de Reunião Oval 6 Lugares', 'CAT04', 1400),
('P041', 'Smartphone Samsung Galaxy S23', 'CAT05', 3800),
('P042', 'iPhone 14 128GB Apple', 'CAT05', 4599),
('P043', 'Smartphone Xiaomi Redmi Note 12', 'CAT05', 1450),
('P044', 'Smartphone Motorola Edge 40', 'CAT05', 2199),
('P045', 'Telefone Sem Fio Digital Intelbras', 'CAT05', 160),
('P046', 'Carregador Rápido por Indução 15W', 'CAT05', 120),
('P047', 'Carregador Turbo USB-C 30W', 'CAT05', 89),
('P048', 'Power Bank 20.000mAh', 'CAT05', 179),
('P049', 'Película de Privacidade Cerâmica', 'CAT05', 35),
('P050', 'Capa Anti-Impacto com MagSafe', 'CAT05', 75),
('P051', 'Caixa de Som Bluetooth JBL Flip 6', 'CAT06', 650),
('P052', 'Fone de Ouvido TWS Galaxy Buds', 'CAT06', 490),
('P053', 'Soundbar 2.1 Canais com Subwoofer', 'CAT06', 890),
('P054', 'Fone Over-Ear com Cancelamento de Ruído', 'CAT06', 780),
('P055', 'Caixa de Som Amplificada Portátil 100W', 'CAT06', 450),
('P056', 'Mini System Bluetooth 500W', 'CAT06', 1250);
INSERT INTO TB_PRODUTO
(cod_produto, nome_produto, cod_categoria, preco_unitario)
VALUES
('P057', 'Fone Esportivo Condução Óssea', 'CAT06', 320),
('P058', 'Caixa Acústica de Embutir no Teto', 'CAT06', 210),
('P059', 'Receptor Transmissor Bluetooth de Áudio', 'CAT06', 95),
('P060', 'Microfone de Lapela Sem Fio Duplo', 'CAT06', 280),
('P061', 'Console PlayStation 5 Slim', 'CAT07', 3699),
('P062', 'Console Xbox Series X', 'CAT07', 4200),
('P063', 'Console Nintendo Switch OLED', 'CAT07', 2150),
('P064', 'Controle DualSense Sem Fio PS5', 'CAT07', 420),
('P065', 'Controle Xbox Sem Fio Carbon Black', 'CAT07', 380),
('P066', 'Volante e Pedais Force Feedback', 'CAT07', 1890),
('P067', 'Óculos de Realidade Virtual VR', 'CAT07', 3100),
('P068', 'Dock de Carregamento para Controles', 'CAT07', 110),
('P069', 'Headset Gamer Surround 7.1', 'CAT07', 340),
('P070', 'Cartão Presente PSN / Xbox R$ 100', 'CAT07', 100),
('P071', 'Roteador Wi-Fi 6 Gigabit Dual Band', 'CAT08', 360),
('P072', 'Sistema Mesh Wi-Fi 3 Unidades', 'CAT08', 790),
('P073', 'Switch de Rede Gigabit 8 Portas', 'CAT08', 140),
('P074', 'Repetidor de Sinal Wi-Fi 300Mbps', 'CAT08', 85),
('P075', 'Placa de Rede PCI Express Wi-Fi 6', 'CAT08', 199),
('P076', 'Cabo de Rede Cat6 UTP 20 Metros', 'CAT08', 55),
('P077', 'Adaptador de Rede USB Gigabit', 'CAT08', 70),
('P078', 'Antena Externa Longo Alcance', 'CAT08', 120),
('P079', 'Patch Panel 24 Portas Cat6', 'CAT08', 230),
('P080', 'Alicate de Crimpagem Profissional', 'CAT08', 65),
('P081', 'Impressora Multifuncional Tanque de Tinta', 'CAT09', 980),
('P082', 'Impressora Laser Monocromática', 'CAT09', 1150),
('P083', 'Cartucho de Toner Preto Alta Capacidade', 'CAT09', 140),
('P084', 'Kit 4 Refis de Tinta Original', 'CAT09', 185),
('P085', 'Scanner de Mesa Profissional', 'CAT09', 1350),
('P086', 'Impressora Térmica Não Fiscal Cupom', 'CAT09', 420),
('P087', 'Papel Sulfite A4 75g Caixa 5 Resmas', 'CAT09', 160),
('P088', 'Fita para Rotulador Eletrônico', 'CAT09', 45),
('P089', 'Rotulador Eletrônico Portátil', 'CAT09', 190),
('P090', 'Filamento 3D PLA 1kg', 'CAT09', 110),
('P091', 'Câmera de Segurança Wi-Fi Externa 360°', 'CAT10', 280),
('P092', 'Câmera Inteligente Interna Full HD', 'CAT10', 170),
('P093', 'DVR Gravador de Vídeo 8 Canais', 'CAT10', 540),
('P094', 'Sensor de Presença Infravermelho', 'CAT10', 65),
('P095', 'Fechadura Digital Biométrica de Sobrepor', 'CAT10', 490),
('P096', 'Kit Alarme Residencial Sem Fio', 'CAT10', 650),
('P097', 'Vídeo Porteiro Eletrônico Colorido', 'CAT10', 580),
('P098', 'Sirene Eletrônica para Alarme', 'CAT10', 45),
('P099', 'Cabo Coaxial Bipolar para CFTV 100m', 'CAT10', 130),
('P100', 'Fonte Chaveada 12V 10A para Câmeras', 'CAT10', 75),
('P101', 'Smart TV 55 polegadas 4K UHD', 'CAT11', 2599),
('P102', 'Smart TV 65 polegadas QLED', 'CAT11', 4199),
('P103', 'Projetor Multimídia Full HD 3500 Lumens', 'CAT11', 1850),
('P104', 'Aparelho de Streaming TV Stick 4K', 'CAT11', 280),
('P105', 'Suporte Articulado para TV 32 a 75', 'CAT11', 140),
('P106', 'Conversor Digital de TV com Gravador', 'CAT11', 95),
('P107', 'Tela de Projeção Retrátil 100 polegadas', 'CAT11', 390),
('P108', 'Controle Remoto Universal Smart', 'CAT11', 49),
('P109', 'Antena Digital Interna e Externa', 'CAT11', 55),
('P110', 'Splitter HDMI 1 Entrada 4 Saídas', 'CAT11', 85),
('P111', 'Cafeteira Expresso de Cápsulas', 'CAT12', 420);
INSERT INTO TB_PRODUTO
(cod_produto, nome_produto, cod_categoria, preco_unitario)
VALUES
('P112', 'Fritadeira Elétrica sem Óleo Air Fryer 4L', 'CAT12', 340),
('P113', 'Aspirador de Pó Robô Inteligente', 'CAT12', 890),
('P114', 'Liquidificador 1200W com Copo de Vidro', 'CAT12', 180),
('P115', 'Sanduicheira e Grill Inox', 'CAT12', 110),
('P116', 'Chaleira Elétrica Inox 1.8L', 'CAT12', 95),
('P117', 'Batedeira Planetária 500W', 'CAT12', 390),
('P118', 'Ferro de Passar a Vapor Cerâmico', 'CAT12', 130),
('P119', 'Purificador de Água Gelada e Natural', 'CAT12', 560),
('P120', 'Umidificador e Difusor de Aromas', 'CAT12', 115),
('P121', 'Lâmpada Inteligente Wi-Fi RGB', 'CAT13', 79),
('P122', 'Interruptor Inteligente Touch Wi-Fi', 'CAT13', 129),
('P123', 'Tomada Inteligente Wi-Fi 16A', 'CAT13', 85),
('P124', 'Assistente Virtual com Tela 8 Pol', 'CAT13', 899),
('P125', 'Smart Speaker com Comando de Voz', 'CAT13', 349),
('P126', 'Sensor Inteligente de Porta e Janela', 'CAT13', 99),
('P127', 'Controle Remoto Universal Infravermelho', 'CAT13', 119),
('P128', 'Fita LED Inteligente 5 Metros RGB', 'CAT13', 169),
('P129', 'Fechadura Inteligente com Biometria e Senha', 'CAT13', 750),
('P130', 'Válvula Inteligente para Gás e Água', 'CAT13', 220),
('P131', 'Smartwatch Esportivo com GPS Integrado', 'CAT14', 699),
('P132', 'Pulseira Inteligente Smart Band', 'CAT14', 210),
('P133', 'Smartwatch Pro Titânio com ECG', 'CAT14', 2499),
('P134', 'Anel Inteligente Monitor de Saúde', 'CAT14', 850),
('P135', 'Pulseira Esportiva de Silicone Extra', 'CAT14', 45),
('P136', 'Carregador Magnético para Smartwatch', 'CAT14', 69),
('P137', 'Smartwatch Infantil com Localizador GPS', 'CAT14', 320),
('P138', 'Película Protetora Curva 3D para Watch', 'CAT14', 29),
('P139', 'Fone de Ouvido Condução Óssea Esportivo', 'CAT14', 380),
('P140', 'Braçadeira Esportiva para Celular', 'CAT14', 55),
('P141', 'Câmera Mirrorless 4K com Lente 18-55mm', 'CAT15', 5800),
('P142', 'Câmera de Ação à Prova D''água 4K', 'CAT15', 1450),
('P143', 'Tripé Articulado Profissional Alumínio', 'CAT15', 340),
('P144', 'Ring Light LED 18 Polegadas com Tripé', 'CAT15', 230),
('P145', 'Gimbal Estabilizador para Smartphone', 'CAT15', 680),
('P146', 'Cartão de Memória MicroSD 256GB V30', 'CAT15', 199),
('P147', 'Microfone Direcional Shotgun para Câmera', 'CAT15', 420),
('P148', 'Luz de Preenchimento LED Portátil RGB', 'CAT15', 160),
('P149', 'Filtro Polarizador Circular 58mm', 'CAT15', 89),
('P150', 'Mochila Impermeável para Equipamento Fotográfico', 'CAT15', 390),
('P151', 'Processador Core i7 13ª Geração', 'CAT16', 2350),
('P152', 'Placa de Vídeo RTX 4060 8GB GDDR6', 'CAT16', 2450),
('P153', 'Placa-Mãe B760 DDR5 LGA1700', 'CAT16', 990),
('P154', 'Memória RAM 16GB DDR4 3200MHz', 'CAT16', 260);
INSERT INTO TB_PRODUTO
(cod_produto, nome_produto, cod_categoria, preco_unitario)
VALUES
('P155', 'Memória RAM 32GB DDR5 5600MHz', 'CAT16', 690),
('P156', 'Fonte 750W 80 Plus Gold Modular', 'CAT16', 590),
('P157', 'Gabinete Gamer Aquário Vidro Temperado', 'CAT16', 450),
('P158', 'Water Cooler 240mm RGB', 'CAT16', 420),
('P159', 'Air Cooler para CPU 4 Heatpipes', 'CAT16', 160),
('P160', 'Kit 3 Ventoinhas 120mm ARGB com Controladora', 'CAT16', 180),
('P161', 'SSD NVMe M.2 1TB PCIe 4.0', 'CAT17', 490),
('P162', 'SSD NVMe M.2 2TB Alta Velocidade', 'CAT17', 920),
('P163', 'SSD Sata III 480GB Interno', 'CAT17', 220),
('P164', 'HD Externo Portátil 2TB USB 3.0', 'CAT17', 420),
('P165', 'HD Externo Portátil 4TB USB-C', 'CAT17', 780),
('P166', 'Servidor Storage NAS 2 Baias', 'CAT17', 2150),
('P167', 'HD Interno 4TB SATA 5400RPM para CFTV', 'CAT17', 620),
('P168', 'Case Externo Gaveta para SSD M.2 NVMe', 'CAT17', 135),
('P169', 'Pen Drive 128GB USB 3.2 Retrátil', 'CAT17', 75),
('P170', 'Pen Drive Duplo USB Tipo-C e USB-A 256GB', 'CAT17', 160),
('P171', 'No-break Senoidal 1400VA Bivolt', 'CAT18', 1390),
('P172', 'No-break 700VA Monovolt', 'CAT18', 580),
('P173', 'Estabilizador 500VA Bivolt', 'CAT18', 240),
('P174', 'Módulo de Bateria Externa para No-break', 'CAT18', 890),
('P175', 'Protetor Eletrônico DPS 5 Tomadas', 'CAT18', 65),
('P176', 'Fonte Universal para Notebook 90W', 'CAT18', 110),
('P177', 'Bateria Selada 12V 7Ah VRLA', 'CAT18', 130),
('P178', 'Inversor de Tensão Veicular 500W', 'CAT18', 280),
('P179', 'Carregador Inteligente de Pilhas AA/AAA', 'CAT18', 95),
('P180', 'Kit 4 Pilhas Recarregáveis AA 2500mAh', 'CAT18', 85),
('P181', 'Cabo de Rede Cat6 Patch Cord 3m', 'CAT19', 25),
('P182', 'Cabo HDMI 2.0 Blindado 5m', 'CAT19', 45),
('P183', 'Cabo DisplayPort 1.4 8K 2m', 'CAT19', 65),
('P184', 'Cabo USB-C para Lightning Reforçado 1m', 'CAT19', 59),
('P185', 'Cabo USB-C para USB-C 100W 2m', 'CAT19', 49),
('P186', 'Adaptador DisplayPort para HDMI', 'CAT19', 39),
('P187', 'Emenda RJ45 Fêmea para Rede', 'CAT19', 15),
('P188', 'Cabo de Força Tripolar Padrão BR 1.5m', 'CAT19', 22),
('P189', 'Cabo de Áudio Óptico Digital 2m', 'CAT19', 35),
('P190', 'Organizador Espiral de Cabos 2 Metros', 'CAT19', 20),
('P191', 'Licença Sistema Operacional Pro OEM', 'CAT20', 799),
('P192', 'Assinatura Pacote Escritório 1 Ano', 'CAT20', 349),
('P193', 'Antivírus e Segurança Total 3 Dispositivos', 'CAT20', 149),
('P194', 'Software de Edição de Imagem e Vídeo Anual', 'CAT20', 1290),
('P195', 'Licença Software de Backup Profissional', 'CAT20', 450),
('P196', 'Software de Gerenciamento Fiscal para Varejo', 'CAT20', 890);
INSERT INTO TB_PRODUTO
(cod_produto, nome_produto, cod_categoria, preco_unitario)
VALUES
('P197', 'Certificado Digital e-CPF A1 1 Ano', 'CAT20', 175),
('P198', 'Certificado Digital e-CNPJ A1 1 Ano', 'CAT20', 235),
('P199', 'Software CAD para Modelagem 2D/3D', 'CAT20', 2800),
('P200', 'Assinatura VPN Segura e Ilimitada 1 Ano', 'CAT20', 199),
('P201', 'iPad 10ª Geração 64GB Wi-Fi', 'CAT21', 3499),
('P202', 'Tablet Samsung Galaxy Tab S9 FE', 'CAT21', 2790),
('P203', 'E-reader Kindle 11ª Geração com Luz', 'CAT21', 499),
('P204', 'Tablet Lenovo Tab M9 64GB', 'CAT21', 890),
('P205', 'Caneta Touch Stylus Recarregável', 'CAT21', 160),
('P206', 'Capa Magnética com Teclado para Tablet', 'CAT21', 280),
('P207', 'Película Fosca com Textura de Papel para iPad', 'CAT21', 69),
('P208', 'Suporte Articulado de Mesa para Tablet', 'CAT21', 110),
('P209', 'Cabo Adaptador OTG USB-C para Tablet', 'CAT21', 35),
('P210', 'Carregador Rápido 45W para Tablet', 'CAT21', 149),
('P211', 'Teclado Controlador MIDI 49 Teclas USB', 'CAT22', 890),
('P212', 'Interface de Áudio USB 2 Canais 24-bit', 'CAT22', 950),
('P213', 'Microfone Dinâmico Cardioide para Voz', 'CAT22', 380),
('P214', 'Monitor de Áudio Par Estúdio Ativo 5 Pol', 'CAT22', 1850),
('P215', 'Fone de Referência para Estúdio Fechado', 'CAT22', 540),
('P216', 'Pedestal Girafa Articulado para Microfone', 'CAT22', 140),
('P217', 'Pop Filter com Braço Flexível', 'CAT22', 55),
('P218', 'Cabo XLR Balanceado Macho/Fêmea 5m', 'CAT22', 65),
('P219', 'Mesa de Som Analógica 6 Canais com Efeitos', 'CAT22', 790),
('P220', 'Painel Acústico Espuma para Tratamento Sonoro', 'CAT22', 120),
('P221', 'Drone com Câmera 4K e GPS com Gimbal 3 Eixos', 'CAT23', 4200),
('P222', 'Mini Drone Dobrável com Câmera Full HD', 'CAT23', 890),
('P223', 'Bateria Extra Inteligente de Alta Capacidade para Drone', 'CAT23', 480),
('P224', 'Kit Hélices Silenciosas de Reposição (4 unid)', 'CAT23', 95),
('P225', 'Mochila Rígida Estanque para Drone', 'CAT23', 340),
('P226', 'Protetor de Hélices 360 Graus para Drone', 'CAT23', 75),
('P227', 'Carregador Múltiplo de Baterias para Drone', 'CAT23', 210),
('P228', 'Pista de Pouso Portátil Retrátil para Drone 75cm', 'CAT23', 60),
('P229', 'Filtro ND/PL para Lente de Câmera de Drone', 'CAT23', 140),
('P230', 'Amplificador de Sinal de Antena para Controle de Drone', 'CAT23', 85),
('P231', 'Painel LED Iluminação Suave para Streaming', 'CAT24', 420),
('P232', 'Bastão de Luz Tubo LED RGB Portátil', 'CAT24', 290),
('P233', 'Barra de Luz Lightbar para Monitor USB', 'CAT24', 179),
('P234', 'Kit 2 Softbox com Lâmpadas Tricolor e Tripé', 'CAT24', 390),
('P235', 'Fita Neon LED RGBIC Inteligente 3 Metros', 'CAT24', 199),
('P236', 'Luminária de Mesa Gamer com Controle por Voz', 'CAT24', 149),
('P237', 'Projetor de Galáxia Astronauta LED RGB', 'CAT24', 120);
INSERT INTO TB_PRODUTO
(cod_produto, nome_produto, cod_categoria, preco_unitario)
VALUES
('P238', 'Refletor Floodlight LED para Estúdio 50W', 'CAT24', 160),
('P239', 'Suporte Desk Mount para Iluminação de Estúdio', 'CAT24', 110),
('P240', 'Kit Gelatina Colorida para Iluminação 8 Cores', 'CAT24', 45),
('P241', 'Servidor Rack 1U Xeon 32GB 2x SSD Enterprise', 'CAT25', 12500),
('P242', 'Gabinete Rack 19 Polegadas 4U para Servidor', 'CAT25', 1150),
('P243', 'Switch Gerenciável 24 Portas Gigabit L2+', 'CAT25', 1890),
('P244', 'PDU Régua de Tomadas para Rack 8 Saídas 20A', 'CAT25', 280),
('P245', 'Placa de Rede Dual Port 10Gbps SFP+ PCI-e', 'CAT25', 890),
('P246', 'Transceiver Óptico SFP+ 10G LC Monomodo', 'CAT25', 195),
('P247', 'Bandeja Fixa Frontal para Rack 19 Polegadas', 'CAT25', 140),
('P248', 'Guia de Cabos Horizontal Fechado 1U para Rack', 'CAT25', 65),
('P249', 'Kit Trilhos Deslizantes para Servidor Rack', 'CAT25', 420),
('P250', 'Sistema de Ventilação Teto com 4 Coolers para Rack', 'CAT25', 390),
('P251', 'Apoio de Braço Ergonômico Acolchoado para Mesa', 'CAT26', 120),
('P252', 'Teclado Ergonômico Dividido Split USB', 'CAT26', 580),
('P253', 'Mouse Vertical Sem Fio Ergonômico Antilesão', 'CAT26', 175),
('P254', 'Almofada de Assento Ergonômica Espuma Viscoelástica', 'CAT26', 160),
('P255', 'Suporte Lombar Ajustável com Malha Respirável', 'CAT26', 95),
('P256', 'Tapete Antifadiga para Trabalho em Pé', 'CAT26', 220),
('P257', 'Apoio de Punho em Gel para Teclado e Mouse', 'CAT26', 70),
('P258', 'Suporte Elevador de Monitor com Gaveta Organizadora', 'CAT26', 140),
('P259', 'Óculos com Filtro de Luz Azul para Telas', 'CAT26', 115),
('P260', 'Mesa Portátil Articulada para Cama e Sofá', 'CAT26', 135),
('P261', 'Kit Chaves de Precisão para Manutenção 115 em 1', 'CAT27', 95),
('P262', 'Estação de Solda com Temperatura Ajustável', 'CAT27', 380),
('P263', 'Multímetro Digital Automático True RMS', 'CAT27', 190),
('P264', 'Manta Antiestática Magnética de Silicone', 'CAT27', 85),
('P265', 'Soprador Térmico Profissional 2000W', 'CAT27', 210),
('P266', 'Pinça Antiestática de Precisão Inox (Kit 6 peças)', 'CAT27', 45),
('P267', 'Sugador de Solda Alumínio Alta Sucção', 'CAT27', 35),
('P268', 'Microscópio Digital USB 1000x com LED', 'CAT27', 230),
('P269', 'Pasta Térmica Alta Condutividade 4g Prata', 'CAT27', 55),
('P270', 'Álcool Isopropílico 99,8% Puro 1 Litro', 'CAT27', 40),
('P271', 'Central Multimídia 9 Pol Touch CarPlay e Android Auto', 'CAT28', 950),
('P272', 'Câmera de Painel Veicular Dashcam Frontal e Traseira', 'CAT28', 380),
('P273', 'Rastreador Veicular GPS com Bloqueador 4G', 'CAT28', 260),
('P274', 'Inversor de Potência 1000W 12V para 110V/220V', 'CAT28', 490),
('P275', 'Carregador Veicular Rápido 65W USB-C e USB-A', 'CAT28', 85),
('P276', 'Suporte Veicular para Celular com Carregador por Indução', 'CAT28', 140),
('P277', 'Compressor de Ar Portátil Digital para Pneus 12V', 'CAT28', 185),
('P278', 'Auxiliar de Partida de Bateria Veicular Power Bank', 'CAT28', 390),
('P279', 'Transmissor FM Bluetooth Veicular com Hands-free', 'CAT28', 55),
('P280', 'Câmera de Ré com Linhas Dinâmicas de Estacionamento', 'CAT28', 75),
('P281', 'Estação de Energia Portátil 600W LiFePO4', 'CAT29', 3200),
('P282', 'Painel Solar Fotovoltaico Dobrável Portátil 100W', 'CAT29', 890);
INSERT INTO TB_PRODUTO
(cod_produto, nome_produto, cod_categoria, preco_unitario)
VALUES
('P283', 'Controlador de Carga Solar MPPT 30A 12V/24V', 'CAT29', 360),
('P284', 'Gerador Solar Portátil 300W Bateria de Lítio', 'CAT29', 1750),
('P285', 'Bateria Estacionária Ciclo Profundo 12V 100Ah', 'CAT29', 980),
('P286', 'Painel Solar Rígido Monocristalino 150W', 'CAT29', 590),
('P287', 'Luminária Solar Externa com Sensor de Movimento 100 LED', 'CAT29', 65),
('P288', 'Carregador Solar Dobrável para Celular 28W', 'CAT29', 240),
('P289', 'Conector Solar MC4 Par Macho e Fêmea (Kit 5 pares)', 'CAT29', 45),
('P290', 'Cabo Solar com Proteção UV 6mm² Rolo 10 Metros', 'CAT29', 110),
('P291', 'Fragmentadora de Papel com Corte em Partículas', 'CAT30', 490),
('P292', 'Plastificadora e Laminadora de Documentos A3', 'CAT30', 320),
('P293', 'Encadernadora Manual para Espiral de PVC', 'CAT30', 290),
('P294', 'Guilhotina Refiladora de Papel A4 com Base Metálica', 'CAT30', 160),
('P295', 'Quadro Branco Magnético 120x90cm com Moldura Alumínio', 'CAT30', 195),
('P296', 'Calculadora Financeira Profissional', 'CAT30', 240),
('P297', 'Kit Canetas para Quadro Branco 4 Cores com Apagador', 'CAT30', 38),
('P298', 'Bobina Térmica 80mm x 40m Caixa com 30 Rolos', 'CAT30', 145),
('P299', 'Grampeador Alicate de Mesa para até 100 Folhas', 'CAT30', 85),
('P300', 'Porta Crachá Retrátil com Cordão Personalizável (Kit 50)', 'CAT30', 75);

INSERT INTO TB_CATEGORIA
(cod_categoria, nome_categoria)
VALUES
('CAT01', 'Informática'),
('CAT02', 'Periféricos'),
('CAT03', 'Acessórios'),
('CAT04', 'Móveis'),
('CAT05', 'Smartphones e Telefonia'),
('CAT06', 'Áudio e Som'),
('CAT07', 'Games e Consoles'),
('CAT08', 'Redes e Conectividade'),
('CAT09', 'Impressão e Suprimentos'),
('CAT10', 'Segurança e CFTV'),
('CAT11', 'TV e Vídeo'),
('CAT12', 'Eletroportáteis'),
('CAT13', 'Casa Inteligente e Automação'),
('CAT14', 'Wearables e Smartwatches'),
('CAT15', 'Fotografia e Filmagem'),
('CAT16', 'Hardware e Componentes'),
('CAT17', 'Armazenamento e Backup'),
('CAT18', 'Energia e No-breaks'),
('CAT19', 'Cabos e Conectores'),
('CAT20', 'Software e Licenças'),
('CAT21', 'Tablets e E-readers'),
('CAT22', 'Instrumentos Musicais e Áudio Pro'),
('CAT23', 'Drones e Modelismo'),
('CAT24', 'Iluminação Gamer e Estúdio'),
('CAT25', 'Servidores e Datacenter'),
('CAT26', 'Ergonomia e Saúde no Trabalho'),
('CAT27', 'Ferramentas de Manutenção e Eletrônica'),
('CAT28', 'Automotivo e GPS Conectado'),
('CAT29', 'Energia Solar e Portátil'),
('CAT30', 'Papelaria Corporativa e Suprimentos');


-- consultas
USE db_loja_estoque;

SELECT * FROM TB_CATEGORIA;
SELECT * FROM TB_PRODUTO;

SELECT COUNT(*) AS quantidade_tabelas
FROM information_schema.tables
WHERE table_schema = 'db_loja_estoque'
AND table_type = 'BASE TABLE';

SELECT nome_produto, preco_unitario
FROM TB_PRODUTO
ORDER BY preco_unitario DESC;

SELECT
    preco_unitario,
    COUNT(*) AS quantidade
FROM TB_PRODUTO
GROUP BY preco_unitario
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS total_produtos
FROM TB_PRODUTO;

SELECT SUM(preco_unitario) AS soma_precos
FROM TB_PRODUTO;

SELECT AVG(preco_unitario) AS preco_medio
FROM TB_PRODUTO;

SELECT
    MAX(preco_unitario) AS maior_preco,
    MIN(preco_unitario) AS menor_preco
FROM TB_PRODUTO;

SELECT
    p.cod_produto,
    p.nome_produto,
    p.cod_categoria
FROM TB_PRODUTO p
LEFT JOIN TB_CATEGORIA c
    ON p.cod_categoria = c.cod_categoria
WHERE c.cod_categoria IS NULL;

SELECT
    c.cod_categoria,
    c.nome_categoria
FROM TB_CATEGORIA c
LEFT JOIN TB_PRODUTO p
    ON c.cod_categoria = p.cod_categoria
WHERE p.cod_produto IS NULL;

SELECT *
FROM TB_PRODUTO
WHERE nome_produto IS NULL
   OR nome_produto = ''
   OR cod_categoria IS NULL;

SELECT
    'TB_CATEGORIA' AS tabela,
    COUNT(*) AS numero_linhas
FROM TB_CATEGORIA

UNION ALL

SELECT
    'TB_PRODUTO' AS tabela,
    COUNT(*) AS numero_linhas
FROM TB_PRODUTO;

SELECT
    TABLE_NAME AS tabela,
    COUNT(*) AS numero_colunas
FROM information_schema.columns
WHERE TABLE_SCHEMA = 'db_loja_estoque'
GROUP BY TABLE_NAME;


SELECT
    'TB_CATEGORIA' AS tabela,
    SUM(cod_categoria IS NULL) AS cod_categoria_null,
    SUM(nome_categoria IS NULL) AS nome_categoria_null
FROM TB_CATEGORIA

UNION ALL

SELECT
    'TB_PRODUTO' AS tabela,
    SUM(cod_produto IS NULL),
    SUM(nome_produto IS NULL)
FROM TB_PRODUTO;

SELECT * FROM TB_PRODUTO 
WHERE preco_unitario <= 0;

