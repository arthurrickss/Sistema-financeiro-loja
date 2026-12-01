-- permissões

CREATE USER 'arthur_santos'@'%';
CREATE USER 'igor_kaua'@'%';
CREATE USER 'marcelo_neves'@'%';
CREATE USER 'lucas_silva'@'%';
CREATE USER 'carlos_santos'@'%';
CREATE USER 'thiago_silva'@'%';
CREATE USER 'renata_guimaraes'@'%';
CREATE USER 'marcos_rocha'@'%'; 
CREATE USER 'vanessa_santos'@'%';
CREATE USER 'juliana_menezes'@'%';
CREATE USER 'tatiana_fontes'@'%';
CREATE USER 'andre_ramos'@'%';
CREATE USER 'diego_correia'@'%';
CREATE USER 'gabriel_bezerra'@'%';
CREATE USER 'jessica_prado'@'%';
CREATE USER 'roberto_lima'@'%';
CREATE USER 'fernanda_alves'@'%';
CREATE USER 'lucas_mendes'@'%';
CREATE USER 'juliana_rocha'@'%';
CREATE USER 'marcos_vinicius'@'%';
CREATE USER 'camila_duarte'@'%';
CREATE USER 'gabriel_ribeiro'@'%';
CREATE USER 'patricia_martins'@'%';
CREATE USER 'thiago_barbosa'@'%';
CREATE USER 'aline_ferreira'@'%';
CREATE USER 'rodrigo_nogueira'@'%';
CREATE USER 'mariana_vasconcelos'@'%';
CREATE USER 'felipe_guimaraes'@'%';
CREATE USER 'beatriz_mendonca'@'%';
CREATE USER 'carla_peixoto'@'%';
CREATE USER 'danilo_antunes'@'%';
CREATE USER 'leticia_marinho'@'%';
CREATE USER 'samuel_brandao'@'%';
CREATE USER 'leonardo_silveira'@'%';
CREATE USER 'priscila_meireles'@'%';
CREATE USER 'renato_aragao'@'%';
CREATE USER 'claudia_guimaraes'@'%';
CREATE USER 'mauricio_saldanha'@'%';
CREATE USER 'helena_bittencourt'@'%';
CREATE USER 'nycolas_santiago'@'%';

-- criando as roles (cargos)
CREATE ROLE 'r_ti'@'%';
CREATE ROLE 'r_dba'@'%';
CREATE ROLE 'r_gerente'@'%';
CREATE ROLE 'r_supervisor'@'%';
CREATE ROLE 'r_caixa'@'%';
CREATE ROLE 'r_chefe_estoque'@'%';
CREATE ROLE 'r_estoquista'@'%';
CREATE ROLE 'r_rh'@'%';
CREATE ROLE 'r_vendedor'@'%';

-- atribuições as pessoas

GRANT 'r_ti' TO 'marcelo_neves'@'%';
-- ADM database
GRANT 'r_dba' TO
    'igor_kaua'@'%',
    'arthur_santos'@'%',
    'thiago_silva'@'%',
    'lucas_silva'@'%',
    'nycolas_santiago'@'%';
-- gerencia
GRANT 'r_gerente' TO 'carlos_santos'@'%';
-- supervisáo
GRANT 'r_supervisor' TO 'renata_guimaraes'@'%';
-- caixa
GRANT 'r_caixa' TO
    'marcos_rocha'@'%',
    'vanessa_santos'@'%',
    'juliana_menezes'@'%',
    'tatiana_fontes'@'%';
-- chefe de estoque
GRANT 'r_chefe_estoque' TO 'andre_ramos'@'%';
-- estoquistas
GRANT 'r_estoquista' TO
    'diego_correia'@'%',
    'gabriel_bezerra'@'%';
-- rh
GRANT 'r_rh' TO 'jessica_prado'@'%';
-- vendedores
GRANT 'r_vendedor' TO
    'roberto_lima'@'%',
    'fernanda_alves'@'%',
    'lucas_mendes'@'%',
    'juliana_rocha'@'%',
    'marcos_vinicius'@'%',
    'camila_duarte'@'%',
    'gabriel_ribeiro'@'%',
    'patricia_martins'@'%',
    'thiago_barbosa'@'%',
    'aline_ferreira'@'%',
    'rodrigo_nogueira'@'%',
    'mariana_vasconcelos'@'%',
    'felipe_guimaraes'@'%',
    'beatriz_mendonca'@'%',
    'carla_peixoto'@'%',
    'danilo_antunes'@'%',
    'leticia_marinho'@'%',
    'samuel_brandao'@'%',
    'leonardo_silveira'@'%',
    'priscila_meireles'@'%',
    'renato_aragao'@'%',
    'claudia_guimaraes'@'%',
    'mauricio_saldanha'@'%',
    'helena_bittencourt'@'%';

-- atribuindo previlegios

-- previlegios totais
GRANT ALL PRIVILEGES ON *.* TO 'r_dba'@'%' WITH GRANT OPTION;

-- previlegios totais (sem adm)
GRANT SELECT, INSERT, UPDATE ON *.* TO 'r_rh'@'%';
GRANT SELECT, INSERT, UPDATE ON *.* TO 'r_ti'@'%';

-- leituras
GRANT SELECT ON *.* TO 'r_gerente'@'%';
GRANT SELECT ON *.* TO 'r_supervisor'@'%';

-- leituras especificas  
GRANT SELECT ON loja.* TO 'r_vendedor'@'%';
GRANT SELECT, INSERT ON loja.tb_pedido TO 'r_vendedor'@'%';
GRANT SELECT, INSERT ON loja.tb_produto TO 'r_vendedor'@'%';
GRANT SELECT, INSERT ON loja.tb_item_pedido TO 'r_vendedor'@'%';
GRANT SELECT, INSERT ON loja.tb_categoria TO 'r_vendedor'@'%';

GRANT SELECT ON loja.* TO 'r_chefe_estoque'@'%';
GRANT SELECT, INSERT ON loja.tb_pedido TO 'r_chefe_estoque'@'%';
GRANT SELECT, INSERT ON loja.tb_produto TO 'r_chefe_estoque'@'%';
GRANT SELECT, INSERT ON loja.tb_item_pedido TO 'r_chefe_estoque'@'%';
GRANT SELECT, INSERT ON loja.tb_categoria TO 'r_chefe_estoque'@'%';

GRANT SELECT ON loja.* TO 'r_estoquista'@'%';
GRANT SELECT, INSERT ON loja.tb_pedido TO 'r_estoquista'@'%';
GRANT SELECT, INSERT ON loja.tb_produto TO 'r_estoquista'@'%';
GRANT SELECT, INSERT ON loja.tb_item_pedido TO 'r_estoquista'@'%';

GRANT SELECT ON loja.* TO 'r_caixa'@'%';
GRANT SELECT, INSERT ON loja.tb_produto TO 'r_caixa'@'%';

-- remover
REVOKE SELECT, INSERT
ON 
FROM ''@'%';

-- visualização das permissões

SHOW GRANTS FOR 'r_dba'@'%';
SHOW GRANTS FOR 'r_rh'@'%';
SHOW GRANTS FOR 'r_ti'@'%';
SHOW GRANTS FOR 'r_gerente'@'%';
SHOW GRANTS FOR 'r_supervisor'@'%';
SHOW GRANTS FOR 'r_vendedor'@'%';
SHOW GRANTS FOR 'r_chefe_estoque'@'%';
SHOW GRANTS FOR 'r_estoquista'@'%';
SHOW GRANTS FOR 'r_caixa'@'%';
O