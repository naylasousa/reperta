import '../models/repertoire.dart';

List<Repertorio> repertorios = [
  // EDUCAÇÃO
  Repertorio(
    id: '1',
    titulo: 'Educação Transformadora',
    autor: 'Paulo Freire',
    categoria: 'Educação',
    citacao: 'A educação não transforma o mundo. A educação muda as pessoas. Pessoas transformam o mundo.',
    contexto:
        'Paulo Freire foi um dos maiores educadores brasileiros do século XX. Em sua obra "Pedagogia do Oprimido" (1968), criticou a "educação bancária" — modelo em que o professor deposita conhecimentos no aluno passivo — e propôs uma educação dialógica, emancipadora e crítica.',
    comoUsar:
        'Use em redações que abordem: desigualdade educacional, analfabetismo, qualidade do ensino público, papel da escola na sociedade e inclusão escolar.',
    destaque: true,
  ),
  Repertorio(
    id: '2',
    titulo: 'Escola como Reprodutora de Desigualdades',
    autor: 'Pierre Bourdieu',
    categoria: 'Educação',
    citacao: 'A escola transforma privilégios sociais em méritos individuais.',
    contexto:
        'O sociólogo francês Pierre Bourdieu desenvolveu o conceito de "capital cultural" para explicar como a escola, ao invés de equalizar oportunidades, tende a reproduzir as desigualdades sociais ao valorizar saberes das classes dominantes.',
    comoUsar:
        'Ideal para redações sobre meritocracia, cotas raciais/sociais, desigualdade educacional e acesso ao ensino superior.',
  ),

  // TECNOLOGIA
  Repertorio(
    id: '3',
    titulo: 'Modernidade Líquida',
    autor: 'Zygmunt Bauman',
    categoria: 'Tecnologia',
    citacao: 'Vivemos tempos líquidos, nada é feito para durar.',
    contexto:
        'O sociólogo polonês Zygmunt Bauman cunhou o conceito de "modernidade líquida" para descrever a sociedade contemporânea marcada pela fluidez, instabilidade e efemeridade das relações, identidades e instituições.',
    comoUsar:
        'Use em redações sobre redes sociais, relacionamentos digitais, consumismo, fake news, identidade e isolamento social.',
    destaque: true,
  ),
  Repertorio(
    id: '4',
    titulo: 'Vigilância e Controle Digital',
    autor: 'Michel Foucault',
    categoria: 'Tecnologia',
    citacao: 'O poder disciplinar fabrica indivíduos; é a técnica específica de um poder que toma os indivíduos ao mesmo tempo como objetos e como instrumentos de seu exercício.',
    contexto:
        'Em "Vigiar e Punir" (1975), Foucault analisa como o poder se exerce por meio da vigilância. Seu conceito de "panóptico" é hoje amplamente usado para discutir vigilância digital, coleta de dados e controle nas redes sociais.',
    comoUsar:
        'Use em redações sobre privacidade na internet, vigilância do Estado, fake news e manipulação digital.',
  ),

  // MEIO AMBIENTE
  Repertorio(
    id: '5',
    titulo: 'Ideias para Adiar o Fim do Mundo',
    autor: 'Ailton Krenak',
    categoria: 'Meio Ambiente',
    citacao: 'A humanidade se separou da natureza e agora precisa aprender a adiar o fim do mundo.',
    contexto:
        'Ailton Krenak é líder indígena e pensador brasileiro. Em seu livro homônimo (2019), propõe uma reflexão sobre o modo de vida ocidental que trata a natureza como recurso, defendendo uma reconexão com a Terra a partir dos saberes indígenas.',
    comoUsar:
        'Use em redações sobre crise climática, desmatamento, direitos dos povos indígenas e sustentabilidade.',
    destaque: true,
  ),
  Repertorio(
    id: '6',
    titulo: 'Desenvolvimento Sustentável',
    autor: 'Relatório Brundtland / ONU',
    categoria: 'Meio Ambiente',
    citacao: 'O desenvolvimento sustentável é aquele que atende às necessidades do presente sem comprometer a possibilidade das gerações futuras de atenderem as suas.',
    contexto:
        'O conceito foi definido em 1987 no Relatório Brundtland, publicado pela Comissão Mundial sobre Meio Ambiente e Desenvolvimento da ONU. É o fundamento das discussões sobre clima e preservação ambiental até hoje.',
    comoUsar:
        'Excelente para qualquer tema ambiental: desmatamento, energia renovável, acordos climáticos e consumo consciente.',
  ),

  // SAÚDE
  Repertorio(
    id: '7',
    titulo: 'Saúde como Direito Social',
    autor: 'Constituição Federal de 1988',
    categoria: 'Saúde',
    citacao: 'A saúde é direito de todos e dever do Estado.',
    contexto:
        'O artigo 196 da Constituição Federal Brasileira de 1988 garante a saúde como direito fundamental. O SUS (Sistema Único de Saúde), criado em 1990, é fruto desse princípio constitucional e representa uma das maiores políticas públicas de saúde do mundo.',
    comoUsar:
        'Use em redações sobre acesso à saúde, desigualdade no SUS, saúde mental, vacinação e políticas públicas.',
    destaque: true,
  ),
  Repertorio(
    id: '8',
    titulo: 'Determinantes Sociais da Saúde',
    autor: 'OMS',
    categoria: 'Saúde',
    citacao: 'As condições em que as pessoas nascem, crescem, vivem, trabalham e envelhecem determinam sua saúde.',
    contexto:
        'A Organização Mundial da Saúde (OMS) reconhece que fatores sociais, econômicos e ambientais — chamados "determinantes sociais da saúde" — têm impacto maior sobre a saúde das populações do que apenas o acesso a serviços médicos.',
    comoUsar:
        'Ideal para redações sobre saúde pública, desigualdade social, saneamento básico e saúde mental.',
  ),

  // SEGURANÇA PÚBLICA
  Repertorio(
    id: '9',
    titulo: 'Encarceramento em Massa',
    autor: 'Michelle Alexander',
    categoria: 'Segurança Pública',
    citacao: 'O sistema de justiça criminal funciona como um mecanismo de controle social racializado.',
    contexto:
        'Em "A Nova Segregação" (2010), a jurista americana Michelle Alexander argumenta que o sistema penal norte-americano perpetua a discriminação racial. No contexto brasileiro, o debate é análogo: o Brasil tem uma das maiores populações carcerárias do mundo, predominantemente negra e pobre.',
    comoUsar:
        'Use em redações sobre encarceramento, racismo estrutural, sistema penal, reincidência e ressocialização.',
  ),
  Repertorio(
    id: '10',
    titulo: 'Violência Estrutural',
    autor: 'Johan Galtung',
    categoria: 'Segurança Pública',
    citacao: 'A violência está presente quando seres humanos são influenciados de forma que suas realizações somáticas e mentais estão abaixo de suas realizações potenciais.',
    contexto:
        'O sociólogo norueguês Johan Galtung cunhou o conceito de "violência estrutural" para além da violência física direta — abrangendo a pobreza, a exclusão social e a discriminação que limitam o desenvolvimento humano.',
    comoUsar:
        'Ideal para redações sobre violência, desigualdade, racismo, exclusão social e direitos humanos.',
  ),

  // CULTURA
  Repertorio(
    id: '11',
    titulo: 'Indústria Cultural',
    autor: 'Theodor Adorno e Max Horkheimer',
    categoria: 'Cultura',
    citacao: 'A indústria cultural vende cultura como mercadoria e forma consumidores passivos.',
    contexto:
        'Os filósofos alemães da Escola de Frankfurt cunharam o termo "indústria cultural" em "Dialética do Esclarecimento" (1944) para criticar a produção em massa da cultura capitalista que, ao invés de emancipar, aliena e manipula as massas.',
    comoUsar:
        'Use em redações sobre consumismo, manipulação midiática, cultura digital, redes sociais e entretenimento.',
  ),
  Repertorio(
    id: '12',
    titulo: 'Colonialidade do Saber',
    autor: 'Aníbal Quijano',
    categoria: 'Cultura',
    citacao: 'A colonialidade é um dos elementos constitutivos e específicos do padrão mundial de poder capitalista.',
    contexto:
        'O sociólogo peruano Aníbal Quijano desenvolveu o conceito de "colonialidade do poder" para analisar como as relações de dominação coloniais persistem mesmo após a independência política, moldando estruturas sociais, raciais e epistemológicas.',
    comoUsar:
        'Use em redações sobre racismo, desigualdade racial, representatividade, valorização cultural e identidade.',
  ),
  // SAÚDE MENTAL
Repertorio(
  id: '13',
  titulo: 'Sociedade do Cansaço',
  autor: 'Byung-Chul Han',
  categoria: 'Saúde Mental',
  citacao:
      'A sociedade do século XXI não é disciplinar, mas uma sociedade de desempenho.',
  contexto:
      'O filósofo sul-coreano Byung-Chul Han, em sua obra "Sociedade do Cansaço" (2010), afirma que a busca incessante por produtividade e sucesso gera exaustão física e emocional, contribuindo para transtornos como ansiedade e depressão.',
  comoUsar:
      'Use em redações sobre saúde mental, pressão social, excesso de trabalho, redes sociais e ansiedade.',
),

// DIREITOS HUMANOS
Repertorio(
  id: '14',
  titulo: 'Banalidade do Mal',
  autor: 'Hannah Arendt',
  categoria: 'Direitos Humanos',
  citacao:
      'O mal pode ser cometido por pessoas comuns quando deixam de pensar criticamente.',
  contexto:
      'A filósofa alemã Hannah Arendt desenvolveu o conceito de "banalidade do mal" ao analisar o julgamento do nazista Adolf Eichmann. Ela argumenta que a falta de reflexão crítica pode levar pessoas comuns a cometerem ou aceitarem injustiças.',
  comoUsar:
      'Ideal para redações sobre preconceito, intolerância, violência, fake news e direitos humanos.',
  destaque: true,
),

// DESIGUALDADE SOCIAL
Repertorio(
  id: '15',
  titulo: 'Quarto de Despejo',
  autor: 'Carolina Maria de Jesus',
  categoria: 'Desigualdade Social',
  citacao:
      'O livro retrata a fome, a pobreza e a exclusão vividas nas favelas brasileiras.',
  contexto:
      'Publicado em 1960, "Quarto de Despejo" é um diário em que Carolina Maria de Jesus relata sua vida na favela do Canindé, em São Paulo. A obra tornou-se um marco na denúncia das desigualdades sociais no Brasil.',
  comoUsar:
      'Use em redações sobre pobreza, fome, moradia, exclusão social e desigualdade.',
),

// GLOBALIZAÇÃO
Repertorio(
  id: '16',
  titulo: 'Globalização e Exclusão',
  autor: 'Milton Santos',
  categoria: 'Globalização',
  citacao:
      'A globalização, como está sendo feita, aprofunda desigualdades.',
  contexto:
      'Milton Santos foi um dos maiores geógrafos brasileiros. Em suas obras, criticou a forma como a globalização beneficia grupos econômicos específicos e aumenta desigualdades sociais e regionais.',
  comoUsar:
      'Use em redações sobre tecnologia, economia, desigualdade, inclusão digital e mercado de trabalho.',
),

// IGUALDADE DE GÊNERO
Repertorio(
  id: '17',
  titulo: 'Questão Feminina',
  autor: 'Simone de Beauvoir',
  categoria: 'Igualdade de Gênero',
  citacao:
      'Ninguém nasce mulher: torna-se mulher.',
  contexto:
      'Na obra "O Segundo Sexo" (1949), Simone de Beauvoir discute como os papéis de gênero são construídos socialmente, influenciando as oportunidades e os direitos das mulheres.',
  comoUsar:
      'Use em redações sobre violência contra a mulher, desigualdade salarial, feminismo e representatividade feminina.',
  destaque: true,
),
// SOCIEDADE
Repertorio(
  id: '18',
  titulo: 'Sociedade do Espetáculo',
  autor: 'Guy Debord',
  categoria: 'Sociedade',
  citacao:
      'Tudo o que era vivido diretamente tornou-se uma representação.',
  contexto:
      'Na obra "Sociedade do Espetáculo" (1967), Guy Debord afirma que a sociedade moderna passou a valorizar excessivamente a aparência e a imagem, fazendo com que as pessoas vivam mais para mostrar do que para experienciar.',
  comoUsar:
      'Use em redações sobre redes sociais, influência digital, consumismo, busca por aprovação e cultura da aparência.',
),

// TECNOLOGIA
Repertorio(
  id: '19',
  titulo: 'Algoritmos e Bolhas Sociais',
  autor: 'Eli Pariser',
  categoria: 'Tecnologia',
  citacao:
      'Os filtros invisíveis moldam a forma como enxergamos o mundo.',
  contexto:
      'Eli Pariser criou o conceito de "bolha dos filtros", explicando que algoritmos das redes sociais e buscadores mostram conteúdos personalizados, limitando o contato com opiniões diferentes.',
  comoUsar:
      'Use em redações sobre fake news, polarização política, redes sociais e manipulação digital.',
),

// SAÚDE MENTAL
Repertorio(
  id: '20',
  titulo: 'Inteligência Emocional',
  autor: 'Daniel Goleman',
  categoria: 'Saúde Mental',
  citacao:
      'A inteligência emocional é tão importante quanto a capacidade intelectual.',
  contexto:
      'Daniel Goleman popularizou o conceito de inteligência emocional, que envolve reconhecer e administrar emoções, além de desenvolver empatia e habilidades sociais.',
  comoUsar:
      'Use em redações sobre saúde mental, bullying, educação emocional e relações interpessoais.',
),

// DIREITOS HUMANOS
Repertorio(
  id: '21',
  titulo: 'Necropolítica',
  autor: 'Achille Mbembe',
  categoria: 'Direitos Humanos',
  citacao:
      'O poder determina quem pode viver e quem deve morrer.',
  contexto:
      'Achille Mbembe desenvolveu o conceito de necropolítica para explicar como governos e estruturas sociais podem expor determinados grupos à violência e à morte.',
  comoUsar:
      'Use em redações sobre violência, racismo, desigualdade social e exclusão.',
),

// EDUCAÇÃO
Repertorio(
  id: '22',
  titulo: 'Capital Cultural',
  autor: 'Pierre Bourdieu',
  categoria: 'Educação',
  citacao:
      'As desigualdades sociais são reproduzidas também pelo acesso desigual à cultura.',
  contexto:
      'Pierre Bourdieu afirma que o acesso à cultura, livros e conhecimento influencia diretamente as oportunidades de vida das pessoas.',
  comoUsar:
      'Use em redações sobre meritocracia, educação, desigualdade social e acesso ao ensino.',
),

// SOCIEDADE
Repertorio(
  id: '23',
  titulo: 'Sociedade Disciplinar',
  autor: 'Michel Foucault',
  categoria: 'Sociedade',
  citacao:
      'O poder é exercido mais pela vigilância do que pela força.',
  contexto:
      'Michel Foucault estudou como escolas, prisões e outras instituições moldam comportamentos por meio da disciplina e do controle.',
  comoUsar:
      'Use em redações sobre vigilância, tecnologia, comportamento social e privacidade.',
),

// CULTURA
Repertorio(
  id: '24',
  titulo: 'Orientalismo',
  autor: 'Edward Said',
  categoria: 'Cultura',
  citacao:
      'O Oriente foi inventado pelo Ocidente como forma de dominação.',
  contexto:
      'Edward Said mostra como culturas dominantes podem criar estereótipos sobre outros povos para justificar desigualdades e preconceitos.',
  comoUsar:
      'Use em redações sobre preconceito, xenofobia, intolerância e diversidade cultural.',
),

// MEIO AMBIENTE
Repertorio(
  id: '25',
  titulo: 'Tragédia dos Comuns',
  autor: 'Garrett Hardin',
  categoria: 'Meio Ambiente',
  citacao:
      'Quando um recurso é de todos, há tendência à sua exploração excessiva.',
  contexto:
      'Garrett Hardin propôs a teoria da Tragédia dos Comuns para explicar como recursos compartilhados podem ser esgotados pela ação individual sem controle.',
  comoUsar:
      'Use em redações sobre água, desmatamento, sustentabilidade e preservação ambiental.',
),

// ─── EDUCAÇÃO ─────────────────────────────────────────────────────
Repertorio(
  id: '26',
  titulo: 'A Ignorância como Problema Social',
  autor: 'Anísio Teixeira',
  categoria: 'Educação',
  citacao:
      'A educação não é um privilégio, mas um direito de todo ser humano, condição indispensável para a construção de uma sociedade democrática.',
  contexto:
      'Anísio Teixeira foi um dos maiores educadores brasileiros do século XX e um dos articuladores do Manifesto dos Pioneiros da Educação Nova (1932). Defendeu a escola pública, laica, gratuita e de qualidade para todos.',
  comoUsar:
      'Use em redações sobre democratização do ensino, escola pública, analfabetismo, desigualdade educacional e acesso à universidade.',
  destaque: true,
),

Repertorio(
  id: '27',
  titulo: 'Inteligências Múltiplas',
  autor: 'Howard Gardner',
  categoria: 'Educação',
  citacao:
      'A inteligência não é uma faculdade única, mas um conjunto de habilidades que se manifestam de formas distintas em cada indivíduo.',
  contexto:
      'O psicólogo americano Howard Gardner propôs, em "Estruturas da Mente" (1983), que o ser humano possui ao menos oito tipos de inteligência — linguística, lógico-matemática, musical, espacial, corporal, interpessoal, intrapessoal e naturalista — contestando os modelos educacionais baseados apenas no QI.',
  comoUsar:
      'Ideal para redações sobre inclusão escolar, métodos de ensino, educação especial, avaliação e talentos dos estudantes.',
),

Repertorio(
  id: '28',
  titulo: 'O Direito à Educação no Brasil',
  autor: 'ECA — Estatuto da Criança e do Adolescente',
  categoria: 'Educação',
  citacao:
      'É direito dos pais ou responsáveis ter ciência do processo pedagógico, bem como participar da definição das propostas educacionais.',
  contexto:
      'O ECA (Lei 8.069/1990) garante à criança e ao adolescente o direito à educação, à cultura, ao esporte e ao lazer. O artigo 53 assegura o acesso ao ensino obrigatório e gratuito como direito público subjetivo.',
  comoUsar:
      'Use em redações sobre evasão escolar, trabalho infantil, proteção de crianças e adolescentes e obrigações do Estado com a educação.',
),

// ─── TECNOLOGIA ────────────────────────────────────────────────────
Repertorio(
  id: '29',
  titulo: 'Sociedade em Rede',
  autor: 'Manuel Castells',
  categoria: 'Tecnologia',
  citacao:
      'A internet é o tecido de nossas vidas — se a tecnologia da informação é o equivalente histórico da eletricidade, a internet é a rede elétrica.',
  contexto:
      'O sociólogo espanhol Manuel Castells, em "A Sociedade em Rede" (1996), analisa como a revolução digital transformou as relações econômicas, políticas e culturais, criando uma nova estrutura social baseada em redes globais de informação.',
  comoUsar:
      'Use em redações sobre globalização, exclusão digital, trabalho remoto, democracia digital e redes sociais.',
  destaque: true,
),

Repertorio(
  id: '30',
  titulo: 'Inteligência Artificial e o Futuro do Trabalho',
  autor: 'Klaus Schwab',
  categoria: 'Tecnologia',
  citacao:
      'A Quarta Revolução Industrial não mudará apenas o que fazemos, mas quem somos.',
  contexto:
      'Klaus Schwab, fundador do Fórum Econômico Mundial, argumenta em "A Quarta Revolução Industrial" (2016) que a fusão de tecnologias digitais, físicas e biológicas está transformando a economia, os empregos e a própria identidade humana.',
  comoUsar:
      'Use em redações sobre desemprego tecnológico, automação, futuro do trabalho, desigualdade digital e educação profissional.',
),

Repertorio(
  id: '31',
  titulo: 'Privacidade na Era Digital',
  autor: 'Shoshana Zuboff',
  categoria: 'Tecnologia',
  citacao:
      'O capitalismo de vigilância reivindica unilateralmente a experiência humana como matéria-prima para transformá-la em dados comportamentais.',
  contexto:
      'A professora de Harvard Shoshana Zuboff, em "A Era do Capitalismo de Vigilância" (2019), demonstra como plataformas digitais coletam dados dos usuários para prever e influenciar comportamentos, transformando a privacidade em mercadoria.',
  comoUsar:
      'Use em redações sobre proteção de dados, LGPD, fake news, manipulação digital e privacidade.',
),

// ─── MEIO AMBIENTE ─────────────────────────────────────────────────
Repertorio(
  id: '32',
  titulo: 'Acordo de Paris',
  autor: 'ONU / COP21 — 2015',
  categoria: 'Meio Ambiente',
  citacao:
      'Limitar o aumento da temperatura média global a 1,5°C acima dos níveis pré-industriais é essencial para evitar os piores efeitos da mudança climática.',
  contexto:
      'O Acordo de Paris, firmado em 2015 por 195 países na COP21, é o principal tratado internacional sobre mudanças climáticas. Estabelece metas de redução de emissões de gases de efeito estufa e apoia países em desenvolvimento na transição para economias de baixo carbono.',
  comoUsar:
      'Use em redações sobre aquecimento global, energia renovável, responsabilidade ambiental, desastres climáticos e sustentabilidade.',
  destaque: true,
),

Repertorio(
  id: '33',
  titulo: 'A Crise Hídrica no Brasil',
  autor: 'ANA — Agência Nacional de Águas',
  categoria: 'Meio Ambiente',
  citacao:
      'A água é um recurso finito e vulnerável, essencial para sustentar a vida, o desenvolvimento e o meio ambiente.',
  contexto:
      'O Brasil possui cerca de 12% da água doce superficial do planeta, mas enfrenta crises hídricas recorrentes por conta do desmatamento, poluição e uso irresponsável dos recursos hídricos. A Política Nacional de Recursos Hídricos (Lei 9.433/1997) reconhece a água como bem público e de valor econômico.',
  comoUsar:
      'Use em redações sobre saneamento básico, desigualdade no acesso à água, desmatamento e consumo consciente.',
),

Repertorio(
  id: '34',
  titulo: 'Ecofeminismo',
  autor: 'Vandana Shiva',
  categoria: 'Meio Ambiente',
  citacao:
      'A destruição da natureza e a opressão das mulheres têm a mesma raiz: o pensamento patriarcal que trata a vida como recurso a ser explorado.',
  contexto:
      'A física e ativista indiana Vandana Shiva é uma das maiores vozes do ecofeminismo — movimento que conecta a exploração da natureza à dominação histórica das mulheres, propondo uma visão de mundo baseada na cooperação, diversidade e respeito à vida.',
  comoUsar:
      'Use em redações sobre feminismo, meio ambiente, desigualdade de gênero, agronegócio e direitos das mulheres rurais.',
),

// ─── SAÚDE ─────────────────────────────────────────────────────────
Repertorio(
  id: '35',
  titulo: 'Crise de Saúde Mental no Brasil',
  autor: 'OMS / Ministério da Saúde',
  categoria: 'Saúde',
  citacao:
      'A depressão é a principal causa de incapacidade no mundo e contribui de forma importante para a carga global de doenças.',
  contexto:
      'Dados da OMS indicam que mais de 300 milhões de pessoas sofrem de depressão no mundo. No Brasil, cerca de 12 milhões são afetadas. A pandemia de COVID-19 agravou profundamente a crise de saúde mental, evidenciando a necessidade de investimento em políticas de saúde mental pública.',
  comoUsar:
      'Use em redações sobre saúde mental, burnout, ansiedade, pressão nas redes sociais e falhas nas políticas públicas de saúde.',
  destaque: true,
),

Repertorio(
  id: '36',
  titulo: 'Reforma Psiquiátrica Brasileira',
  autor: 'Lei 10.216 / Paulo Delgado',
  categoria: 'Saúde',
  citacao:
      'A internação em qualquer de suas modalidades só será indicada quando os recursos extra-hospitalares se mostrarem insuficientes.',
  contexto:
      'A Lei 10.216/2001, conhecida como Lei da Reforma Psiquiátrica, foi um marco no Brasil por garantir direitos aos portadores de transtornos mentais e redirecionar o modelo de atenção psiquiátrica para a comunidade, encerrando a tradição de internação em manicômios.',
  comoUsar:
      'Use em redações sobre saúde mental, direitos das pessoas com deficiência, políticas públicas e humanização da saúde.',
),

Repertorio(
  id: '37',
  titulo: 'Vacinação e Saúde Coletiva',
  autor: 'Programa Nacional de Imunizações — PNI',
  categoria: 'Saúde',
  citacao:
      'A vacina é a intervenção de saúde pública com melhor custo-efetividade da história da medicina.',
  contexto:
      'O Brasil possui um dos programas de imunização mais reconhecidos do mundo, o PNI, criado em 1973. Responsável pela erradicação da poliomielite e do sarampo no país, o programa enfrenta hoje o desafio da hesitância vacinal impulsionada por desinformação nas redes sociais.',
  comoUsar:
      'Use em redações sobre saúde pública, fake news, negacionismo científico, papel do Estado na saúde e desigualdade no acesso a medicamentos.',
),

// ─── SEGURANÇA PÚBLICA ─────────────────────────────────────────────
Repertorio(
  id: '38',
  titulo: 'O Sistema Penal Brasileiro',
  autor: 'Relatório DEPEN — Departamento Penitenciário Nacional',
  categoria: 'Segurança Pública',
  citacao:
      'O Brasil possui a terceira maior população carcerária do mundo, com mais de 800 mil presos, predominantemente negros e pobres.',
  contexto:
      'O sistema prisional brasileiro é marcado pela superlotação, violação de direitos humanos e baixas taxas de ressocialização. O relatório do DEPEN aponta que o modelo punitivo não reduz a criminalidade e aprofunda a desigualdade racial e social.',
  comoUsar:
      'Use em redações sobre encarceramento, racismo estrutural, ressocialização, sistema penal e políticas públicas de segurança.',
  destaque: true,
),

Repertorio(
  id: '39',
  titulo: 'Violência Doméstica — Lei Maria da Penha',
  autor: 'Lei 11.340/2006',
  categoria: 'Segurança Pública',
  citacao:
      'Coíbe a violência doméstica e familiar contra a mulher, nos termos do art. 226 da Constituição Federal.',
  contexto:
      'A Lei Maria da Penha (2006) é considerada pela ONU uma das três melhores legislações do mundo no combate à violência doméstica. Criada após Maria da Penha Maia Fernandes ser vítima de tentativas de assassinato pelo marido, a lei criou mecanismos de proteção às mulheres e endureceu as penas para agressores.',
  comoUsar:
      'Use em redações sobre violência contra a mulher, feminicídio, machismo, políticas de proteção e direitos das mulheres.',
),

Repertorio(
  id: '40',
  titulo: 'Racismo Estrutural e Polícia',
  autor: 'Abdias do Nascimento',
  categoria: 'Segurança Pública',
  citacao:
      'O racismo é uma prática sistemática de discriminação que perpassa todas as instituições da sociedade brasileira.',
  contexto:
      'Abdias do Nascimento foi um dos maiores ativistas negros do Brasil. Sua obra "O Genocídio do Negro Brasileiro" (1978) denuncia o racismo estrutural das instituições, incluindo a polícia. Dados do Anuário Brasileiro de Segurança Pública mostram que negros representam mais de 75% das vítimas de morte violenta no país.',
  comoUsar:
      'Use em redações sobre racismo, violência policial, desigualdade racial, movimento negro e políticas afirmativas.',
),

// ─── CULTURA ────────────────────────────────────────────────────────
Repertorio(
  id: '41',
  titulo: 'Tropicalismo e Identidade Brasileira',
  autor: 'Caetano Veloso',
  categoria: 'Cultura',
  citacao:
      'Somos um povo de muitas culturas que precisa aprender a se reconhecer e a se respeitar.',
  contexto:
      'O movimento Tropicalista dos anos 1960 (Caetano Veloso, Gilberto Gil, Tom Zé etc.) misturou a cultura popular brasileira com influências da vanguarda internacional para criar uma identidade cultural crítica e inovadora. O Tropicalismo foi também uma resposta cultural à ditadura militar.',
  comoUsar:
      'Use em redações sobre identidade cultural, diversidade, censura, ditadura e resistência cultural.',
  destaque: true,
),

Repertorio(
  id: '42',
  titulo: 'Representatividade nas Mídias',
  autor: 'bell hooks',
  categoria: 'Cultura',
  citacao:
      'A representação importa porque ela molda o que as pessoas acreditam ser possível para si mesmas.',
  contexto:
      'A intelectual americana bell hooks analisou como a sub-representação de negros, mulheres e grupos marginalizados nas mídias e na cultura contribui para a perpetuação de preconceitos e limita a visão de mundo de jovens desses grupos.',
  comoUsar:
      'Use em redações sobre racismo, feminismo, representatividade, mídia, cinema e educação.',
),

Repertorio(
  id: '43',
  titulo: 'Literatura como Resistência',
  autor: 'Conceição Evaristo',
  categoria: 'Cultura',
  citacao:
      'A nossa escrevivência não pode ser lida como histórias para adormecer os da casa grande, e sim para incomodá-los nos seus sonhos.',
  contexto:
      'A escritora mineira Conceição Evaristo cunhou o conceito de "escrevivência" para descrever uma escrita que nasce da experiência de vida das mulheres negras — realidade, memória e ficção entretecidos. Sua obra é referência no debate sobre literatura e representação racial.',
  comoUsar:
      'Use em redações sobre racismo, cultura, representatividade, identidade negra e papel da literatura na sociedade.',
),

// ─── SAÚDE MENTAL ──────────────────────────────────────────────────
Repertorio(
  id: '44',
  titulo: 'Ansiedade e Modernidade',
  autor: 'Byung-Chul Han',
  categoria: 'Saúde Mental',
  citacao:
      'O excesso de positividade e a pressão por desempenho constante adoecem a alma da sociedade contemporânea.',
  contexto:
      'O filósofo Byung-Chul Han, em "Agonia do Eros" e "Sociedade da Transparência", complementa suas reflexões sobre o esgotamento: a hiperconectividade e a cultura da exposição nas redes sociais amplificam a ansiedade, a solidão e os transtornos mentais.',
  comoUsar:
      'Use em redações sobre saúde mental, redes sociais, ansiedade, pressão por produtividade e impacto da tecnologia no bem-estar.',
  destaque: true,
),

Repertorio(
  id: '45',
  titulo: 'Burnout e Trabalho',
  autor: 'OMS — CID-11',
  categoria: 'Saúde Mental',
  citacao:
      'O esgotamento profissional (burnout) é um fenômeno ocupacional resultante do estresse crônico no trabalho que não foi gerenciado com êxito.',
  contexto:
      'Em 2022, a OMS incluiu o burnout na Classificação Internacional de Doenças (CID-11) como um fenômeno ocupacional, não apenas um estado de estresse. O reconhecimento foi um marco para trabalhadores exigir melhores condições de trabalho e para empregadores assumirem responsabilidade.',
  comoUsar:
      'Use em redações sobre saúde mental, mercado de trabalho, direitos trabalhistas, produtividade e bem-estar.',
),

// ─── DIREITOS HUMANOS ──────────────────────────────────────────────
Repertorio(
  id: '46',
  titulo: 'Declaração Universal dos Direitos Humanos',
  autor: 'ONU — 1948',
  categoria: 'Direitos Humanos',
  citacao:
      'Todos os seres humanos nascem livres e iguais em dignidade e em direitos.',
  contexto:
      'Aprovada em 10 de dezembro de 1948, a Declaração Universal dos Direitos Humanos foi o primeiro documento internacional a reconhecer que todos os seres humanos possuem direitos inalienáveis independentemente de raça, sexo, religião ou origem. É o fundamento do direito internacional dos direitos humanos.',
  comoUsar:
      'Use em qualquer redação sobre direitos humanos, discriminação, refugiados, violência e dignidade humana.',
  destaque: true,
),

Repertorio(
  id: '47',
  titulo: 'Racismo como Sistema',
  autor: 'Silvio Almeida',
  categoria: 'Direitos Humanos',
  citacao:
      'O racismo é uma forma sistemática de discriminação que tem a raça como fundamento e que se manifesta por meio de práticas conscientes ou inconscientes.',
  contexto:
      'O jurista e filósofo Silvio Almeida, em "Racismo Estrutural" (2019), explica que o racismo não é apenas um conjunto de atitudes individuais, mas um sistema que perpassa instituições, leis e práticas sociais, produzindo desigualdades raciais de forma estrutural.',
  comoUsar:
      'Use em redações sobre racismo, cotas raciais, desigualdade social, políticas públicas e direitos das populações negras.',
),

Repertorio(
  id: '48',
  titulo: 'Refugiados e Direito Internacional',
  autor: 'Convenção de Genebra — 1951',
  categoria: 'Direitos Humanos',
  citacao:
      'O refugiado é toda pessoa que, temendo ser perseguida por motivos de raça, religião, nacionalidade, foge de seu país e não pode ou não quer a ele regressar.',
  contexto:
      'A Convenção de Genebra de 1951 estabeleceu os direitos dos refugiados e as obrigações dos Estados em protegê-los. O Brasil é signatário e já acolheu mais de 60 mil refugiados reconhecidos, sendo referência regional na proteção humanitária.',
  comoUsar:
      'Use em redações sobre migrações, xenofobia, guerras, crise humanitária e políticas de acolhimento.',
),

// ─── DESIGUALDADE SOCIAL ───────────────────────────────────────────
Repertorio(
  id: '49',
  titulo: 'O Que É Pobreza',
  autor: 'Amartya Sen',
  categoria: 'Desigualdade Social',
  citacao:
      'A pobreza não é apenas a falta de renda, mas a privação de capacidades básicas que permitem ao ser humano viver com dignidade.',
  contexto:
      'O economista indiano Amartya Sen, Nobel de Economia (1998), propôs o conceito de "capacidades humanas" para medir o desenvolvimento. Para ele, pobreza é a ausência de liberdades reais — educação, saúde, participação política — e não apenas falta de dinheiro.',
  comoUsar:
      'Use em redações sobre pobreza, desigualdade, IDH, políticas sociais, fome e bolsa família.',
  destaque: true,
),

Repertorio(
  id: '50',
  titulo: 'Concentração de Renda no Brasil',
  autor: 'IBGE / Oxfam Brasil',
  categoria: 'Desigualdade Social',
  citacao:
      'No Brasil, os 5% mais ricos concentram a mesma fatia de renda que os 95% mais pobres.',
  contexto:
      'Dados do IBGE e da Oxfam Brasil mostram que o país é um dos mais desiguais do mundo, com coeficiente de Gini entre os mais altos. A pandemia de COVID-19 aprofundou essa desigualdade: enquanto bilionários aumentaram suas fortunas, milhões voltaram à fome.',
  comoUsar:
      'Use em redações sobre desigualdade econômica, fome, pobreza, imposto sobre fortunas e políticas redistributivas.',
),

// ─── GLOBALIZAÇÃO ──────────────────────────────────────────────────
Repertorio(
  id: '51',
  titulo: 'Globalização e Cultura Local',
  autor: 'Néstor García Canclini',
  categoria: 'Globalização',
  citacao:
      'A globalização não elimina as diferenças culturais, mas as reconfigura em novos arranjos híbridos.',
  contexto:
      'O antropólogo argentino Néstor García Canclini, em "Culturas Híbridas" (1989), analisa como a globalização não destrói as culturas locais, mas as transforma em misturas com influências globais — criando identidades culturais complexas e contradições.',
  comoUsar:
      'Use em redações sobre identidade cultural, globalização, regionalismo, diversidade e homogeneização cultural.',
  destaque: true,
),

Repertorio(
  id: '52',
  titulo: 'Neoliberalismo e Desigualdade',
  autor: 'David Harvey',
  categoria: 'Globalização',
  citacao:
      'O neoliberalismo é, antes de tudo, um projeto de restauração do poder de classe das elites econômicas.',
  contexto:
      'O geógrafo britânico David Harvey, em "O Neoliberalismo: História e Implicações" (2005), analisa como as políticas neoliberais — privatizações, desregulamentação e redução do Estado — aumentaram a concentração de riqueza e aprofundaram desigualdades globais.',
  comoUsar:
      'Use em redações sobre desigualdade econômica, privatizações, Estado mínimo, pobreza e crise do capitalismo.',
),

// ─── IGUALDADE DE GÊNERO ──────────────────────────────────────────
Repertorio(
  id: '53',
  titulo: 'Feminismo Negro',
  autor: 'Djamila Ribeiro',
  categoria: 'Igualdade de Gênero',
  citacao:
      'Quando a mulher negra se movimenta, toda a estrutura da sociedade se movimenta com ela.',
  contexto:
      'A filósofa e ativista brasileira Djamila Ribeiro é uma das principais vozes do feminismo negro no Brasil. Em suas obras "O que é lugar de fala?" e "Quem tem medo do feminismo negro?", discute a interseccionalidade entre gênero, raça e classe.',
  comoUsar:
      'Use em redações sobre racismo, feminismo, violência doméstica, lugar de fala e representatividade.',
  destaque: true,
),

Repertorio(
  id: '54',
  titulo: 'Feminicídio no Brasil',
  autor: 'Anuário Brasileiro de Segurança Pública',
  categoria: 'Igualdade de Gênero',
  citacao:
      'O Brasil registra mais de 1.400 feminicídios por ano — um crime cometido contra mulheres por razão de gênero.',
  contexto:
      'O feminicídio, tipificado no Brasil pela Lei 13.104/2015, é o assassinato de mulheres por razões de gênero. O Anuário Brasileiro de Segurança Pública revela que o Brasil tem alta taxa de feminicídio, com vítimas que, em sua maioria, já eram acompanhadas pela polícia por violência anterior.',
  comoUsar:
      'Use em redações sobre violência contra a mulher, machismo, políticas de proteção, Lei Maria da Penha e segurança pública.',
),

// ─── SOCIEDADE ─────────────────────────────────────────────────────
Repertorio(
  id: '55',
  titulo: 'Democracia e Crise Política',
  autor: 'Hannah Arendt',
  categoria: 'Sociedade',
  citacao:
      'A crise da política começa quando os homens se recusam a pensar e a agir em conjunto.',
  contexto:
      'Hannah Arendt, em "A Condição Humana" (1958) e "As Origens do Totalitarismo" (1951), analisa as condições que levam ao colapso das democracias. Para ela, a vida política genuína exige participação ativa, pluralidade e responsabilidade coletiva.',
  comoUsar:
      'Use em redações sobre democracia, participação política, fake news, autoritarismo e crise das instituições.',
  destaque: true,
),

Repertorio(
  id: '56',
  titulo: 'Consumismo e Identidade',
  autor: 'Zygmunt Bauman',
  categoria: 'Sociedade',
  citacao:
      'Numa sociedade de consumidores, a identidade é construída pelo que se compra, não pelo que se é.',
  contexto:
      'Bauman analisa em "Vida para Consumo" (2007) como a lógica do mercado se infiltrou nas relações humanas: pessoas são tratadas como produtos descartáveis, e a identidade passa a ser construída pelo consumo — criando insatisfação crônica e isolamento social.',
  comoUsar:
      'Use em redações sobre consumismo, redes sociais, identidade, sustentabilidade e saúde mental.',
),
];

List<String> getCategorias() {
  return repertorios.map((r) => r.categoria).toSet().toList()..sort();
}
