# Continuidade do projeto Compras/MRP

## Gestão de usuários — 23/11/2026

A lista de `/usuarios` foi compactada e o cadastro/edição permite escolher usuário, administrador geral ou administrador de módulos. O administrador geral gerencia usuários; o administrador de módulo recebe acesso adicional apenas nos módulos selecionados, sem gestão de contas. As regras adicionais de administração foram aplicadas a Areia Amigos e às exclusões de cargas de cimento e solicitações de matéria-prima/manutenção; os demais módulos mantêm suas regras atuais. Diego continua protegido. As permissões são guardadas no cadastro de usuários do banco, sem migração de esquema.

Validação: testes específicos de usuários (política, interface e integração com banco simulado) aprovados. Suíte Node completa: 18 aprovações, 16 falhas e 4 testes PostgreSQL não executados; falhas da engine usam base local diferente da referência ou backup ausente e o teste de cimento rejeita os produtos da amostra. Os três testes Python não passaram pela ausência dos PDFs de referência. Nenhum dado operacional foi alterado. Alterações ainda não publicadas.

Aplicação local da Colafix. Executar node server.mjs, ou ABRIR-APLICACAO.cmd, porta 4173. Sem build e sem dependências npm. Python: scripts/requirements.txt.

- dist/app.js, engine.js, index.html, style.css: interface e regras MRP/estoque/dashboard.
- dist/imports.js e scripts/import_erp.py: importação diária CSV + dois PDFs, histórico por data, sem sobrescrever lote diferente no mesmo dia.
- dist/cement.js e cement-store.mjs: cargas a granel/ensacado, status e histórico, persistência separada em source-data/cement-loads.json.
- dist/data.json: dados reais, histórico e ajustes manuais de parâmetros. Não reconstruir pelos Excel apagando o histórico.
- source-data/: fontes e backups privados. Não publicar dados nem enviar ao GitHub sem autorização.
- docs/: regras extraídas do Power BI, importações e correção de 57 descrições multilinha de estoque.

