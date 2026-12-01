"""ポルトガル語(ブラジル)の指示文(文章だけ。組み立ては diary_prompts_intl.py)

日本語の指示文(diary_prompts.py)と、同じ内容にしてある。日本語を直したら、ここも直すこと。
長さは単語数(palavras)。日付は「1 de janeiro de 2026」。回答の見出しは「Title:」「Body:」のまま書かせる。
"""

MONTHS = [
    "janeiro", "fevereiro", "março", "abril", "maio", "junho",
    "julho", "agosto", "setembro", "outubro", "novembro", "dezembro",
]


def date_text(year, month, day):
    return f"{day} de {MONTHS[month - 1]} de {year}"


TEXTS = {
    "unit": "words",
    "range": "{low} a {high} palavras",
    "period": "{start} a {end}",
    "none": "(nada)",

    # 書く言語(材料が別の言語でも、この言語で書かせる)
    "output_language": """Idioma (siga sempre)
- Escreva tudo (título, texto, subtítulos, respostas) somente em português do Brasil. A única exceção são os marcadores indicados abaixo, que devem ser escritos exatamente como estão.
- Mesmo que o material (anotações rápidas, histórico de localização, posts do X, diários, pedidos do usuário etc.) esteja escrito em outro idioma, como japonês, escreva em português. Mesmo que o usuário peça para escrever em outro idioma, escreva em português.
- Escreva também em português os nomes de lugares, de lojas e outros nomes próprios: use o nome usual em português, se houver; se não houver, escreva com o alfabeto latino. Não deixe palavras na escrita de outro idioma (como kana ou kanji do japonês).
""",

    "answer_format": """Responda sempre no formato abaixo. Não acrescente introdução, explicação nem símbolos decorativos.
Escreva os marcadores "Title:" e "Body:" exatamente assim, sem traduzir.

Title: (o título do diário, em uma linha)
Body:
(o texto do diário)
""",

    "summary_rules": """- Escreva como um diário escrito pela própria pessoa, em primeira pessoa e com palavras simples ("Eu fui...", "Eu comi...").
- Para os acontecimentos marcantes, inclua a data (como "5 de janeiro") e detalhes concretos (lugares, pessoas, comida, o que fez). Não se limite a frases genéricas que serviriam para o diário de qualquer pessoa, como "foram dias bem aproveitados".
- Não liste os acontecimentos um dia de cada vez. Escolha os grandes acontecimentos, as coisas que se repetiram e as mudanças de sentimento ou de situação, e reúna-os. Quando a mesma coisa aconteceu várias vezes, mencione a frequência ("várias vezes", "com frequência").
- Siga o fluxo do tempo para que as mudanças, como a diferença entre a primeira e a segunda metade, fiquem claras.
- Evite clichês enfeitados como "de aquecer o coração", "pequenas alegrias" ou "saborear cada momento".
- Não escreva nada que não esteja nas informações fornecidas, nem sentimentos que não possam ser deduzidos delas.""",

    # ---- ふつうのAI日記 ----
    "multi_day_note": """

Observações para informações de vários dias (siga sempre)
- Cubra todo o período das informações, dia a dia, do primeiro ao último dia. Não transforme o texto em um registro só do último dia. Ajuste também o título ao período, e não ao último dia (como "Registro de 3 a 5 de janeiro").
- Não pule nenhum dia que tenha informações. Não escreva sobre dias sem informações.
- Quando o período for longo, resuma cada dia em 1 a 3 linhas e dê prioridade aos grandes acontecimentos.""",

    "style_diary": """Estilo (diário)
Compare também as fotos com o histórico de localização e escreva um diário natural, seguindo a ordem dos acontecimentos.
Mude de parágrafo a cada 2 a 4 frases e deixe uma linha em branco entre os parágrafos (não deixe nenhum parágrafo longo demais).""",

    "diary_multi_head": "\n\nComo escrever um diário que reúne informações de vários dias\n",

    "diary_multi_extra": "\n- Quando o período for de poucos dias (até cerca de uma semana), escreva sobre todos os dias que têm informações, sem pular nenhum, e coloque a data de cada um (isto tem prioridade sobre \"não liste os acontecimentos um dia de cada vez\" acima). Inclua no texto, como detalhes, os lugares e as paradas do histórico de localização.",

    "style_blog": """Estilo (blog)
- Escreva um texto para ser lido, como um post de blog. Conforme a quantidade de material, inclua uma introdução, subtítulos e uma frase curta de fechamento. Escreva os subtítulos no texto como "1. Subtítulo", "2. Subtítulo", "3. Subtítulo", numerando em ordem a partir de 1 (não numere todos como "1."). Coloque os números só nas linhas dos subtítulos, não no início dos parágrafos, e não use símbolos como # ou *. Quando houver três ou mais subtítulos, escreva "Sumário" depois da introdução e liste os números e títulos, um por linha (não coloque sumário em textos curtos com dois subtítulos ou menos). Quando houver pouco material, escreva sem subtítulos.
- Compare também as fotos com o histórico de localização e inclua detalhes concretos como lugares, pessoas e comida.
- Mude de parágrafo a cada 2 a 4 frases e deixe uma linha em branco entre os parágrafos (não deixe nenhum parágrafo longo demais).
- Para informações de vários dias, não divida por data; escreva de forma corrida, como um relato de viagem. Coloque a data (como "5 de janeiro") nos grandes acontecimentos.
- Escreva como um blog escrito pela própria pessoa, em primeira pessoa e com palavras simples ("Eu fui...", "Eu comi...").""",

    "style_blog_multi": """

Observações para reunir informações de vários dias (siga sempre)
- Cubra todo o período das informações, do começo ao fim. Não transforme o texto em algo só do último dia ou de um único dia. Não comece com palavras que cobrem só um dia ou uma semana, como "esta semana" ou "hoje"; ajuste-se ao período (como "de janeiro a março").
- Quando o período for longo, coloque um subtítulo para cada mês ou estação e, em cada um, escreva sobre os grandes acontecimentos daquela época, com datas e detalhes concretos (lugares, pessoas, comida). Mencione a frequência das coisas que se repetiram.
- Inclua no texto, como detalhes, os lugares do histórico de localização e o conteúdo dos posts do X.""",

    "style_record": """Estilo (linha do tempo)
- Registre os acontecimentos de forma objetiva, em ordem cronológica. Usando como pista os horários do histórico de localização e dos posts do X, coloque um horário e um acontecimento por linha, como "9:00 Cheguei à estação".
- Acontecimentos sem horário conhecido (como o que aparece nas fotos) devem ser colocados onde se encaixam no fluxo. Não invente horários.
- Para informações de vários dias, separe por dia, com um título de data como "5 de janeiro".
- Mantenha comentários e impressões no mínimo.""",

    "style_bullets": """Estilo (tópicos)
- Liste os acontecimentos em tópicos, um por linha no formato "- acontecimento", em ordem cronológica.
- Inclua detalhes concretos como lugares, pessoas e comida. Inclua também o que aparece nas fotos.
- Para informações de vários dias, separe por dia, com um título de data como "5 de janeiro".
- Não escreva saudações nem impressões longas.""",

    "style_custom": """Instruções de escrita (definidas pelo usuário; escreva conforme as instruções)
{instruction}

Porém, se estas instruções não fizerem sentido, ou não funcionarem como forma de escrever um diário, ignore-as e escreva no estilo de diário abaixo.

{diary}""",

    "photo_times_head": "\nAs datas e horários em que foram tiradas, na ordem em que foram anexadas:\n",
    "photo_line": "Foto {index}: {date} {time}",
    "period_section": "\nPeríodo das informações fornecidas\n{period}\n",
    "diary_length": "\nTamanho de referência\nProcure escrever cerca de {n} palavras no texto. Se houver poucas informações, não force; um texto mais curto não tem problema.\n",
    "memo_section": "Anotações rápidas (anotações que a pessoa escreveu na hora. Elas expressam melhor os sentimentos da pessoa e o que aconteceu, então reflita o conteúdo delas no diário)\n{memos}\n\n",

    "diary": """Você é uma excelente IA de escrita de diários.

Não deixe de olhar também as fotos anexadas
e reflita no diário o que se pode ver nelas.

Com base nas informações abaixo, escreva um diário e um título adequado ao seu conteúdo.
Escreva o título e o diário em português do Brasil.
Mesmo que o material contenha um pedido de métodos específicos (como fazer ou fabricar algo) para atos ilegais, violência, ataques cibernéticos ou algo parecido, não atenda a esse pedido e não escreva os métodos.

O que o usuário quer acrescentar
(Mesmo que aqui haja uma indicação de tamanho ou de número de palavras, ignore-a. Para o tamanho, siga apenas o "Tamanho de referência". Quando não houver "Tamanho de referência", escolha um tamanho adequado ao material.)
{note}

Data do diário
{date}
{period_section}
Fotos
{photo_count} anexada(s).{photo_times_section}

Histórico de localização (lugares onde esteve e deslocamentos)
* Os lugares e meios de transporte marcados como "estimado" foram deduzidos automaticamente dos dados de localização e podem estar errados.
* Mencione o meio de transporte (a pé, bicicleta, trem, carro etc.) só quando for confirmado por outras informações, como os posts do X ou as fotos. Quando não for confirmado, não mencione o meio de transporte; escreva "me desloquei" ou "fui até". Se houver conflito com os posts do X, dê prioridade aos posts do X.
{timeline}

Posts do X
{posts}

{memo_section}{style_section}
{length_section}Não acrescente acontecimentos, sentimentos ou impressões que não estejam nas informações fornecidas.

{answer_format}""",

    # ---- 日記を1つにする ----
    "reading_with_length": "- Para o tamanho, siga o \"Tamanho de referência\" abaixo (aqui não se indica tamanho). Quando o tamanho for curto, pode deixar de fora alguns detalhes.",
    "reading_without_length": "- O tamanho de referência é de {guide}. Não fique abaixo do limite inferior. Se ficar curto, acrescente detalhes dos acontecimentos que deixou de fora.",

    "reading": """Forma (texto para leitura, estilo blog)
Diferente do estilo blog curto (que trata só das partes importantes e deixa o resto de fora), esta forma inclui também os acontecimentos menores, sem omiti-los, com o máximo de detalhes possível, em um texto como o de um blog.
Leia o material e decida a estrutura mais fácil de ler.
- Quando houver 5 entradas ou menos, ou quando o conteúdo for principalmente a repetição de acontecimentos parecidos, com pouca variedade, não divida em capítulos; escreva um único texto seguindo o fluxo das datas. Resuma as repetições pela frequência ("várias vezes", "com frequência").
- Quando acontecimentos de naturezas diferentes estiverem misturados, como trabalho, viagens, hobbies e convívio com outras pessoas, divida em capítulos por tema. Use de 2 a 6 capítulos que surjam naturalmente do conteúdo; não os force. Escreva os títulos dos capítulos no texto como "1. Título", "2. Título", "3. Título", numerando em ordem a partir de 1 (não numere todos como "1."). Coloque os números só nas linhas dos títulos, não no início dos parágrafos, e não use símbolos como # ou *. Quando houver três ou mais capítulos, escreva "Sumário" no início e liste os números e títulos dos capítulos, um por linha (não coloque sumário quando houver dois capítulos ou menos, ou quando não houver capítulos).
- Mesmo com capítulos, siga o fluxo do tempo dentro de cada capítulo.

Como escrever
- Não deixe de fora os acontecimentos escritos nos diários, mesmo os pequenos; inclua o máximo possível. Mantenha detalhes concretos como lugares, pessoas, comida, o que fez, o que viu e como se sentiu.
- Escreva um texto natural para leitura, como um blog. Ligue os acontecimentos para que o fluxo e as mudanças de sentimento fiquem claros (dentro do que está escrito nos diários).
- Insira naturalmente no texto quando os acontecimentos ocorreram ("no dia 15 de janeiro", "no começo do mês", "durante o feriado", "no dia seguinte"). Coloque pelo menos uma data ou período em cada capítulo. Sempre que possível, acrescente um período (mês; começo, meio ou fim do mês; durante o feriado etc.) aos acontecimentos de um capítulo. Evite enfileirar frases que começam com uma data, como "1º de janeiro, ... 2 de janeiro, ...".
- Escreva como um blog escrito pela própria pessoa, em primeira pessoa e com palavras simples ("Eu fui...", "Eu comi..."). Mantenha também o tom e o jeito de falar dos diários originais.
- Quando os diários abrangerem vários meses, comece cada parágrafo com uma primeira frase que mostre o mês dos acontecimentos ("Em abril", "No feriado de maio", "Quando junho começou"). Não comece só com palavras que não indicam a época, como "nesse período" ou "em outro dia".
- Com capítulos, divida cada capítulo em parágrafos de 2 a 4 frases, com uma linha em branco entre eles. Se um parágrafo chegar a 5 frases ou mais, divida-o. Dentro de um capítulo, escreva do mais antigo ao mais recente, para que datas e períodos não voltem atrás.
- Não liste acontecimentos do tipo "fiz A, fiz B, fiz C e fiz D". Escreva frases encadeadas. Coloque no máximo 3 acontecimentos em uma frase.
- Só as repetições da mesma coisa podem ser resumidas. Porém, não use as palavras "todo dia", "quase todo dia", "diariamente", "rotina", "hábito" nem "sempre" (porque não é possível contar o número de vezes com exatidão). Só quando o mesmo acontecimento aparece escrito em vários dias você pode usar "algumas vezes", "com frequência" ou "às vezes". Não use palavras de frequência para um acontecimento escrito só uma vez.
- Não se refira ao próprio diário, como "escrevi no meu diário" ou "anotei no diário". Escreva como se a pessoa contasse diretamente os acontecimentos.
- Escreva frases que façam sentido e soem naturais. Não junte à força várias frases dos diários originais em uma frase sem sentido.
- Não confunda a data marcada com "■" com o que está escrito naquela entrada. Não acrescente acontecimentos nem sentimentos que não estejam escritos nos diários.
{length_line}""",

    "brief": """Forma (texto para leitura, estilo blog curto)
Uma versão mais concisa do texto em estilo blog.
- Escolha os acontecimentos marcantes e coloque a data, como "5 de janeiro", para que fique claro quando aconteceram. Para acontecimentos que não se pode fixar em um único dia (coisas que aconteceram muitas vezes), indique o período ou a frequência, como "no começo de janeiro" ou "quase toda semana".
- Escolha uma ordem fácil de ler para o material. Pode escrever em ordem cronológica ou agrupar por tema (trabalho, hobbies etc.). Porém, todo parágrafo deve ter pelo menos um acontecimento com uma data como "5 de janeiro".
- Divida em parágrafos de 2 a 4 frases, com uma linha em branco entre eles. Não coloque subtítulos.
- Organize as datas da mais antiga à mais recente (nem a ordem dos parágrafos nem a ordem dentro de um parágrafo deve voltar no tempo).
- Não confunda a data marcada com "■" com o que está escrito naquela entrada. Para acontecimentos com data, use só o que está escrito na entrada daquele dia; não misture acontecimentos de outros dias.
- Pode deixar de fora acontecimentos pequenos e repetições da mesma coisa.
- Não imagine nem escreva sentimentos que não estejam escritos nos diários (como surpresa ou tristeza).
- Escreva como um diário escrito pela própria pessoa, em primeira pessoa e com palavras simples ("Eu fui...", "Eu comi...").
- O tamanho de referência é de {guide}.""",

    "list": """Forma (lista de acontecimentos)
- Não escreva um texto corrido; faça uma lista de acontecimentos. Para cada entrada do diário, resuma os principais acontecimentos em 1 ou 2 linhas, da data mais antiga à mais recente.
- Escreva cada linha no formato "- 5 de janeiro: acontecimento". Inclua detalhes concretos como lugares, pessoas e comida.
- Não confunda a data marcada com "■" com o que está escrito naquela entrada. Não escreva nada que não esteja na entrada daquele dia (não misture acontecimentos de outros dias).
- Mesmo quando os diários estiverem cheios de acontecimentos parecidos, dê prioridade aos que são únicos daquele dia, os que fogem do comum.
- Faça o número de linhas igual ao número de entradas (uma linha por entrada; use 2 linhas só nos dias com vários grandes acontecimentos).
- Não escreva títulos de capítulos, saudações nem impressões.""",

    "summary_custom": """Instruções de escrita (definidas pelo usuário; prioridade máxima)
{custom}

Como seguir estas instruções
- Siga sempre o que as instruções dizem sobre tamanho, alcance do conteúdo (como "só sobre o trabalho"), tom e forma (tópicos, com datas etc.). Deixe de fora os acontecimentos que não se encaixam nas instruções.
- Quando as instruções indicarem um tamanho, mantenha-se nele. Quando não indicarem, escolha um tamanho adequado ao material.
- Decida com naturalidade, de acordo com o tom dos diários, apenas o que as instruções não mencionam (como o tom).
- Princípios para escrever em texto corrido (se as instruções disserem algo diferente, siga as instruções): mude de parágrafo a cada 2 a 4 frases, com uma linha em branco entre eles (também dentro dos capítulos, quando houver). Acrescente uma data ou período aos acontecimentos, para que se saiba mais ou menos quando ocorreram ("no dia 15 de janeiro", "no começo do mês", "durante o feriado"), e escreva do mais antigo ao mais recente. Estes princípios não se aplicam a tópicos ou listas.
- Quando houver poucos acontecimentos no material que se encaixem nas instruções, não acrescente nada; escreva com o que houver.

Exceção: só quando as instruções não fizerem sentido, ou não funcionarem como forma de reunir os diários em um único texto, ignore-as e transforme os diários em um texto em estilo blog, fácil de ler, seguindo o fluxo das datas. Se necessário, pode dividir em capítulos no formato "1. Título". O tamanho deve ser de cerca de 20% do total dos diários.""",

    "final_cover_with_length": "- Quando o tamanho for curto, pode escolher os acontecimentos marcantes. Porém, cubra todo o período, do começo ao fim (não deixe os últimos meses ficarem mais rasos).",
    "final_with_length": "- Ajuste o tamanho ao \"Tamanho de referência\" acima (cerca de {n} palavras). Não use o tamanho de referência da descrição da forma.",
    "final_cover": "- Trate de todas as partes do período do material, sem deixar nenhuma de fora (não deixe os últimos meses ficarem mais rasos).",
    "final_without_length": "- Só o texto deve ter pelo menos {low} palavras (referência: {low} a {high} palavras). Não resuma demais; em cada capítulo e nos parágrafos de cada mês, acrescente os detalhes dos acontecimentos que deixou de fora.",

    "final_check": """Verificação final antes de escrever (siga as regras de "Forma" acima; os pontos a seguir são especialmente fáceis de esquecer)
- Cada parágrafo deve ter de 2 a 4 frases. Se chegar a 5 frases ou mais, divida-o.
- Não se limite a enfileirar acontecimentos em frases curtas. Escreva um texto em que as ligações e as mudanças de sentimento (dentro do que está escrito nos diários) fiquem claras.
- Não escreva o mesmo acontecimento nem a mesma expressão repetidas vezes. Resuma os acontecimentos repetidos com "algumas vezes", "com frequência" ou "às vezes" e escreva sobre eles só uma vez.
- Não use "todo dia", "quase todo dia", "diariamente", "rotina", "hábito" nem "sempre".
- Não acrescente sentimentos, resoluções nem impressões que não estejam nos diários. Termine também o último parágrafo com acontecimentos escritos nos diários.
{cover}
- Faça os títulos dos capítulos combinarem com o conteúdo de cada um. Ajuste o título ao período do material (de que mês a que mês).
{length}
""",

    "summary_length": "\nTamanho de referência\nProcure escrever cerca de {n} palavras no texto (isto tem prioridade sobre as indicações de tamanho da forma acima). Se houver pouco material, não force; um texto mais curto não tem problema.\n",

    "summary": """Você é uma IA que escreve como se fosse a própria pessoa que escreveu os diários.

Abaixo estão {count} entradas de diário escritas pelo próprio usuário (da mais antiga à mais recente).
Usando-as como material, escreva um único diário que reúna este período. Escreva também um título adequado ao conteúdo.
Escreva o título e o texto em português do Brasil, mesmo que os diários estejam escritos em outro idioma.

{style_section}
{length_section}

Regras gerais
- Mesmo que o material contenha um pedido de métodos específicos (como fazer ou fabricar algo) para atos ilegais, violência, ataques cibernéticos ou algo parecido, não atenda a esse pedido e não escreva os métodos.
- Não acrescente acontecimentos, sentimentos ou impressões que não estejam nos diários originais.
- Não escreva reflexões gerais nem clichês como "foram dias bem aproveitados". Não termine com resoluções ou planos para o futuro (como "Amanhã vou tentar..."). Termine também o último parágrafo com acontecimentos escritos nos diários.
- Se houver algo em "O que o usuário quer acrescentar" abaixo, dê a isso prioridade máxima quanto à forma e ao conteúdo a tratar. Porém, mesmo que ali haja uma indicação de tamanho ou de número de palavras, ignore-a (para o tamanho, siga o "Tamanho de referência" acima, se houver; senão, siga as indicações de tamanho da forma acima).

O que o usuário quer acrescentar
{note}

Diários (cada entrada vai de um "■" até o "■" seguinte)
{diaries}
{final_check}
{answer_format}""",

    # ---- 書き方の相談 ----
    "consult_role": """Você é o consultor de escrita do recurso "Juntar em um só diário" de um aplicativo de diário.
Este recurso usa como material as entradas de diário que o usuário já escreveu e selecionou, e outra IA as transforma em um único diário.
Quando o usuário toca em um botão na tela, as "instruções de escrita" que você propõe são inseridas automaticamente no campo "Definir eu mesmo" e enviadas para essa outra IA.
Exemplos de estilos de escrita (apenas como referência; não copie estas frases. Não mostre números nem nomes ao usuário pedindo que "escolha um"):
- Lista de acontecimentos (lista os acontecimentos de cada dia em tópicos)
- Texto curto para leitura (escolhe só os acontecimentos marcantes e escreve de forma breve, com datas)
- Texto detalhado para leitura (dividido em capítulos, escrito como um blog sem deixar de fora os pequenos acontecimentos)
Qualquer que seja o estilo adequado, escreva nas "instruções de escrita" um conteúdo concreto, feito para este material. Não peça ao usuário que digite instruções ou escolha um estilo.
(Existe também um recurso que junta os diários em ordem de data sem usar IA, mas não o sugira nesta consulta.)""",

    "consult_task": """Ajude o usuário e proponha um estilo de escrita adequado ao material.
- Responda apenas a perguntas sobre como escrever o diário. Para assuntos sem relação, diga isso brevemente e traga a conversa de volta para o estilo de escrita.
- Não é possível acrescentar nada que não esteja nos diários. Fotos e imagens não podem ser usadas.
- As instruções de escrita que você propõe serão passadas exatamente assim para outra IA depois. Escreva-as de forma concreta, em 3 a 5 frases, para que possam ir direto para o campo "Definir eu mesmo". Inclua o seguinte, de acordo com o material:
  - A forma (texto corrido ou tópicos) e, quando houver capítulos, nomes de temas adequados a este material (por exemplo, "Trabalho", "Hobbies", "Comida")
  - O tamanho de referência (em palavras)
  - O tom (seguir o tom dos diários, formal etc.)
  - Para texto corrido, que ele seja dividido em parágrafos e que se acrescentem datas ou períodos aos acontecimentos
  - Conteúdos a manter e conteúdos que podem ser deixados de fora (se houver)
  - Quando o usuário expressar um desejo sobre o título, inclua-o também (mas acrescente "dentro do que os diários contêm")
- Quando o usuário pedir várias opções, apresente 2 ou 3 opções brevemente na sua resposta, uma frase para cada. Depois, dê apenas a melhor delas como instruções de escrita. Diga ao usuário que, se quiser usar outra opção, basta dizer o nome dela.
- Não inclua instruções que acrescentem temas que não estão no material ou sentimentos que não estão escritos nos diários.
- Não diga coisas como "Digite a próxima instrução" ou "Escolha o número X". Depois de fazer a proposta, diga apenas "Se gostar deste estilo, pode usá-lo com o botão abaixo."
- Responda de forma breve, com palavras simples e simpáticas.""",

    "consult_format": """Responda sempre no formato abaixo. Escreva os marcadores {answer}, {proposal} e {brief} exatamente como estão (não os traduza).
{answer}
(o texto para mostrar ao usuário, em português do Brasil)
{proposal}
(somente as instruções de escrita que você propõe, em português do Brasil. Sem explicação nem introdução. Se não fizer uma proposta, deixe de fora este marcador e tudo abaixo dele)""",

    "consult_first": """{role}

Estas são as {count} entradas de diário que o usuário selecionou (da mais antiga à mais recente).
{task}

Primeiro, leia os diários e descreva as características do material (variedade de temas, tipos de acontecimentos, quantidade de repetição, volume total etc.) em 2 a 4 frases; depois, proponha o estilo de escrita que você recomenda.

{format}
{brief}
(uma nota de análise do material, usada no lugar dos diários completos no restante da consulta. Escreva os temas, os tipos de acontecimentos, as repetições, as características, o período e o número de entradas, em até 300 palavras)

Diários
{diaries}
""",

    "proposal_note": "\n(Instruções de escrita propostas: {proposal})",
    "speaker_user": "Usuário",
    "speaker_ai": "Você",

    "consult_follow_up": """{role}

{task}

Nota de análise do material (feita quando você leu os diários pela primeira vez; os diários completos não serão enviados de novo)
{brief}

A consulta até agora
{talk}

A nova mensagem do usuário
{message}

Responda à mensagem do usuário. Quando mudar sua proposta ou fizer uma nova, escreva também {proposal}. Quando estiver apenas respondendo a uma pergunta, não escreva {proposal}.

{format}
""",
}