Testes: node --test tests/*.test.mjs; python tests/import_daily_test.py. Testes usam fontes locais incluídas. Preservar dados de produção ao testar cadastros.

Parâmetros manuais cedem por campo a um arquivo posterior importado depois da edição; nulo não substitui, zero substitui. PDF: unir descrições multilinha; perfil preserva sequência e colunas da origem, valores com duas casas decimais. Dashboard abre resumido; cartão abre lista; item leva ao MRP filtrado na mesma data.

Último ajuste: histórico visual das cargas mostra somente eventos de status em ordem cronológica, com cores (Agendado amarelo, Carregado azul, Entregue verde, Cancelado vermelho). Novas cargas começam Agendado. Auditoria completa continua armazenada, sem apagar mudanças antigas.

O transporte entre PCs é uma cópia independente, não sincronização automática. Antes de definir compartilhamento, confirmar com usuário a forma de acesso e disponibilidade permitida pela empresa.

## Continuidade pelo GitHub

O usuário escolheu desenvolver alternadamente nos dois PCs pelo Codex usando GitHub. AGENTS.md define a rotina para a próxima tarefa: atualizar antes de trabalhar, preservar mudanças locais, registrar o estado e enviar commits ao encerrar. Remoto origin: https://github.com/PauloSaraivaCampos/analise_compras (privado). Confira sempre o envio antes de trocar de computador.

O Git transporta código e documentação, não os arquivos ignorados. Bases, ajustes e cargas continuam locais. A cópia completa já preparada permite levar o estado inicial para outro PC; alterações operacionais posteriores ainda exigem transferência separada ou futura base compartilhada. Não prometer sincronização desses dados por git pull.

Conexão GitHub autorizada para analise_compras. Código preparado para envio pela integração do Codex. Validado: 16 testes Node e 2 testes Python aprovados. Git HTTPS deste ambiente não conseguiu autenticar; usar integração quando necessário e manter histórico local alinhado ao remoto. Dados ignorados permanecem locais.


## Ajuste de inicialização sem base local

Corrigido em 24/09/2026: quando `dist/data.json` ainda não existe em um PC recém-clonado, a falha de carregamento não interrompe mais a navegação. A tela **Importações** e as áreas independentes continuam acessíveis para permitir carregar a base local. Dashboard, MRP, Estoque e Movimentações permanecem sem cálculo até existir uma base válida. A correção não cria, substitui nem apaga `data.json`, históricos, ajustes ou cargas locais.


## Programação semanal de cimento

Em 24/09/2026 a área de cimento ganhou uma visão **Programação semanal**, inspirada na planilha operacional `PROGRAMAÇÃO CIMENTO GRANEL.xlsx`. A agenda mostra segunda a sexta, quantidade de cargas por dia e cartões com fornecedor, pedido do sistema, pedido/contrato do fornecedor, NF, empresa, transportador, status e observações/avisos. A área **Todas as cargas** mantém cadastro, edição, filtros, status e histórico já existentes. Nenhum dado histórico foi importado automaticamente da planilha; a mudança é somente de interface e reaproveita `source-data/cement-loads.json`.

A programação semanal também possui navegação por semana (anterior, hoje e próxima), botão **+ Agendar carga** em cada dia útil que abre o cadastro com a data preenchida e não exibe o aviso da base Power BI nas telas de cimento, pois esse módulo é independente do MRP.

A agenda de cimento passou a separar visualmente as programações por empresa: **Cimento Colafix**, **Cimento Fixcol** e **Cimento Argamazza**. A empresa selecionada filtra tanto a programação semanal quanto a lista de cargas e é preenchida automaticamente ao iniciar um novo agendamento pelo dia. Os registros continuam na mesma persistência, preservando histórico e o campo `company`.

A pedido do usuário, a programação semanal de cimento a granel voltou a ser **uma agenda única**: Colafix, Fixcol e Argamazza aparecem juntas na mesma semana. Quando houver várias cargas no mesmo dia, os cartões ficam um abaixo do outro e cada cartão identifica claramente a empresa. A tela **Todas as cargas** continua permitindo filtrar por empresa. Isso altera apenas a visualização, sem mover ou apagar registros.

A agenda semanal única possui filtro rápido de empresa: **Todas / Colafix / Fixcol / Argamazza**. O padrão é Todas; selecionar uma empresa apenas filtra a visualização da semana, sem alterar, mover ou apagar os registros.

No cimento **a granel**, o cadastro passou a exigir **Quantidade do pedido** e **Descrição do cimento** (ex.: `32 t` e `CP II Z 40`). Os campos aparecem também nos cartões da programação semanal e na listagem de cargas. Foram adicionados somente ao granel; o ensacado mantém o fluxo anterior. Registros antigos sem esses campos continuam exibidos com `—` até serem editados.

## Cimento ensacado

Em 24/09/2026 o módulo **Cimento ensacado** passou a usar a mesma agenda semanal do granel, mas com os campos do controle operacional mostrado pelo usuário: **Data, Entrega/Empresa, Produto/Cimento, Quantidade em SC, Cidade, NF, OC, Freteiro/Transportador, OC Freteiro, Valor do frete, Status e Observações**. Na agenda, o cartão reproduz essa ordem de informações (CARGA/produto, entrega, quantidade, cidade, NF, OC, freteiro, OC freteiro e valor do frete). O filtro semanal por empresa e o histórico/status são mantidos. Campos novos são compatíveis com registros antigos, que podem permanecer vazios até edição.

Na conclusão desta etapa do **cimento ensacado**, os campos recorrentes foram convertidos em seleções conforme a planilha de referência: Produto/Cimento (`CPIV 50 KG`, `CPIV 25 KG`, `MP0026 - CPV 40 KG`, `MP0397 - CPIV 50 KG - PRODUÇÃO`), Cidade (`CACHOEIRINHA`, `PAROBÉ`, `NOVO HAMBURGO`, `PORTO ALEGRE`, `LAJEADO`, `TEUTONIA`, `MUÇUM`, `GRAVATAI`, `PROGRESSO`) e Freteiro (`CHAPELÃO`, `IVAN FREDERICO`). Revisar/expandir essas listas futuramente conforme surgirem novos cadastros.

O cimento ensacado agora aceita **1 a 4 produtos dentro da mesma carga/OC**, cada um com sua própria quantidade em sacos. O formulário possui **+ Adicionar produto** e remoção dos itens adicionais; a agenda semanal mostra todos os itens e o total de sacos. Para compatibilidade, registros antigos com apenas `bagProduct`/`bagQuantity` continuam sendo lidos como um pedido de um item. Os novos itens são persistidos em `bagItemsJson` e os campos legados recebem o primeiro item.

## Diesel

Em 24/09/2026 foi criada uma aba **Diesel**, separada dos módulos de cimento, usando a mesma lógica visual de programação semanal (segunda a sexta), navegação entre semanas, cadastro rápido pelo dia, filtros por empresa e acompanhamento em lista. Os campos foram baseados na planilha apresentada: **Data, Empresa, Combustível, Litros, Condição de pagamento, Preço por litro, NF, OC, Status e Observações**. Inicialmente o combustível vem como **DIESEL S500**, a empresa padrão como **Argamazza** e o pagamento como **boleto 5/10/15/20/25/30 dd**, todos editáveis/selecionáveis conforme o campo. Os dados ficam separados em `source-data/diesel-loads.json`, com backup antes de cada gravação e histórico por registro; não se misturam com `cement-loads.json`.

## Prazos de entrega

Em 24/09/2026 foi criada a aba **Prazos de entrega** para controle manual dos pedidos de compra. Campos: Código, Produto, Pedido de compra, Contato, Fornecedor, Status, Data de entrega prevista, Quantidade, Frete, UN, Nova data e Observação. A data original é preservada; reprogramações usam **Nova data** e todas as edições ficam no histórico do registro. A tela possui indicadores de atrasados, próximos 7 dias, aguardando entrega e entregues, além de filtros por fornecedor, status e busca. A tabela destaca atrasados em vermelho, próximos 7 dias em amarelo e entregues em verde. Persistência independente em `source-data/delivery-deadlines.json`, com backup antes de cada gravação; não alterar dados do MRP/ERP.


### Carga inicial dos prazos

Em 24/09/2026 o controle de Prazos de entrega recebeu uma carga inicial baseada nas linhas pendentes da planilha fornecida pelo usuário. Os registros iniciais ficam em dist/delivery-deadlines-initial.json e são mesclados com a persistência local sem sobrescrever registros locais com o mesmo ID. Linhas já entregues não fazem parte da carga inicial. Valores da coluna Nova data que não eram datas futuras coerentes foram preservados como observação para revisão, sem alterar a data efetiva do pedido.


### Correção do saldo FOCCO de 24/09/2026

O relatório REST0331.pdf revelou que o parser de saldos aceitava apenas as unidades KG, UN, SC, MT e PC. Quando encontrou AB0010 com unidade CX, a linha do item não era reconhecida e os almoxarifados desse item eram associados indevidamente ao item anterior AB0009, gerando o falso erro `Almoxarifado duplicado: AB0009`. O parser foi ampliado para as unidades observadas no relatório (incluindo CX, FD, L, TON, PCT, RL, BD e PAR) e a descrição passou a usar correspondência gulosa para não confundir palavras da descrição com a unidade. Validação direta no REST0331.pdf: 991 itens de saldo reconhecidos, nenhum item sem almoxarifado, nenhum almoxarifado duplicado e todos os 991 saldos reconciliados com a soma dos almoxarifados. O histórico não foi alterado por essa correção; ela atua somente na leitura de novos lotes.


### Primeira carga diária em computador novo

Em 24/09/2026 o fluxo de Importações foi ajustado para o uso operacional definido pelo usuário: todos os dias são enviados três relatórios do ERP (necessidades CSV, perfil PDF e saldos PDF). Se `dist/data.json` ainda não existir, **Conferir arquivos** não falha mais por ENOENT e **Salvar lote** cria a base local inicial diretamente a partir do primeiro lote válido. Os lotes seguintes acrescentam novas datas ao histórico, mantendo as anteriores e sem permitir substituição silenciosa de um lote diferente na mesma data. A criação inicial não inventa dados históricos de Excel: estruturas sem fonte no lote diário começam vazias e passam a ser preenchidas conforme os relatórios disponíveis.


### Entregas parciais e reprogramação dos prazos

Em 25/09/2026 a aba **Prazos de entrega** foi ampliada para o controle operacional: o código do item ganhou largura mínima para não ser truncado; cada pedido passa a mostrar **quantidade pedida, quantidade já entregue e saldo pendente**. O botão **Entrega parcial** registra a quantidade recebida sem finalizar o pedido; enquanto houver saldo, o pedido permanece em `Aguardando entrega` e aparece visualmente como **Parcial**. **Entregar saldo** conclui o restante e muda para `Entregue`. Os eventos de recebimento são guardados em `deliveryEventsJson` e a quantidade acumulada em `deliveredQuantity`, preservando compatibilidade com registros antigos.

A coluna **Nova data** agora é editável diretamente na tabela. Salvar uma nova data preserva a data original e passa a usar a reprogramada para atraso/próxima semana; limpar a nova data volta a considerar a data original. Foi adicionado KPI/filtro de **Parciais**. Entregues continuam no fim da lista, em ordem de data.


### Cadastro de pedidos comprados

Em 25/09/2026 a aba **Prazos de entrega** ganhou o cadastro manual **+ Adicionar pedido comprado**. O cabeçalho do pedido registra pedido de compra, contato/comprador, fornecedor, entrega prevista, frete e observação. Um mesmo pedido aceita vários itens; cada item possui código, produto, quantidade e unidade e é salvo como registro independente para permitir acompanhamento individual de entrega parcial, saldo, entrega final e reprogramação. Novos itens entram como **Aguardando entrega** e usam a persistência existente em `source-data/delivery-deadlines.json`, sem alterar a base importada do MRP.


### Dashboard considera pedidos comprados pendentes

Em 25/09/2026 o Dashboard passou a cruzar **Itens de compra em situação crítica** com a aba **Prazos de entrega**. Para o mesmo código e unidade, pedidos em `Aguardando entrega` têm apenas o saldo ainda não recebido considerado. Se esse saldo comprado for suficiente para cobrir a necessidade calculada até o estoque de segurança, o item deixa de aparecer como compra crítica/urgente no Dashboard. Entregues e cancelados não entram como pendência; entregas parciais consideram somente o saldo restante. O MRP de origem continua preservado e o cruzamento afeta a priorização visual do Dashboard.


### Motor operacional de compra com Prazos de entrega

Em 25/09/2026 o MRP passou a tratar **Prazos de entrega** como fonte dos itens já comprados e aguardando chegada. O novo plano por item cruza código e unidade, usa somente saldo pendente de entregas parciais e respeita a data reprogramada quando houver. O motor diferencia **Comprar**, **Já comprado**, **Antecipar entrega**, **Comprar complemento** e **Antecipar + comprar complemento**.

A data recomendada de antecipação é o limite calculado para o saldo do Almox. 1 alcançar o estoque de segurança. A quantidade de reposição protege estoque de segurança + consumo durante lead time e tempo de segurança, abatendo pedidos pendentes e aplicando lote mínimo/múltiplo. A taxa de consumo usada na regra operacional é a maior entre a projeção diária OFA/OFP do snapshot e a média mensal/30, evitando somar as duas referências e duplicar consumo.

Também foi corrigida a data de início de compra para nunca sugerir uma data futura quando, pela segurança + lead time + buffer, a compra já deveria ter sido iniciada. O Dashboard só oculta um alerta como já comprado quando a quantidade pendente é suficiente **e chega a tempo**; pedido tardio permanece como prioridade de antecipação e pedido insuficiente permanece como necessidade de complemento.

Teste sintético adicionado em `tests/purchase-plan.test.mjs` cobrindo MP0214-like: compra com múltiplo de lote, pedido suficiente atrasado, pedido atrasado insuficiente e pedido suficiente no prazo. Os testes foram adicionados ao repositório, mas não foram executados por esta integração GitHub; executar `node --test tests/*.test.mjs` no PC antes da validação operacional.

### Status direto no card semanal de cimento

Em 25/09/2026 o selo de status dos cards da programação semanal passou a ser editável no próprio card. O usuário pode trocar diretamente entre **Agendado**, **Carregado**, **Descarregado** e **Cancelado**, sem abrir o formulário completo. A alteração usa a mesma API de cargas, preserva versionamento e histórico. Registros legados com status `Entregue` continuam com estilo de concluído, mas as novas opções operacionais usam `Descarregado`.


### Compras de manutenção

Em 25/09/2026 foi iniciado o módulo independente **Compras Manutenção** para centralizar solicitações que chegam por OC, WhatsApp ou outro meio. A persistência fica em `source-data/maintenance-orders.json`, com backup antes de cada gravação, numeração automática `MAN-0001` etc., versionamento e histórico de alterações. O módulo não altera dados do MRP/ERP.

A primeira interface operacional permite cadastrar material ou serviço, origem, solicitante, responsável pela compra, OC, prioridade, equipamento/setor, quantidade/UM, data necessária, status, fornecedor escolhido, pedido no sistema, entrega prometida e observações. O fluxo contempla Solicitado, Em cotação, Aguardando aprovação, Pedido emitido, Aguardando entrega, Recebido/Concluído, Cancelado e Duplicado. A tela possui indicadores de abertos, em cotação, aguardando entrega e urgentes, busca geral e edição clicando na linha. Durante a digitação da descrição, solicitações abertas com termos semelhantes são exibidas como possível duplicidade para reduzir compras repetidas entre compradores.

A estrutura de dados já reserva `quotesJson` para a próxima evolução de comparação estruturada de cotações por fornecedor. Validação automatizada deste novo módulo ainda deve ser adicionada/executada localmente antes do uso operacional.


### Kanban de manutenção

Em 25/09/2026 a visualização principal de **Compras Manutenção** foi transformada em um quadro Kanban/post-it, mantendo a lista como visualização alternativa. As colunas representam Solicitado, Em cotação, Aguardando aprovação, Pedido emitido, Aguardando entrega e Concluído/Cancelado. Cada card mostra número, descrição, solicitante, comprador responsável, origem/OC, prazo necessário, quantidade, equipamento, fornecedor e pedido. O status pode ser alterado diretamente no card e o registro muda de coluna após a gravação. Foram adicionados filtros de status e origem, busca geral e seis indicadores operacionais no topo. O formulário e o aviso de possível duplicidade continuam disponíveis ao clicar no card ou criar nova solicitação.


### Dados comerciais da manutenção

Em 25/09/2026 o cadastro de manutenção passou a registrar, sem alterar os registros existentes, valor total, condição de pagamento, data do pedido e data prevista de execução do serviço. Estes dados ficam no bloco comercial reservado em `quotesJson`, preservando compatibilidade com o arquivo local já existente. Valor e condição de pagamento aparecem no post-it. Solicitações em `Aguardando entrega` sem `promisedDate` recebem alerta visual de prazo não informado. A evolução seguinte continua sendo transformar `quotesJson` em comparação estruturada de múltiplos fornecedores/cotações.


## Dashboard operacional

Em 26/09/2026 o Dashboard inicial foi redesenhado no estilo visual aprovado pelo usuário: cartões coloridos, atalhos para todas as áreas operacionais e painéis resumidos clicáveis. A tela usa somente dados já disponíveis na aplicação: MRP/estoque, pedidos da semana, alertas, Prazos de entrega e acessos aos módulos de Cimento, Diesel, Movimentações, Importações e Compras Manutenção. Os detalhes de alertas continuam abrindo sem remover a navegação para o MRP. Não foram inventados dados para módulos que ainda não expõem resumo consolidado ao app principal; nesses casos o cartão funciona como acesso rápido.


### Dólar, diesel e clima no Dashboard

Em 26/09/2026 o Dashboard passou a carregar um resumo externo com cotação USD/BRL e previsão de 7 dias para Cachoeirinha/RS. A previsão usa Open-Meteo e é exibida com máxima, mínima, probabilidade de precipitação e ícone por dia. O bloco de Diesel S500 usa o último preço válido já registrado na própria aba Diesel, evitando inventar uma cotação externa diária. Se uma fonte externa falhar, o Dashboard mostra indisponibilidade sem impedir o restante da aplicação. A rota local é GET `/api/external-summary`.


### Recálculo após alterações manuais

Em 26/09/2026 foi adicionado recálculo do planejamento quando um pedido em Prazos de entrega é criado ou alterado. Após a gravação, o módulo emite um evento local e `app.js` recarrega os pedidos em aberto, fazendo MRP, cobertura, necessidade complementar e Dashboard usarem imediatamente os novos valores. O Dashboard também ganhou o botão `Recalcular planejamento`, que força a recarga dos pedidos e a renderização dos cálculos sem alterar os dados persistidos. Quantidade de compra pendente continua separada do saldo físico de estoque: alterar um pedido não simula recebimento no almoxarifado.


### Manutenção alinhada ao layout aprovado

Em 27/09/2026 a interface de Compras Manutenção foi redesenhada conforme o mockup aprovado, sem alterar ou recriar `source-data/maintenance-orders.json`. O Kanban ganhou KPIs coloridos, cards compactos, alertas de prazo e ações funcionais de visualizar, editar, compartilhar por WhatsApp e avançar etapa. A visualização detalhada mostra o fluxo da solicitação, dados gerais, cotações e histórico. Foi habilitado cadastro de múltiplas cotações dentro de `quotesJson` com `kind: "quote"`, preservando o bloco comercial legado `kind: "commercial"` e os registros existentes. A visualização em lista continua disponível. Não há exclusão automática de solicitações.


### Importação de pedido PDF em Prazos de entrega

Em 28/09/2026 a aba **Prazos de entrega** ganhou importação de pedido de compra em PDF no formato FoccoERP RPDC0250. O fluxo lê o PDF localmente pelo servidor da aplicação, extrai número do pedido, comprador/contato, fornecedor, frete, condição de pagamento e os itens (código, descrição, quantidade, unidade e data de entrega). A tela preenche uma prévia editável antes de salvar; nada é gravado automaticamente ao selecionar o PDF. Cada item passa a aceitar sua própria data de entrega, usando a data geral como fallback para cadastro manual. O parser inicial foi modelado pelo pedido 7429/Nova Chamfer fornecido pelo usuário. Se o cabeçalho e os itens trouxerem datas divergentes, o importador preserva a data de cada item e exibe aviso para conferência. PDFs importados para leitura ficam na área local ignorada `source-data/imports/purchase-orders`; não enviar dados operacionais ao Git.


## Cotações de Matéria Prima
- Nova aba `#mpquotes`, separada de Compras Manutenção.
- Registros usam a mesma persistência segura de manutenção com `category: MP`; registros antigos sem categoria continuam na Manutenção e não são migrados.
- Fluxo: Solicitado, Em cotação, Aguardando aprovação, Pedido emitido, Aguardando entrega, Recebido/Concluído e Cancelado.
- Cadastro contém empresa, solicitante, comprador, código do material, quantidade/UN, necessidade e observações.
- Cada solicitação aceita múltiplas cotações com fornecedor, valor, prazo de entrega, condição de pagamento e observação; permite editar e excluir.
- Análise compara preço 40%, entrega 30% e pagamento 30%, valorizando pagamentos com prazos maiores/parcelados e penalizando à vista.
- Dados operacionais continuam em `source-data/maintenance-orders.json`; nunca apagar/recriar para testes.


## Relatórios operacionais
Em 01/10/2026 foi criado `dist/reports.js` com painel padronizado de relatório para Diesel, Cimento a granel, Cimento ensacado, Prazos de entrega, Cotações de MP e Compras Manutenção. Cada módulo possui **Imprimir relatório** (A4 horizontal, sem menu da aplicação) e **Baixar Excel** (arquivo .xls com dados em colunas). A primeira versão usa os registros e filtros visíveis na própria tela, sem alterar dados operacionais. Ajustar posteriormente colunas/resumos específicos de cada módulo conforme validação do usuário.


## Migração web — 05/10/2026

A migração para web está sendo desenvolvida exclusivamente na branch `web-migration`; a branch `main` permanece como versão operacional local. Foi criado um projeto privado no Railway com PostgreSQL, mas os dados operacionais ainda não foram migrados e a aplicação não deve ser publicada para uso externo antes de autenticação e persistência online estarem prontas.

O servidor passou a aceitar `PORT` e `HOST` por ambiente. Localmente, sem variáveis de nuvem, continua em `127.0.0.1:4173` com as mesmas restrições de Host/Origin. Em ambiente Railway, usa `0.0.0.0` e a porta fornecida pela plataforma. `APP_ORIGIN` será usada para restringir a origem pública quando o domínio definitivo for configurado. Não colocar dados de `dist/data.json` ou `source-data/` no Git.

Regra operacional de estoque confirmada pelo usuário: análises de compras/MRP devem considerar exclusivamente o saldo do **Almoxarifado 1 (MATERIA PRIMA)** como disponível. Almoxarifado 2 representa material já em produção e não deve ser somado ao saldo disponível para compras.


### Persistência PostgreSQL operacional — 05/10/2026

Na branch `web-migration`, os módulos Cimento, Diesel, Prazos de entrega e Compras Manutenção/Cotações de MP passam a usar PostgreSQL quando `DATABASE_URL` estiver configurada. Sem essa variável, o comportamento local permanece nos JSON privados existentes, preservando a versão operacional.

A tabela `app_documents` guarda documentos JSONB versionados por chave nesta primeira etapa, reduzindo o risco de alterar o formato consumido pela interface durante a migração. O comando `npm run db:migrate-operational` copia os quatro arquivos operacionais locais para o banco somente quando a respectiva chave ainda não existe; dados já existentes no PostgreSQL nunca são sobrescritos pelo migrador. Não adicionar `source-data/` nem `dist/data.json` ao Git.

O MRP principal, snapshots ERP, ajustes de parâmetros e fluxo de importação diária ainda permanecem em `dist/data.json` nesta etapa e devem ser migrados separadamente antes do corte definitivo para web. A aplicação pública também continua sem autenticação e não deve ser liberada externamente até essa proteção estar implementada.


## Migração web segura (05/10/2026)

A branch `web-migration` passou a proteger o serviço Railway com autenticação HTTP Basic definida somente por variáveis `APP_USER` e `APP_PASSWORD`. Em Railway, sem essas duas variáveis o serviço fica bloqueado (exceto `/api/health`), evitando publicar dados operacionais por engano.

Foi criada a página temporária `/migration`, habilitada para gravação somente quando `ALLOW_DATA_MIGRATION=true`. Ela recebe os cinco documentos locais principais (base ERP `dist/data.json`, cimento, diesel, prazos e manutenção/MP) e grava no PostgreSQL em `app_documents` somente quando a chave ainda não existe; documentos remotos existentes são preservados e nunca sobrescritos. Após a carga inicial, definir `ALLOW_DATA_MIGRATION=false` ou remover a variável.

Quando existe `main-data` no PostgreSQL, GET `/data.json` passa a servi-lo; sem documento remoto, o comportamento local continua usando `dist/data.json`. Ainda falta migrar as rotas que alteram a base principal (parâmetros e importação ERP) para persistirem `main-data` no PostgreSQL antes do corte operacional definitivo. Não usar a web para novas importações/edições da base principal até essa etapa ser concluída.


## Persistência web após carga inicial (05/10/2026)

Na branch `web-migration`, cimento (inclusive pedido mensal), diesel, prazos e manutenção/MP usam PostgreSQL quando `DATABASE_URL` está disponível. Foi corrigido um ponto em `saveLoad` que ainda gravava carga de cimento no filesystem efêmero mesmo com banco habilitado.

A base principal `main-data` também passou a receber os ajustes manuais de parâmetros diretamente no PostgreSQL. O fluxo diário de Importações materializa temporariamente a versão atual de `main-data` em `dist/data.json` para manter compatibilidade com o parser Python, preserva as regras de duplicidade/conflito e, após um commit válido, grava a base resultante de volta em `main-data`. O arquivo no Railway é apenas temporário; a fonte persistente web é PostgreSQL.

A página `/migration` é somente para carga inicial. Depois de confirmar os módulos e a base principal, remover ou definir `ALLOW_DATA_MIGRATION=false`. Manter `APP_USER`, `APP_PASSWORD`, `APP_ORIGIN` e `DATABASE_URL` no serviço Railway. Ainda validar no ambiente Railway a disponibilidade do Python + pypdf antes de considerar a importação diária ERP pronta para produção.


## Runtime Railway para importação ERP (05/10/2026)

Foi adicionado `Dockerfile` para o deploy web instalar Node 20, Python 3 e as dependências de `scripts/requirements.txt` (incluindo pypdf). No container, `MRP_PYTHON=python3`. A rota autenticada `GET /api/import/runtime` executa um diagnóstico sem tocar nos dados e informa se Python+pypdf estão disponíveis. `/api/health` continua público e não expõe segredos, apenas versão e presença de configuração do banco.

Antes do primeiro lote ERP real no Railway: confirmar deploy do Dockerfile, abrir `/api/import/runtime` autenticado e exigir `ok:true`. Depois testar primeiro somente **Conferir arquivos** (preview), que não altera `main-data`; validar data/contagens. Só então usar **Salvar lote no histórico**. O commit da importação grava o resultado em PostgreSQL somente após o parser terminar com sucesso. A regra operacional permanece: compras/MRP usam exclusivamente Almoxarifado 1; o parser mantém Almox. 2 e demais apenas para reconciliação/conferência.


## Backup completo baixável (05/10/2026)

A versão web possui agora o link **Baixar backup** no menu lateral. A rota autenticada `GET /api/backup` gera no momento do clique um JSON com nome `backup-colafix-AAAA-MM-DD.json`, contendo os documentos persistentes `main-data`, cimento, diesel, prazos de entrega e manutenção/MP. O download é somente leitura: não altera o PostgreSQL nem os registros operacionais. O arquivo inclui formato, versão e data/hora de geração para futura validação/restauração. Não existe restauração automática nesta etapa; ela deve ser implementada separadamente com validação e confirmação explícita para evitar sobrescrita acidental da produção.


### Pedido FoccoERP RPDC0250 com tabela extraída por colunas (06/10/2026)

O pedido 7459 da MC Química revelou uma segunda forma de extração de texto do mesmo relatório RPDC0250: o PDF visualmente contém três linhas de itens, mas o pypdf pode devolver códigos, descrições, unidades, quantidades e datas em blocos de colunas, em vez de uma linha textual completa por item. O importador de pedidos foi ampliado com fallback para reconstruir os itens mantendo a ordem das colunas. O padrão anterior continua sendo tentado primeiro. Exemplo validado visualmente no arquivo do usuário: MP0029 / ADITIVO INCORPORADOR DE AR / 25,000 KG; KOLAFLUX 540P / ADITIVO POLICARBOXILATO / 400,000 KG; MP0400 / ADITIVO KOLACEL 70 M / 4.300,000 KG, todos com entrega 09/10/2026. A alteração não modifica pedidos já persistidos.


## Auditoria para uso simultâneo (06/10/2026)

Iniciada a proteção para uso por mais de uma pessoa na versão web. O PostgreSQL cria a tabela `app_audit`, separada dos documentos operacionais, e registra usuário autenticado, data/hora, ação, módulo/documento e detalhes identificadores das gravações. Nesta primeira etapa são auditadas gravações de cimento, pedido mensal de cimento, diesel, prazos de entrega, manutenção/MP, alterações manuais de parâmetros e novas importações ERP. A rota autenticada somente leitura `GET /api/audit` retorna as 300 entradas mais recentes. Nenhum dado operacional existente é alterado pela criação da auditoria.

Pendência importante: o login atual continua sendo HTTP Basic com um único `APP_USER/APP_PASSWORD`; portanto, enquanto os dois operadores usarem a mesma credencial, a auditoria registrará o mesmo nome. A próxima etapa deve criar autenticação individual (Paulo administrador + segundo operador), permissões por função e controle otimista de versão para impedir sobrescrita silenciosa quando duas pessoas editarem o mesmo registro simultaneamente. Não criar credenciais fictícias nem gravar senhas no Git.


### Acessos individuais — Paulo e Alisson (06/10/2026)

A autenticação web passou a aceitar dois usuários sem gravar senhas no Git. O acesso já existente por `APP_USER/APP_PASSWORD` representa **Paulo**, função `admin`. O segundo acesso usa `ALISSON_USER` (padrão `alisson`) e a senha obrigatória `ALISSON_PASSWORD`, função `operator`. A rota autenticada `GET /api/me` permite conferir nome e função do usuário atual. Auditoria (`/api/audit`), backup completo e migração ficam restritos ao administrador; o operador continua podendo usar os módulos operacionais. A auditoria grava os nomes **Paulo** e **Alisson Santos** conforme a credencial utilizada.

Para ativar o acesso do Alisson no Railway, definir somente no ambiente `ALISSON_PASSWORD` e, se desejado outro login, `ALISSON_USER`. Nunca colocar a senha no repositório ou documentação. Para testar corretamente, usar navegadores/perfis separados, pois HTTP Basic pode manter a credencial em cache.

Pendência: ainda implementar bloqueio otimista por versão para impedir sobrescrita silenciosa quando dois usuários editarem o mesmo documento/registro ao mesmo tempo. A auditoria identifica as alterações, mas sozinha não elimina corrida de gravação.


### Tela de login e logout (06/10/2026)

Substituído o fluxo normal de autenticação do navegador por uma tela própria em `/login`. O usuário informa login e senha e recebe um cookie de sessão `HttpOnly; Secure; SameSite=Strict` com duração máxima de 12 horas. A senha continua somente nas variáveis do Railway; não é gravada no navegador pelo aplicativo, no PostgreSQL ou no Git. O menu lateral ganhou **Sair**, que invalida a sessão no processo atual, limpa o cookie e volta para a tela de login. `/api/me` identifica Paulo/admin ou Alisson Santos/operator para o Dashboard e auditoria.

Compatibilidade temporária: HTTP Basic ainda é aceito no backend para não interromper uma sessão antiga durante o deploy. O fluxo recomendado é usar **Sair** e entrar pela nova tela. Depois da validação dos dois usuários, remover o fallback Basic para eliminar o cache de credenciais do navegador. As sessões atuais ficam em memória do processo Railway e, portanto, um redeploy exige novo login; isso é aceitável nesta etapa e evita persistir tokens sensíveis.


### Correção do logout (06/10/2026)

Removido o fallback de autenticação HTTP Basic do fluxo protegido. Ele fazia o navegador reenviar automaticamente a credencial antiga mesmo depois de `/logout` apagar a nova sessão, causando retorno imediato ao Dashboard. A partir deste ajuste, somente o cookie de sessão criado pela tela `/login` autentica o ambiente Railway. O botão **Sair** passa a encerrar a sessão e permanecer na tela de login. As credenciais continuam validadas contra as variáveis do Railway no POST de login.


### Tela administrativa de Auditoria (06/10/2026)

Criada a aba **🛡️ Auditoria** no menu lateral, visível somente quando `/api/me` identifica o usuário como `admin` (Paulo). A tela consome a rota protegida `GET /api/audit`, lista data/hora, usuário, módulo, ação e detalhes identificadores, e permite filtrar por usuário, módulo e busca livre. O link de **Baixar backup** também passou a ficar visível somente ao administrador. Alisson/operator não vê esses atalhos e, mesmo tentando acessar `#auditoria`, é redirecionado ao Dashboard; a API de auditoria já retorna 403 para operador.


### Preços e comparativo do cimento ensacado (06/10/2026)

No módulo **Cimento ensacado**, ao lado de **Programação semanal** e **Todas as cargas**, foi criada a aba **📊 Preços e comparativo**. Ela permanece dentro do próprio módulo e reúne três blocos: preço vigente do cimento Pozosul, comparativo de frete por cliente e preço final por cliente. Os dados ficam em `bagPrices` dentro do documento `cement` no PostgreSQL e não alteram as cargas existentes. Bases antigas que ainda não possuem `bagPrices` recebem a estrutura padrão sem apagar `loads` ou `monthlyOrders`. A tela calcula média/menor/maior preço atual, permite alterar o período base e incluir, editar ou excluir registros dos três blocos. A gravação usa `POST /api/cement-bag-prices` e entra na auditoria como `cement-bag-prices`.


## Cadastro de produtos do cimento ensacado — 07/10/2026
A lista de produtos usada no agendamento do cimento ensacado passou a ser persistida no documento `cement` do PostgreSQL (`bagProducts`). Foi incluído `63360 - CPV 40KG` como produto padrão adicional. Na própria área **Produtos do pedido**, o botão **Gerenciar produtos** permite ao usuário adicionar, renomear ou remover opções da lista sem alterar o código. As cargas históricas continuam preservando o texto do produto salvo em cada agendamento.


### Edição em linha do comparativo de cimento — 07/10/2026
Na aba **Cimento ensacado > Preços e comparativo**, inclusão e edição deixaram de usar prompts sucessivos. Ao clicar em **+ Produto/preço**, **+ Frete por cliente**, **+ Preço por cliente** ou no lápis de uma linha, a própria linha da tabela vira campos editáveis, no estilo planilha/Excel. O usuário preenche todas as colunas de uma vez e confirma em 💾 ou cancela em ✖️. A persistência continua usando `/api/cement-bag-prices` e PostgreSQL, preservando a auditoria existente.


### Ajuste do importador de pedidos em 07/10/2026
O leitor RPDC0250 passou a aceitar também linhas em que quantidade e unidade são extraídas juntas pelo PDF, preservando compatibilidade com os formatos anteriores.

### Verificação da cópia PostgreSQL no EasyPanel — 23/11/2026

Após migração com revisões de branches distintas, a cópia do banco apresentou erro de `ON CONFLICT` ao salvar cimento. Na comparação com `database.mjs` da branch `web-migration` (commit `d2155d5`), constatou-se ausência de chave primária em `app_documents`; ela apareceu no banco entre a inspeção e a tentativa de ajuste, sem autoria identificada. Com autorização do usuário, que confirmou existir backup, foram restaurados no banco as chaves primárias de `app_audit.id` e `supplier_catalog_files.contact_id`, os valores padrão esperados em `app_documents.version/updated_at`, `app_audit.created_at/detail` e `supplier_catalog_files.updated_at`, e a sequência de auditoria foi alinhada ao maior ID existente.

Validação somente por consultas de estrutura e contagens: as três chaves primárias e os valores padrão estão presentes; a sequência ficou em 2002, e permaneceram 19 documentos, 2.002 eventos de auditoria e 4 catálogos. Não foram criados registros de teste nem alterados registros existentes. Pendências: confirmar pelo sistema o salvamento de cimento e o registro de auditoria; testar catálogos com dados apropriados; identificar a revisão efetivamente implantada e reconciliar com a branch correta. As tabelas relacionais de cimento, diesel, prazos e manutenção estavam vazias, enquanto os documentos operacionais existiam em `app_documents`; não migrar ou apagar dados sem análise. Credencial do banco foi exposta na conversa: providenciar sua troca e atualização da configuração do serviço.

### Base principal local — 23/11/2026

A pedido do usuário, o documento `main-data` da hospedagem foi copiado em leitura para `dist/data.json`, que não existia neste computador, usando criação exclusiva para evitar sobrescrita. A cópia indica data preferencial 17/11/2026 e contém 15 datas para MRP e estoque segundo o motor; o servidor local respondeu HTTP 200 para `/data.json`. Ela é independente da hospedagem e permanece fora do Git. Os demais documentos operacionais não foram copiados, e alterações locais não sincronizam automaticamente com a base online.

### Análise de dados e migração relacional — 23/11/2026

Foi documentado o inventário de `data.json`, a persistência atual, as regras, riscos e etapas propostas em `docs/ANALISE-DADOS-MRP-POSTGRESQL.md`. A cópia local correspondia semanticamente ao `main-data` online na versão 13 durante a inspeção. A base já é persistida como JSONB no PostgreSQL quando configurado, mas a importação usa arquivo intermediário e ainda não há modelo relacional para o MRP. A análise foi somente de leitura; não houve migração ou alteração no banco. Pendências: confirmar revisão implantada, preparar e testar modelo/migração em ambiente isolado, reconciliar dados e resultados e definir corte autorizado em produção.

### Branch de migração — trabalho em andamento

Criada a branch `migracao-mrp-postgresql` a partir de `web-migration`. Em desenvolvimento: a aplicação do lote ERP foi separada da leitura/gravação de arquivos; no caminho com PostgreSQL, prévia lê `main-data` diretamente e confirmação passa o documento ao Python em memória, sob transação e bloqueio compartilhado, revalidando data/hashes. Edições de parâmetros e importações usam a mesma proteção, com auditoria na transação. O modo local legado continua usando arquivo; os próprios CSV/PDF ainda são armazenados localmente. Os dados continuam em documento JSONB: a estrutura relacional e migração ainda não foram implementadas. O usuário solicitou integrar à `web-migration` para continuar nela; não considerar o fluxo concluído ou publicar automaticamente. Permanecem pendentes a validação com PDFs reais, coexistência de versões e armazenamento durável dos arquivos originais.

Validação parcial: testes sintéticos do importador em memória e testes simulados da transação passaram, assim como quatro testes de plano de compra; verificações sintáticas Node e `git diff --check` passaram. PostgreSQL real, concorrência entre processos e importação com PDFs reais não foram testados: não há PostgreSQL isolado nem relatórios de referência neste computador. `tests/import_daily_test.py` falhou por fontes ausentes; `tests/engine.test.mjs` falhou com a base local diferente da referência histórica e inclui falhas em testes sintéticos; `tests/cement.test.mjs` falhou na validação de produtos. Essas falhas precisam ser investigadas antes do merge. Não houve alterações no banco de produção durante o desenvolvimento.

### Teste local conectado ao banco da nuvem

Por solicitação do usuário, foi iniciada uma instância local na porta 4174 apontando para o PostgreSQL da hospedagem, limitada a `127.0.0.1`. A configuração vale apenas para esse processo; gravar pela interface nessa instância altera dados reais da nuvem. Testes PostgreSQL com tabelas temporárias verificaram atualização, duplicidade e rollback sem gravar documentos operacionais. A API local confirmou conexão e leitura de `main-data`, cimento, diesel, prazos e manutenção. O teste não comprova importação real, concorrência entre instâncias ou independência de outros arquivos; o modelo relacional e a migração seguem pendentes. Não armazenar credenciais no repositório. A instância em 4173, se estiver ativa, tem configuração independente.

### Revisão estrutural e identificação da base

O rótulo do Dashboard foi alterado para **BASE DE DADOS**. A revisão por leitura confirmou as chaves primárias de documentos, auditoria e catálogos e a sequência de auditoria alinhada. Testes em tabelas temporárias PostgreSQL passaram para gravação, rollback e bloqueio entre duas conexões; testes sintéticos Node/Python também passaram. Permanecem as falhas e limitações de testes registradas acima e a necessidade de homologar um lote real. A instância PostgreSQL consultada informa TLS desativado; verificar configuração segura de transporte e trocar a credencial anteriormente exposta. Outros documentos continuam sujeitos a sobrescrita concorrente e carecem de revisão transacional; não pressupor que o bloqueio de `main-data` os proteja.

### Proteção de acesso no EasyPanel — 23/11/2026

Confirmado que a versão em nuvem retornava usuário `local`/administrador sem sessão: o bypass dependia somente da ausência de `RAILWAY_ENVIRONMENT`. Preparada correção no código para exigir sessão quando o servidor escuta fora do loopback, usa origem pública, está no Railway ou recebe cabeçalhos de proxy. O acesso local automático permanece apenas no servidor de loopback com origem local e sem sinais de proxy. Testes locais verificaram o bloqueio de HTML, API e base sem sessão, login válido/inválido e logout; não usam banco de produção. A correção ainda precisa ser instalada na hospedagem e validada sem sessão; antes disso, o serviço continua exposto. Confirmar que as credenciais já existentes (`APP_USER`/`APP_PASSWORD` ou usuários gerenciados) estão configuradas, sem registrar senhas aqui.

### Desempenho no carregamento da base — 23/11/2026

Na conexão local com o PostgreSQL da nuvem, a leitura integral de `main-data` levou aproximadamente 7–10 s e transferiu cerca de 5,9 MB; o cálculo do Dashboard levou cerca de 17 ms. A leitura agora mantém cópia em memória por processo, consultando `xmin` no banco a cada pedido e recarregando o documento quando a linha muda, inclusive se a versão numérica não for incrementada. A inicialização das tabelas é compartilhada e executada uma vez por processo, com nova tentativa após falha. A resposta `/data.json` proveniente do banco aceita gzip sem cache no navegador.

Teste com a conexão real: a primeira leitura levou 7,2 s e as duas seguintes 131 e 118 ms; a resposta comprimida teve cerca de 475 KB. São medidas desse ambiente, sem garantia de tempos equivalentes na nuvem. Testes sintéticos e testes PostgreSQL com tabelas temporárias verificaram atualização, remoção/recriação, falhas, concorrência de carregamento e compressão; não alteraram dados operacionais. A primeira leitura ainda depende da transferência integral do banco; a migração relacional continua pendente. A alteração ainda depende de commit/push e instalação autorizados para atingir a hospedagem.

### Gestão administrativa de usuários — 23/11/2026

A área `/usuarios` permite ao administrador criar, editar, bloquear, excluir e definir senhas, com seleção de Matéria-prima, Insumos/EPIs, Manutenção, Diesel, Areia Amigos, Cimento a granel, Cimento ensacado e Agenda de Fornecedores. A permissão adicional de administração do Areia Amigos exige acesso ao módulo. O controle também é aplicado nas APIs, inclusive com separação das coleções compartilhadas de cimento e de manutenção/cotações MP; esconder menus não é a proteção principal. Contas gerenciadas continuam no documento `app-users` do PostgreSQL, com senha em hash e alterações/auditoria na mesma transação. Alterar senha, situação ou módulos invalida sessões existentes.

O usuário escolheu que um administrador atual crie `diego` e defina sua senha pela tela, sem senha inventada: a conta Diego é sempre administradora, não pode ser excluída, bloqueada ou ter seus módulos removidos. Nenhum usuário novo foi gravado na produção durante o desenvolvimento. Existe botão para migrar as contas configuradas no ambiente ao banco sem sobrescrever contas existentes; a migração encerra sessões antigas e mantém privilégios do administrador e acesso operacional atual. A autenticação passa a dar prioridade à conta do banco, inclusive quando bloqueada ou excluída, impedindo que uma variável antiga reative o acesso. Não remover variáveis do serviço antes de validar os logins migrados e criar Diego.

Testes com usuários fictícios verificaram criação, isolamento de APIs, proteção de Diego, revogação de sessão e migração; um teste PostgreSQL utilizou apenas tabelas temporárias para verificar transação e rollback de contas/auditoria. Verificações de sintaxe e testes relacionados passaram. A interface foi conferida por respostas HTTP, sem inspeção visual porque não havia navegador disponível. O código ainda não foi instalado em produção; homologar os módulos e a migração com usuários autorizados antes de retirar os acessos de ambiente. O formulário legado de usuários do Areia Amigos foi retirado da navegação para centralizar a administração na nova área; a administração operacional do Areia Amigos permanece separada.

### Inativação de usuários

Na gestão de usuários, o controle de situação agora é identificado como **Inativar/Reativar** e a lista mostra **Ativo/Inativo**. A inativação preserva cadastro, senha e permissões, impede novos logins e encerra sessões existentes; a reativação mantém os módulos anteriores. Diego continua protegido contra inativação. Testes de integração com contas fictícias verificaram bloqueio do login, revogação da sessão, preservação das permissões e reativação. A validação na hospedagem continua pendente.

### Ativação do administrador Diego

A pedido do usuário, foi criada no documento `app-users` do PostgreSQL a conta administrativa protegida `diego`, com a senha informada armazenada em hash e sem alterar outros usuários. A operação foi auditada; o login e a função de administrador foram confirmados na hospedagem e a sessão de teste encerrada. A senha não foi registrada neste arquivo. Como a credencial foi informada na conversa, recomenda-se trocá-la pela área de usuários após o primeiro acesso.

### Alteração da própria senha

Criada a página `/minha-senha`, acessível pelo menu principal, pela administração e pelo Areia Amigos. O usuário autenticado informa a senha atual e uma nova senha; após a gravação em hash e auditoria na mesma transação, as sessões anteriores são invalidadas e é necessário entrar novamente. A conta protegida Diego mantém seus privilégios. Usuários ainda configurados no ambiente podem alterar a própria senha: após validar a senha atual, sua conta é migrada ao banco com acesso equivalente, sem modificar os demais usuários. O acesso local automático não corresponde a uma conta individual e exige login para trocar senha.

Os testes de integração com usuários fictícios verificaram senha atual inválida, origem não autorizada, usuários limitados, Diego, contas legadas e revogação de sessões. Nenhuma senha real foi alterada por esta implementação; a alteração depende de instalação na hospedagem.

Na gestão administrativa, o botão **Redefinir senha** permite ao administrador definir uma nova senha para qualquer conta no banco, inclusive Diego, sem exigir a senha anterior e sem alterar módulos. As sessões anteriores da conta são invalidadas. Contas ainda mantidas em variáveis do ambiente devem ser migradas para o banco antes da redefinição pela tela. Testes com contas fictícias confirmaram a redefinição de Diego, sua permanência como administrador e o bloqueio da mesma ação por usuário sem privilégios.

### Identificação da versão na tela de login

A tela de login exibe o commit e a data de geração da imagem, em horário de Brasília. O Dockerfile recebe `GIT_SHA` do EasyPanel como argumento de compilação e gera `build-info.json` dentro da imagem; quando o identificador não é fornecido, a tela informa que o commit está indisponível, sem inventá-lo. A data exibida na imagem é a de geração da imagem, não necessariamente a data do commit nem de um eventual redeploy da mesma imagem. No modo local, quando possível, são exibidos o commit e a data do checkout local.

O `.dockerignore` impede a inclusão de `.git`, dados operacionais, arquivos de ambiente e dependências locais no contexto da imagem. Testes cobrem geração/validação de metadados, ausência do commit e presença da informação no HTML de login. A instalação no EasyPanel e a passagem efetiva de `GIT_SHA` ainda precisam ser verificadas após o deploy; Docker não estava disponível para build completo neste computador. Nenhum dado operacional foi alterado.

### Apresentação da gestão de usuários

A tela `/usuarios` foi redesenhada com resumo de contas, busca por nome/usuário, filtro por situação, identificadores visuais para permissões e conta protegida e um formulário lateral responsivo. O aviso de migração é exibido quando houver contas ainda configuradas no ambiente. Edição, redefinição de senha, inativação, exclusão e proteção de Diego continuam usando as mesmas APIs; nenhuma conta foi modificada. Testes com dados fictícios verificaram filtros, indicadores, segurança do texto exibido e fluxos de autenticação e permissões. A verificação visual em navegador não foi possível neste ambiente; validar a aparência e a navegação em desktop e celular após disponibilizar a interface.


## Insumos/EPIs · MRP com Data de análise (21/12/2026)

A aba **Insumos/EPIs → MRP** passou a seguir o layout do Monitoramento MRP da matéria-prima: seletor **Data de análise** no cabeçalho, aviso amarelo **BASE DE DADOS** e o botão verde **Controle de compras** ao lado de **Gerar PDF** (ambos aparecem na visão "Compras indicadas pelo ERP (CSV)").

- A data lista os lotes registrados em `indirect-materials-history`. Por padrão vale o último lote importado, como antes. Ao escolher outra data, as "Compras indicadas pelo ERP" passam a ser os pedidos (`erpIds`) daquele lote, com os valores atuais de cada pedido.
- Não existem snapshots históricos de saldo, consumo e perfil dos insumos: esses valores continuam sendo os atuais. O aviso da tela informa isso.
- **Controle de compras** reutiliza `openMrpControl` de `app.js` (exposta em `window`) e a rota já existente `/api/mrp-control/insumos`. Códigos com mais de uma unidade não somam quantidades (aparece "Não informada").
- `app.js`: o `#analysis-label` fica visível em `insumos-mrp` somente quando `indirect-materials.js` preencheu o seletor (`dataset.owner='insumos'`); o `onchange` do app ignora essa rota. A troca de data é tratada em `indirect-materials.js`.
- Validação: teste no navegador com dados de exemplo (troca de lote, banner, abertura do Controle de compras, seletor oculto na aba Estoque). Os testes `node --test` e os dados reais não foram executados nesta sessão.
- Pendência encontrada, não corrigida: o segundo `<script>` inline de `dist/index.html` tem uma linha corrompida (`row.style.css?v=agenda-7da39f93'display:flex...`, provavelmente um `cssText=` alterado por engano ao versionar o CSS) e gera "Invalid or unexpected token" no console.
