import '../models/fitness_models.dart';

class ExerciseCatalogSeed {
  static const List<String> muscleGroups = [
    'Todos',
    'Pecho',
    'Espalda',
    'Hombros',
    'Cuádriceps',
    'Isquios y Glúteos',
    'Bíceps',
    'Tríceps',
    'Abdomen y Core',
    'Pantorrillas y Antebrazos',
    'Cardio / Funcional',
  ];

  static const List<String> equipmentTypes = [
    'Todos',
    'Barra',
    'Mancuernas',
    'Polea / Cable',
    'Máquina',
    'Multipower / Smith',
    'Barra EZ',
    'Peso Corporal',
    'Kettlebell / Disco',
    'Cardio / Ergómetro',
    'Funcional / Trineo / Saco',
  ];

  static final List<Exercise> initialExercises = [
    // =========================================================================
    // 1. PECHO (CHEST)
    // =========================================================================
    Exercise(
      name: 'Press de Banca Plano con Barra',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Tríceps, Deltoides Anterior',
      equipment: 'Barra',
      movementPattern: 'bench_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Acuéstate en el banco plano con los ojos bajo la barra y los pies firmes en el suelo.\n'
          '2. Retrae las escápulas (junta los omóplatos hacia atrás y abajo) y mantén un ligero arco lumbar natural.\n'
          '3. Toma la barra con un agarre algo mayor al ancho de los hombros.\n'
          '4. Inhala y baja la barra de forma controlada hacia la línea media-baja del pecho (esternón) con los codos a 45°-60°.\n'
          '5. Exhala y empuja la barra con fuerza hacia arriba hasta extender los brazos sin bloquear bruscamente los codos.',
      commonMistakes:
          'Abrir los codos a 90° (riesgo para el manguito rotador), rebotar la barra en el pecho o despegar los glúteos del banco.',
      externalMediaUrl: 'assets/webp/barbell_bench_press.webp',
    ),
    Exercise(
      name: 'Press de Banca Plano con Mancuernas',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Tríceps, Deltoides Anterior, Estabilizadores',
      equipment: 'Mancuernas',
      movementPattern: 'bench_press',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate en el borde del banco con las mancuernas apoyadas en los muslos y túmbate impulsándolas con las rodillas.\n'
          '2. Mantén las escápulas retraídas y las muñecas firmes alineadas sobre los codos.\n'
          '3. Baja las mancuernas a los lados del pecho logrando un estiramiento profundo y controlado.\n'
          '4. Empuja hacia arriba convergiendo ligeramente sin chocar las mancuernas arriba.',
      commonMistakes:
          'Chocar las mancuernas con fuerza en la cima perdiendo tensión en el pectoral o bajar con las muñecas dobladas.',
      externalMediaUrl: 'assets/webp/dumbbell_bench_press.webp',
    ),
    Exercise(
      name: 'Press Inclinado con Barra',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Haz Clavicular (Pecho Superior), Deltoides Anterior, Tríceps',
      equipment: 'Barra',
      movementPattern: 'incline_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Ajusta el banco a una inclinación entre 30° y 45°.\n'
          '2. Saca la barra del soporte y bájala de manera controlada hacia la parte superior del pecho (cerca de las clavículas).\n'
          '3. Mantén los antebrazos perpendiculares al suelo durante todo el recorrido.\n'
          '4. Empuja verticalmente exhalando al superar el punto de mayor dificultad.',
      commonMistakes:
          'Inclinación excesiva del banco (>60°) que transfiere todo el trabajo al hombro, o bajar la barra hacia el abdomen.',
      externalMediaUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Incline-Barbell-Bench-Press.gif',
    ),
    Exercise(
      name: 'Press Inclinado con Mancuernas',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Pecho Superior, Deltoides Anterior, Tríceps',
      equipment: 'Mancuernas',
      movementPattern: 'incline_press',
      difficulty: 'Principiante',
      instructions:
          '1. Ajusta el respaldo del banco a 30° (ideal para aislar el haz clavicular del pectoral).\n'
          '2. Desciende las mancuernas con los codos a unos 45° del torso hasta que queden a la altura de las clavículas.\n'
          '3. Empuja con control sintiendo la contracción en la parte alta del pecho.',
      commonMistakes:
          'Despegar la espalda alta del respaldo al empujar o acortar el rango de descenso.',
      externalMediaUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Incline-Dumbbell-Press.gif',
    ),
    Exercise(
      name: 'Press Declinado con Barra',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Pectoral Inferior, Tríceps',
      equipment: 'Barra',
      movementPattern: 'bench_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Asegura los pies en los rodillos del banco declinado (-15° a -30°).\n'
          '2. Baja la barra hacia la parte inferior del esternón manteniendo los omóplatos juntos.\n'
          '3. Empuja de forma explosiva y controlada hacia la posición inicial.',
      commonMistakes:
          'Bajar la barra hacia el cuello (muy peligroso); siempre debe dirigirse a la línea baja del pecho.',
    ),
    Exercise(
      name: 'Press de Pecho en Máquina Convergente (Chest Press)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Tríceps, Deltoides Anterior',
      equipment: 'Máquina',
      movementPattern: 'bench_press',
      difficulty: 'Principiante',
      instructions:
          '1. Ajusta el asiento para que los agarres queden a la altura media del pecho.\n'
          '2. Pega bien la espalda al respaldo y retrae las escápulas.\n'
          '3. Empuja las palancas hacia adelante exhalando y regresa lento sin que las placas choquen.',
      commonMistakes:
          'Adelantar los hombros al final del empuje quitando tensión al pectoral.',
      externalMediaUrl: 'assets/webp/chest_press_machine.webp',
    ),
    Exercise(
      name: 'Press Inclinado en Multipower (Máquina Smith)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Pectoral Superior, Tríceps',
      equipment: 'Multipower / Smith',
      movementPattern: 'incline_press',
      difficulty: 'Principiante',
      instructions:
          '1. Coloca un banco inclinado (30°-45°) centrado bajo la barra guiada de la Multipower.\n'
          '2. Verifica que al bajar la barra llegue a la zona alta del pecho (dos dedos bajo la clavícula).\n'
          '3. Desbloquea los seguros girando las muñecas, baja lento en 2-3 segundos y empuja con firmeza.',
      commonMistakes:
          'Ubicar el banco demasiado adelante o atrás forzando la trayectoria del hombro.',
    ),
    Exercise(
      name: 'Aperturas con Mancuernas en Banco Plano',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Deltoides Anterior, Bíceps (estabilizador)',
      equipment: 'Mancuernas',
      movementPattern: 'fly',
      difficulty: 'Principiante',
      instructions:
          '1. Acuéstate en el banco con las mancuernas sobre el pecho y palmas enfrentadas.\n'
          '2. Mantén una ligera flexión fija en los codos (como si abrazaras un árbol ancho).\n'
          '3. Abre los brazos en un arco amplio hasta sentir el estiramiento pectoral a la altura del torso.\n'
          '4. Cierra el arco usando el pecho para volver arriba.',
      commonMistakes:
          'Convertir el ejercicio en un press doblando demasiado los codos o bajar más allá de la capacidad articular del hombro.',
      externalMediaUrl: 'assets/webp/dumbbell_fly.webp',
    ),
    Exercise(
      name: 'Cruce de Poleas Altas (Cable Crossover)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Pectoral Inferior e Interno, Deltoides Anterior',
      equipment: 'Polea / Cable',
      movementPattern: 'fly',
      difficulty: 'Intermedio',
      instructions:
          '1. Coloca las poleas en la posición alta, toma los estribos y da un paso al frente para crear tensión.\n'
          '2. Inclina ligeramente el torso hacia adelante manteniendo el abdomen firme.\n'
          '3. Lleva las manos en arco hacia abajo y al centro hasta que se junten frente a la cadera, apretando 1 segundo.',
      commonMistakes:
          'Balancear el cuerpo para mover más peso o empujar con los tríceps en lugar de aducir los brazos.',
      externalMediaUrl: 'assets/webp/cable_crossover.webp',
    ),
    Exercise(
      name: 'Cruce de Poleas Bajas (Ascendente para Pecho Superior)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Haz Clavicular, Deltoides Anterior',
      equipment: 'Polea / Cable',
      movementPattern: 'fly',
      difficulty: 'Intermedio',
      instructions:
          '1. Fija las poleas en el punto más bajo y toma los agarres con las palmas mirando hacia adelante/arriba.\n'
          '2. Con los codos levemente flexionados, eleva los brazos en diagonal hacia el centro a la altura del mentón.\n'
          '3. Contrae el pecho superior y desciende con control.',
      commonMistakes:
          'Flexionar los codos como si fuera un curl de bíceps en lugar de mantener el brazo semirrígido.',
    ),
    Exercise(
      name: 'Aperturas en Máquina Contractora (Pec Deck / Mariposa)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Deltoides Anterior',
      equipment: 'Máquina',
      movementPattern: 'fly',
      difficulty: 'Principiante',
      instructions:
          '1. Ajusta el asiento para que los brazos queden paralelos al suelo al tomar los manerales.\n'
          '2. Cierra los brazos hacia el centro concentrándote en juntar los codos, sostén 1 segundo la contracción máxima.\n'
          '3. Regresa despacio hasta sentir el estiramiento del pectoral.',
      commonMistakes:
          'Encoger los trapecios o despegar la espalda del respaldo.',
      externalMediaUrl: 'assets/webp/pec_deck.webp',
    ),
    Exercise(
      name: 'Fondos en Paralelas para Pecho (Dips)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Tríceps, Deltoides Anterior',
      equipment: 'Peso Corporal',
      movementPattern: 'bench_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Sujétate en las barras paralelas e inclina el torso unos 30° hacia adelante.\n'
          '2. Baja doblando los codos ligeramente hacia afuera hasta que los hombros queden al nivel de los codos.\n'
          '3. Empuja con fuerza manteniendo la inclinación para enfatizar el pectoral inferior.',
      commonMistakes:
          'Mantener el torso totalmente vertical (enfatiza solo tríceps) o bajar con rebote brusco.',
      externalMediaUrl: 'assets/webp/chest_dips.webp',
    ),
    Exercise(
      name: 'Flexiones de Brazos (Push-Ups)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Tríceps, Deltoides Anterior, Core',
      equipment: 'Peso Corporal',
      movementPattern: 'bench_press',
      difficulty: 'Principiante',
      instructions:
          '1. Coloca las manos ligeramente más anchas que los hombros y el cuerpo en línea recta desde la cabeza a los talones.\n'
          '2. Baja el pecho hasta casi rozar el suelo con los codos a 45°.\n'
          '3. Empuja el suelo hasta extender los brazos manteniendo el abdomen y glúteos contraídos.',
      commonMistakes:
          'Dejar caer la cadera arqueando la zona lumbar o levantar demasiado los glúteos.',
      externalMediaUrl: 'assets/webp/push_ups.webp',
    ),

    // =========================================================================
    // 2. ESPALDA (BACK)
    // =========================================================================
    Exercise(
      name: 'Dominadas Pronas (Pull-Ups)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Bíceps, Braquial, Romboides, Core',
      equipment: 'Peso Corporal',
      movementPattern: 'lat_pulldown',
      difficulty: 'Avanzado',
      instructions:
          '1. Cuelga de la barra fija con agarre prono (palmas hacia adelante) algo más ancho que los hombros.\n'
          '2. Inicia el movimiento deprimiendo las escápulas (hombros lejos de las orejas).\n'
          '3. Tira llevando los codos hacia abajo y al costado del torso hasta pasar la barbilla sobre la barra.\n'
          '4. Baja de forma controlada hasta extender los brazos por completo.',
      commonMistakes:
          'Balancear las piernas (kipping involuntario), acortar el recorrido a la mitad o encoger los hombros.',
      externalMediaUrl: 'assets/webp/pull_ups.webp',
    ),
    Exercise(
      name: 'Jalón al Pecho en Polea Alta (Agarre Ancho)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Bíceps, Redondo Mayor, Romboides',
      equipment: 'Polea / Cable',
      movementPattern: 'lat_pulldown',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate y ajusta las almohadillas sobre los muslos para no levantarte con el peso.\n'
          '2. Sujeta la barra larga en pronación más ancho que los hombros.\n'
          '3. Inclina el torso apenas 10°-15° atrás, saca pecho y lleva la barra hacia la parte superior del pecho tirando con los codos hacia el suelo.\n'
          '4. Controla la subida sintiendo cómo se estiran los dorsales.',
      commonMistakes:
          'Tirar de la barra tras la nuca (lesivo para cervicales y hombros) o columpiarse hacia atrás con la espalda baja.',
      externalMediaUrl: 'assets/webp/lat_pulldown.webp',
    ),
    Exercise(
      name: 'Jalón al Pecho con Agarre Neutro / Triángulo (Close-Grip)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Dorsal Ancho Inferior, Bíceps, Braquiorradial',
      equipment: 'Polea / Cable',
      movementPattern: 'lat_pulldown',
      difficulty: 'Principiante',
      instructions:
          '1. Coloca el maneral en V (triángulo) en la polea alta.\n'
          '2. Saca el pecho y tira del agarre hacia el esternón manteniendo los codos pegados al cuerpo.\n'
          '3. Aprieta los dorsales en la parte baja 1 segundo y retorna estirando por completo.',
      commonMistakes:
          'Encorvar los hombros hacia adelante al final del recorrido.',
    ),
    Exercise(
      name: 'Remo con Barra Inclinado (Agarre Prono o Supino)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Romboides, Trapecio Medio, Deltoides Posterior, Erectores Espinales',
      equipment: 'Barra',
      movementPattern: 'row',
      difficulty: 'Intermedio',
      instructions:
          '1. De pie con rodillas semiflexionadas, inclina el torso hacia adelante (45° a 70°) manteniendo la espalda totalmente neutra.\n'
          '2. Sujeta la barra y tira de ella hacia la línea del ombligo/abdomen superior llevando los codos hacia atrás.\n'
          '3. Junta las escápulas arriba y baja la barra sin perder la postura lumbar.',
      commonMistakes:
          'Redondear la espalda baja o levantarse excesivamente convirtiéndolo en un encogimiento con impulso.',
      externalMediaUrl: 'assets/webp/barbell_row.webp',
    ),
    Exercise(
      name: 'Remo Pendlay con Barra',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Dorsales, Trapecios, Lumbares, Glúteos',
      equipment: 'Barra',
      movementPattern: 'row',
      difficulty: 'Avanzado',
      instructions:
          '1. Coloca el torso paralelo al suelo (90°) con la barra reposando en el suelo en cada repetición.\n'
          '2. Tira de forma explosiva de la barra hacia la parte baja del pecho/abdomen alto sin levantar el torso.\n'
          '3. Apoya la barra por completo en el suelo antes de la siguiente repetición.',
      commonMistakes:
          'Elevar los hombros y la cadera para ayudar a despegar la barra.',
    ),
    Exercise(
      name: 'Remo Unilateral con Mancuerna (Serrucho)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Dorsal Ancho, Redondo Mayor, Bíceps, Deltoides Posterior',
      equipment: 'Mancuernas',
      movementPattern: 'row',
      difficulty: 'Principiante',
      instructions:
          '1. Apoya una mano y rodilla en el banco o mantente en trípode con la espalda plana.\n'
          '2. Toma la mancuerna con el brazo libre y llévala en arco hacia el bolsillo de la cadera (no hacia el hombro).\n'
          '3. Desciende estirando el dorsal sin rotar excesivamente el tronco.',
      commonMistakes:
          'Tirar recto hacia el hombro trabajando solo el bíceps o girar violentamente el torso.',
      externalMediaUrl: 'assets/webp/single_arm_db_row.webp',
    ),
    Exercise(
      name: 'Remo en Polea Baja Sentado (Gironda)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Romboides, Trapecio Medio, Dorsal Ancho, Bíceps',
      equipment: 'Polea / Cable',
      movementPattern: 'row',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate con los pies en las plataformas, rodillas semiflexionadas y torso erguido.\n'
          '2. Tira del maneral hacia el abdomen juntando fuerte los omóplatos y sacando pecho.\n'
          '3. Extiende los brazos de regreso manteniendo la columna neutra.',
      commonMistakes:
          'Balancear el tronco adelante y atrás usando la inercia lumbar en cada repetición.',
      externalMediaUrl: 'assets/webp/seated_cable_row.webp',
    ),
    Exercise(
      name: 'Remo en Barra T o Máquina con Apoyo al Pecho',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Espalda Alta, Romboides, Dorsal Ancho',
      equipment: 'Máquina',
      movementPattern: 'row',
      difficulty: 'Intermedio',
      instructions:
          '1. Apoya el pecho en la almohadilla (o inclínate sobre la barra T con espalda recta).\n'
          '2. Tira de los agarres hacia atrás retrayendo al máximo las escápulas.\n'
          '3. Pausa medio segundo en la contracción y baja lento.',
      commonMistakes:
          'Despegar el pecho del soporte para tirar con impulso.',
      externalMediaUrl: 'assets/webp/tbar_row.webp',
    ),
    Exercise(
      name: 'Pull-Over en Polea Alta con Brazos Rectos',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Dorsal Ancho (Aislamiento), Cabeza Larga del Tríceps, Serrato',
      equipment: 'Polea / Cable',
      movementPattern: 'lat_pulldown',
      difficulty: 'Principiante',
      instructions:
          '1. De pie frente a una polea alta con barra recta o soga, inclina el torso unos 30°.\n'
          '2. Con los brazos casi extendidos (ligera flexión fija en codos), baja la barra en arco hasta los muslos.\n'
          '3. Siente la contracción pura del dorsal sin involucrar los bíceps y sube con control.',
      commonMistakes:
          'Flexionar y extender los codos convirtiendo el ejercicio en una extensión de tríceps.',
      externalMediaUrl: 'assets/webp/straight_arm_pulldown.webp',
    ),
    Exercise(
      name: 'Encogimientos de Hombros con Mancuernas o Barra (Shrugs)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Trapecio Superior, Elevador de la Escápula',
      equipment: 'Mancuernas',
      movementPattern: 'shrug',
      difficulty: 'Principiante',
      instructions:
          '1. De pie con mancuernas a los lados o barra al frente, brazos completamente extendidos.\n'
          '2. Eleva los hombros en línea recta hacia las orejas lo más alto posible y mantén 1-2 segundos.\n'
          '3. Baja lentamente dejando estirar el trapecio.',
      commonMistakes:
          'Hacer círculos con los hombros (no aporta beneficio y sobrecarga la articulación) o doblar los codos.',
      externalMediaUrl: 'assets/webp/dumbbell_shrugs.webp',
    ),

    // =========================================================================
    // 3. HOMBROS (SHOULDERS)
    // =========================================================================
    Exercise(
      name: 'Press Militar con Barra de Pie o Sentado (Overhead Press)',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides Anterior y Lateral, Tríceps, Core, Pecho Superior',
      equipment: 'Barra',
      movementPattern: 'overhead_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Coloca la barra sobre la parte alta del pecho/clavículas con agarre ligeramente mayor al ancho de hombros.\n'
          '2. Contrae abdomen y glúteos para proteger la zona lumbar.\n'
          '3. Empuja la barra verticalmente pasando cerca del rostro y mete ligeramente la cabeza bajo la barra al bloquear arriba.\n'
          '4. Baja con control hasta las clavículas.',
      commonMistakes:
          'Hiperextender la espalda baja como si fuera un press inclinado o dejar los codos abiertos hacia atrás.',
      externalMediaUrl: 'assets/webp/overhead_press.webp',
    ),
    Exercise(
      name: 'Press de Hombros Sentado con Mancuernas',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides Anterior y Medio, Tríceps',
      equipment: 'Mancuernas',
      movementPattern: 'overhead_press',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate en un banco con respaldo a 75°-85° y lleva las mancuernas a la altura de las orejas.\n'
          '2. Mantén los codos ligeramente adelantados respecto al plano del cuerpo (plano escapular, ~30°).\n'
          '3. Empuja las mancuernas hacia arriba hasta casi tocarse y baja de manera fluida.',
      commonMistakes:
          'Bajar solo hasta la mitad o chocar fuertemente las mancuernas arriba.',
      externalMediaUrl: 'assets/webp/dumbbell_shoulder_press.webp',
    ),
    Exercise(
      name: 'Press Arnold con Mancuernas',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Las 3 cabezas del Deltoides, Tríceps',
      equipment: 'Mancuernas',
      movementPattern: 'overhead_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Inicia sentado con las mancuernas frente al mentón y las palmas mirando hacia ti (supinación).\n'
          '2. Mientras empujas hacia arriba, abre los codos y gira las muñecas hasta que las palmas miren al frente en la cima.\n'
          '3. Invierte el giro suavemente al descender.',
      commonMistakes:
          'Hacer el giro de forma brusca abajo sin coordinarlo con el empuje vertical.',
      externalMediaUrl: 'assets/webp/arnold_press.webp',
    ),
    Exercise(
      name: 'Press de Hombros en Máquina',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Tríceps, Deltoides Anterior',
      equipment: 'Máquina',
      movementPattern: 'overhead_press',
      difficulty: 'Principiante',
      instructions:
          '1. Ajusta el asiento para que los manerales queden a la altura de los hombros.\n'
          '2. Empuja hacia arriba sin despegar la espalda del respaldo y desciende controlando el peso.',
      commonMistakes:
          'Dejar caer el peso rápido en la fase excéntrica.',
    ),
    Exercise(
      name: 'Elevaciones Laterales con Mancuernas',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides Lateral (Medio), Supraespinoso',
      equipment: 'Mancuernas',
      movementPattern: 'lateral_raise',
      difficulty: 'Principiante',
      instructions:
          '1. De pie con el torso apenas inclinado hacia adelante y codos con ligera flexión fija.\n'
          '2. Eleva los brazos hacia los lados y ligeramente hacia adelante (plano escapular) pensando en alejar las mancuernas de ti.\n'
          '3. Sube hasta la línea de los hombros con los codos liderando el movimiento y baja lento.',
      commonMistakes:
          'Usar demasiado peso balanceando la espalda o encoger los trapecios hacia las orejas.',
      externalMediaUrl: 'assets/webp/lateral_raises.webp',
    ),
    Exercise(
      name: 'Elevaciones Laterales en Polea Baja (Unilateral)',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides Lateral (Tensión Constante)',
      equipment: 'Polea / Cable',
      movementPattern: 'lateral_raise',
      difficulty: 'Intermedio',
      instructions:
          '1. Sitúate de lado a una polea baja (o con el cable pasando por detrás del cuerpo).\n'
          '2. Eleva el brazo lateralmente hasta la altura del hombro manteniendo tensión desde el primer centímetro.\n'
          '3. Haz una breve pausa arriba y desciende en 2-3 segundos.',
      commonMistakes:
          'Dejarse arrastrar por el cable en la bajada.',
      externalMediaUrl: 'assets/webp/cable_lateral_raise.webp',
    ),
    Exercise(
      name: 'Pájaros con Mancuernas (Elevaciones Posteriores Inclinado)',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides Posterior, Romboides, Trapecio Medio',
      equipment: 'Mancuernas',
      movementPattern: 'lateral_raise',
      difficulty: 'Intermedio',
      instructions:
          '1. Inclina el torso casi paralelo al suelo (o apoya el pecho en un banco inclinado).\n'
          '2. Eleva las mancuernas hacia afuera y atrás buscando trabajar la cara posterior del hombro.\n'
          '3. Evita juntar las escápulas en exceso para que el deltoides posterior lleve el protagonismo.',
      commonMistakes:
          'Levantar el tronco en cada repetición o tirar hacia las caderas como un remo.',
      externalMediaUrl: 'assets/webp/rear_delt_fly.webp',
    ),
    Exercise(
      name: 'Face Pull en Polea con Soga (Tirón a la Cara)',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides Posterior, Manguito Rotador, Trapecio Medio/Inferior',
      equipment: 'Polea / Cable',
      movementPattern: 'row',
      difficulty: 'Principiante',
      instructions:
          '1. Fija la cuerda en una polea a la altura del rostro o superior.\n'
          '2. Tira de los extremos de la cuerda hacia las orejas/frente separando las manos y haciendo rotación externa de hombros (terminar en pose de doble bíceps).\n'
          '3. Sostén 1 segundo atrás y regresa con control.',
      commonMistakes:
          'Cargar demasiado peso e inclinarse hacia atrás tirando hacia el pecho en lugar de hacia la cara.',
      externalMediaUrl: 'assets/webp/face_pull.webp',
    ),
    Exercise(
      name: 'Elevaciones Frontales con Mancuernas o Barra',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides Anterior, Haz Clavicular',
      equipment: 'Mancuernas',
      movementPattern: 'lateral_raise',
      difficulty: 'Principiante',
      instructions:
          '1. De pie con las mancuernas frente a los muslos.\n'
          '2. Eleva los brazos al frente hasta la altura de los ojos manteniendo el abdomen firme.\n'
          '3. Desciende despacio sin columpiar la cadera.',
      commonMistakes:
          'Balancear el cuerpo hacia atrás para subir el peso.',
    ),

    // =========================================================================
    // 4. PIERNA - CUÁDRICEPS (QUADS)
    // =========================================================================
    Exercise(
      name: 'Sentadilla Libre con Barra (Back Squat)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Aductores, Erectores Espinales, Core',
      equipment: 'Barra',
      movementPattern: 'squat',
      difficulty: 'Intermedio',
      instructions:
          '1. Apoya la barra sobre los trapecios (barra alta) o deltoides posteriores (barra baja).\n'
          '2. Separa los pies al ancho de los hombros con las puntas ligeramente hacia afuera (15°-30°).\n'
          '3. Toma aire profundo (maniobra de Valsalva / bracing abdominal) y flexiona rodillas y caderas en simultáneo.\n'
          '4. Baja hasta romper el paralelo (o según tu movilidad manteniendo espalda neutra) con las rodillas siguiendo la dirección de las puntas de los pies.\n'
          '5. Empuja el suelo con toda la planta del pie para subir.',
      commonMistakes:
          'Colapso de rodillas hacia adentro (valgo de rodilla), levantar los talones o redondear la zona lumbar abajo (butt wink excesivo).',
      externalMediaUrl: 'assets/webp/barbell_back_squat.webp',
    ),
    Exercise(
      name: 'Sentadilla Frontal con Barra (Front Squat)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Core, Espalda Alta, Glúteos',
      equipment: 'Barra',
      movementPattern: 'squat',
      difficulty: 'Avanzado',
      instructions:
          '1. Apoya la barra sobre los deltoides anteriores usando agarre olímpico (codos altos) o cruzado.\n'
          '2. Mantén el pecho erguido y los codos apuntando al frente durante todo el descenso.\n'
          '3. Baja profundo enfatizando la flexión de rodilla y sube manteniendo la verticalidad del torso.',
      commonMistakes:
          'Dejar caer los codos haciendo que el tronco se venza hacia adelante.',
    ),
    Exercise(
      name: 'Sentadilla en Multipower (Máquina Smith)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos',
      equipment: 'Multipower / Smith',
      movementPattern: 'squat',
      difficulty: 'Principiante',
      instructions:
          '1. Colócate bajo la barra guiada y adelanta ligeramente los pies respecto a la línea de la barra.\n'
          '2. Desbloquea la barra, baja con la espalda estable hasta 90° o más y sube sin bloquear bruscamente las rodillas.',
      commonMistakes:
          'Poner los pies demasiado atrás forzando la articulación de la rodilla sin estabilidad.',
    ),
    Exercise(
      name: 'Sentadilla Hack en Máquina (Hack Squat)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos',
      equipment: 'Máquina',
      movementPattern: 'squat',
      difficulty: 'Intermedio',
      instructions:
          '1. Apoya toda la espalda y la cadera firmemente contra el respaldo de la máquina Hack.\n'
          '2. Coloca los pies en la parte media-baja de la plataforma para mayor énfasis en cuádriceps.\n'
          '3. Quita los seguros y desciende profundo de manera controlada sin despegar la zona lumbar.\n'
          '4. Empuja la plataforma hacia arriba.',
      commonMistakes:
          'Despegar los glúteos del respaldo en la parte baja o rebotar en el fondo.',
      externalMediaUrl: 'assets/webp/hack_squat.webp',
    ),
    Exercise(
      name: 'Prensa de Piernas 45° (Leg Press)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Aductores',
      equipment: 'Máquina',
      movementPattern: 'squat',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate en la prensa apoyando bien el sacro y la espalda baja contra el respaldo.\n'
          '2. Ubica los pies al ancho de caderas en la plataforma y libera los topes.\n'
          '3. Baja el carro flexionando las rodillas hacia el pecho hasta donde tu cadera no se levante del asiento.\n'
          '4. Empuja con fuerza sin llegar a trabar por completo las rodillas (hiperextensión).',
      commonMistakes:
          'Bloquear las rodillas con cargas pesadas (muy peligroso) o empujar ayudándose con las manos en las rodillas.',
      externalMediaUrl: 'assets/webp/leg_press.webp',
    ),
    Exercise(
      name: 'Sentadilla Búlgara con Mancuernas o Barra',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteo Mayor y Medio, Isquiotibiales',
      equipment: 'Mancuernas',
      movementPattern: 'lunge',
      difficulty: 'Intermedio',
      instructions:
          '1. Apoya el empeine de un pie atrás sobre un banco plano y da un paso adelante con la pierna de trabajo.\n'
          '2. Para enfatizar cuádriceps mantén el torso más vertical; para enfatizar glúteo inclina ligeramente el torso hacia adelante.\n'
          '3. Baja hasta que la rodilla trasera quede cerca del suelo y empuja con la pierna delantera.',
      commonMistakes:
          'Hacer fuerza con la pierna trasera apoyada en el banco en vez de concentrar el 90% del peso en la delantera.',
      externalMediaUrl: 'assets/webp/bulgarian_split_squat.webp',
    ),
    Exercise(
      name: 'Zancadas / Estocadas con Mancuernas o Barra (Lunges)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Core',
      equipment: 'Mancuernas',
      movementPattern: 'lunge',
      difficulty: 'Principiante',
      instructions:
          '1. De pie con mancuernas a los lados, da un paso firme hacia adelante (o atrás).\n'
          '2. Desciende verticalmente hasta que ambas rodillas formen ángulos de ~90°.\n'
          '3. Impúlsate con el talón delantero para volver o avanzar al siguiente paso.',
      commonMistakes:
          'Caminar en línea recta como en una cuerda floja (pierdes equilibrio); mantén los pies al ancho de caderas.',
      externalMediaUrl: 'assets/webp/dumbbell_lunges.webp',
    ),
    Exercise(
      name: 'Extensiones de Cuádriceps en Máquina (Leg Extension)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Recto Femoral, Vasto Lateral, Medial e Intermedio',
      equipment: 'Máquina',
      movementPattern: 'leg_extension',
      difficulty: 'Principiante',
      instructions:
          '1. Ajusta el respaldo para que la parte posterior de tus rodillas coincida con el eje de giro del asiento.\n'
          '2. Coloca el rodillo acolchado justo encima de los tobillos y sujeta los agarres laterales.\n'
          '3. Extiende las piernas por completo, sostén 1 segundo apretando los cuádriceps arriba y baja lento.',
      commonMistakes:
          'Patear el peso con impulso y levantar los glúteos del asiento.',
      externalMediaUrl: 'assets/webp/leg_extension.webp',
    ),
    Exercise(
      name: 'Sentadilla Goblet con Mancuerna o Kettlebell',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Core, Espalda Alta',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'squat',
      difficulty: 'Principiante',
      instructions:
          '1. Sujeta una mancuerna vertical o kettlebell pegada al pecho con ambas manos.\n'
          '2. Baja en sentadilla profunda manteniendo el pecho alto y los codos por dentro de las rodillas.\n'
          '3. Sube empujando el suelo con firmeza.',
      commonMistakes:
          'Alejar la pesa del pecho fatigando los brazos y la espalda baja.',
    ),
    Exercise(
      name: 'Sentadilla Isométrica en Pared (Wall Sit)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Core (Tensión Isométrica)',
      equipment: 'Peso Corporal',
      movementPattern: 'isometric_squat',
      difficulty: 'Principiante',
      instructions:
          '1. Apoya toda la espalda y la cabeza contra una pared firme.\n'
          '2. Deslízate hacia abajo y adelanta los pies hasta que las caderas y las rodillas formen un ángulo exacto de 90° (muslos paralelos al suelo).\n'
          '3. Mantén las manos a los costados o cruzadas en el pecho (sin apoyarte en los muslos) y sostén la contracción isométrica durante el tiempo objetivo.',
      commonMistakes:
          'Empujar los muslos con las manos quitando carga a los cuádriceps o dejar que las rodillas sobrepasen en exceso la punta de los pies.',
      externalMediaUrl: 'assets/webp/wall_sit.webp',
    ),
    Exercise(
      name: 'Sentadillas con Empuje (Thrusters con Mancuernas o Barra)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Hombros (Deltoides), Tríceps, Glúteos, Core',
      equipment: 'Mancuernas',
      movementPattern: 'thruster',
      difficulty: 'Intermedio',
      instructions:
          '1. Sostén las mancuernas o la barra a la altura de los hombros (posición de rack frontal) con los codos hacia adelante.\n'
          '2. Realiza una sentadilla profunda manteniendo el torso erguido y el abdomen firme.\n'
          '3. Sube de forma potente extendiendo rodillas y caderas y aprovecha ese mismo impulso para empujar el peso verticalmente sobre la cabeza en un solo movimiento fluido.\n'
          '4. Baja el peso a los hombros controladamente mientras encadenas la siguiente sentadilla.',
      commonMistakes:
          'Separar la sentadilla y el press militar en dos movimientos desconectados perdiendo la transferencia de potencia de las piernas.',
      externalMediaUrl: 'assets/webp/thrusters.webp',
    ),

    // =========================================================================
    // 5. PIERNA - ISQUIOTIBIALES Y GLÚTEOS (HAMSTRINGS & GLUTES)
    // =========================================================================
    Exercise(
      name: 'Peso Muerto Convencional o Sumo con Barra',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Erectores Espinales, Dorsales, Trapecios, Cuádriceps, Antebrazos',
      equipment: 'Barra',
      movementPattern: 'deadlift',
      difficulty: 'Avanzado',
      instructions:
          '1. Acércate a la barra hasta que quede sobre la mitad de tus pies (a 2-3 cm de las tibias).\n'
          '2. Toma la barra fuera de las piernas (convencional) o por dentro con pies anchos (sumo).\n'
          '3. Baja la cadera hasta que las tibias toquen la barra, saca pecho, tensa los dorsales ("quita la holgura" de la barra) y mantén columna neutra.\n'
          '4. Empuja el suelo con las piernas mientras extiendes cadera y rodillas al unísono con la barra pegada al cuerpo.',
      commonMistakes:
          'Arquear la espalda baja ("perro asustado"), despegar la barra de las piernas o hiperextender la columna al final.',
      externalMediaUrl: 'assets/webp/barbell_deadlift.webp',
    ),
    Exercise(
      name: 'Peso Muerto Rumano con Barra (RDL)',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Glúteo Mayor, Erectores Espinales',
      equipment: 'Barra',
      movementPattern: 'deadlift',
      difficulty: 'Intermedio',
      instructions:
          '1. Inicia de pie sosteniendo la barra pegada a los muslos.\n'
          '2. Desbloquea las rodillas con una flexión mínima (15°-20°) que se mantendrá fija.\n'
          '3. Lleva la cadera hacia atrás (bisagra de cadera) deslizando la barra por los muslos y tibias hasta sentir el máximo estiramiento en los isquiotibiales (usualmente a mitad de tibia).\n'
          '4. Extiende la cadera contrayendo glúteos e isquios para volver arriba.',
      commonMistakes:
          'Bajar hasta el suelo doblando la espalda baja en lugar de detenerse cuando la cadera deja de ir hacia atrás.',
      externalMediaUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Romanian-Deadlift.gif',
    ),
    Exercise(
      name: 'Peso Muerto Rumano con Mancuernas',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Glúteos, Zona Lumbar',
      equipment: 'Mancuernas',
      movementPattern: 'deadlift',
      difficulty: 'Principiante',
      instructions:
          '1. Sostén las mancuernas frente a los muslos con hombros retraídos.\n'
          '2. Empuja los glúteos hacia la pared de atrás manteniendo las mancuernas rozando las piernas.\n'
          '3. Sube extendiendo la cadera con fuerza.',
      commonMistakes:
          'Alejar las mancuernas hacia adelante sobrecargando los lumbares.',
      externalMediaUrl: 'assets/webp/dumbbell_rdl.webp',
    ),
    Exercise(
      name: 'Hip Thrust con Barra (Empuje de Cadera)',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Glúteo Mayor (Máxima Activación), Isquiotibiales, Cuádriceps',
      equipment: 'Barra',
      movementPattern: 'hip_thrust',
      difficulty: 'Intermedio',
      instructions:
          '1. Apoya la zona inferior de las escápulas en el borde de un banco estable y coloca la barra con almohadilla sobre la pelvis.\n'
          '2. Ubica los pies de forma que al subir las tibias queden completamente verticales (rodillas a 90°).\n'
          '3. Empuja con los talones elevando la cadera hasta quedar paralelo al suelo, mantén la mirada al frente (mentón recogido) y aprieta fuerte los glúteos 1-2 segundos.',
      commonMistakes:
          'Arquear la espalda baja mirando al techo en vez de hacer retroversión pélvica arriba.',
      externalMediaUrl: 'assets/webp/hip_thrust.webp',
    ),
    Exercise(
      name: 'Camilla de Isquios / Curl Femoral Tumbado (Lying Leg Curl)',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Bíceps Femoral, Semitendinoso, Semimembranoso, Gemelos',
      equipment: 'Máquina',
      movementPattern: 'lying_leg_curl',
      difficulty: 'Principiante',
      instructions:
          '1. Acuéstate boca abajo en la camilla de isquios alineando las rodillas justo en el borde del tapizado con el eje de la máquina y coloca el rodillo sobre el tendón de Aquiles.\n'
          '2. Sujeta los agarres delanteros y mantén la pelvis presionada contra la camilla en todo momento.\n'
          '3. Flexiona las rodillas llevando el rodillo hacia los glúteos, aprieta 1 segundo arriba y baja controlado en 2-3 segundos.',
      commonMistakes:
          'Levantar la cadera de la camilla al subir el peso quitando tensión a los isquiotibiales y sobrecargando la zona lumbar.',
      externalMediaUrl: 'assets/webp/lying_leg_curl.webp',
    ),
    Exercise(
      name: 'Swing con Pesa Rusa o Mancuerna (Kettlebell Swing)',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Glúteo Mayor, Isquiotibiales, Erectores Espinales, Deltoides, Core',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'kettlebell_swing',
      difficulty: 'Intermedio',
      instructions:
          '1. De pie con los pies algo más anchos que los hombros, toma la kettlebell o mancuerna con ambas manos.\n'
          '2. Realiza una bisagra de cadera llevando los glúteos hacia atrás (sin bajar en sentadilla) y pasa la pesa entre los muslos con la espalda totalmente recta.\n'
          '3. Extiende la cadera de forma explosiva apretando fuerte los glúteos y el abdomen; el impulso de la cadera proyectará la pesa hasta la altura del pecho con los brazos relajados.\n'
          '4. Deja que la pesa vuelva a bajar en péndulo y encadena la siguiente bisagra cuando tus antebrazos toquen la pelvis.',
      commonMistakes:
          'Hacer una sentadilla en lugar de una bisagra de cadera, o levantar la pesa haciendo fuerza con los hombros en vez de impulsarla con los glúteos.',
      externalMediaUrl: 'assets/webp/kettlebell_swing.webp',
    ),
    Exercise(
      name: 'Curl Femoral Sentado en Máquina (Seated Leg Curl)',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Isquiotibiales (Mayor Estiramiento en Cadera)',
      equipment: 'Máquina',
      movementPattern: 'leg_curl',
      difficulty: 'Principiante',
      instructions:
          '1. Ajusta el respaldo y fija la almohadilla superior sobre los muslos para inmovilizar las piernas.\n'
          '2. Flexiona las rodillas tirando del rodillo inferior hacia abajo y atrás lo máximo posible.\n'
          '3. Retorna lentamente aprovechando el estiramiento completo.',
      commonMistakes:
          'No ajustar el tope de los muslos permitiendo que las piernas se levanten.',
      externalMediaUrl: 'assets/webp/seated_leg_curl.webp',
    ),
    Exercise(
      name: 'Patada de Glúteo en Polea Baja (Cable Kickback)',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Glúteo Mayor y Medio',
      equipment: 'Polea / Cable',
      movementPattern: 'lunge',
      difficulty: 'Principiante',
      instructions:
          '1. Coloca la tobillera conectada a la polea baja e inclina ligeramente el torso sujetándote de la torre.\n'
          '2. Extiende la pierna hacia atrás (y levemente hacia afuera, ~15°) concentrándote en contraer el glúteo sin arquear la cintura.\n'
          '3. Regresa con control.',
      commonMistakes:
          'Patear demasiado alto doblando la columna lumbar.',
      externalMediaUrl: 'assets/webp/cable_glute_kickback.webp',
    ),
    Exercise(
      name: 'Abducción de Cadera en Máquina Sentado',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Glúteo Medio y Menor',
      equipment: 'Máquina',
      movementPattern: 'squat',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate con la parte externa de las rodillas apoyada contra las almohadillas.\n'
          '2. Abre las piernas hacia afuera empujando con las caderas, sostén 1 segundo y cierra despacio.',
      commonMistakes:
          'Hacer repeticiones cortas y rebotadas sin controlar el cierre.',
      externalMediaUrl: 'assets/webp/hip_abduction.webp',
    ),

    // =========================================================================
    // 6. BÍCEPS (BICEPS)
    // =========================================================================
    Exercise(
      name: 'Curl de Bíceps con Barra Recta',
      muscleGroup: 'Bíceps',
      secondaryMuscles: 'Braquial, Antebrazos',
      equipment: 'Barra',
      movementPattern: 'bicep_curl',
      difficulty: 'Principiante',
      instructions:
          '1. De pie con los pies al ancho de caderas, toma la barra en supinación al ancho de los hombros.\n'
          '2. Pega los codos a los costados del torso y mantenlos fijos.\n'
          '3. Flexiona los codos subiendo la barra en arco hasta la altura del pecho, aprieta los bíceps y baja lento hasta estirar el brazo.',
      commonMistakes:
          'Balancear la espalda hacia atrás para impulsar la barra o adelantar exageradamente los codos.',
      externalMediaUrl: 'assets/webp/barbell_bicep_curl.webp',
    ),
    Exercise(
      name: 'Curl de Bíceps con Barra EZ (Barra W)',
      muscleGroup: 'Bíceps',
      secondaryMuscles: 'Braquial, Braquiorradial (Menor Estrés en Muñecas)',
      equipment: 'Barra EZ',
      movementPattern: 'bicep_curl',
      difficulty: 'Principiante',
      instructions:
          '1. Sujeta la barra EZ en los ángulos internos o externos según quieras enfatizar cabeza larga o corta.\n'
          '2. Sube la barra manteniendo el torso firme y los codos estables a los lados.\n'
          '3. Controla la bajada en 2-3 segundos.',
      commonMistakes:
          'Dejar caer la barra sin control en la fase excéntrica.',
      externalMediaUrl: 'assets/webp/ez_bar_curl.webp',
    ),
    Exercise(
      name: 'Curl Alterno o Simultáneo con Mancuernas (Con Supinación)',
      muscleGroup: 'Bíceps',
      secondaryMuscles: 'Bíceps Braquial, Supinador Largo',
      equipment: 'Mancuernas',
      movementPattern: 'bicep_curl',
      difficulty: 'Principiante',
      instructions:
          '1. Comienza con las mancuernas a los lados en agarre neutro.\n'
          '2. Al subir el antebrazo, gira la muñeca hacia afuera (supinación máxima) llevando el meñique más alto que el pulgar.\n'
          '3. Baja controlando el giro de regreso.',
      commonMistakes:
          'Rotar el hombro y el tronco para subir una mancuerna tras otra.',
      externalMediaUrl: 'assets/webp/dumbbell_bicep_curl.webp',
    ),
    Exercise(
      name: 'Curl Martillo con Mancuernas (Hammer Curl)',
      muscleGroup: 'Bíceps',
      secondaryMuscles: 'Braquial Anterior, Braquiorradial (Antebrazo)',
      equipment: 'Mancuernas',
      movementPattern: 'bicep_curl',
      difficulty: 'Principiante',
      instructions:
          '1. Sujeta las mancuernas con agarre neutro (palmas enfrentadas entre sí todo el tiempo).\n'
          '2. Flexiona el codo subiendo la mancuerna en vertical sin girar la muñeca.\n'
          '3. Aprieta arriba y desciende de forma controlada.',
      commonMistakes:
          'Impulsarse con las rodillas o acortar la extensión abajo.',
      externalMediaUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Hammer-Curl.gif',
    ),
    Exercise(
      name: 'Curl de Bíceps en Banco Inclinado con Mancuernas',
      muscleGroup: 'Bíceps',
      secondaryMuscles: 'Cabeza Larga del Bíceps (Máximo Estiramiento)',
      equipment: 'Mancuernas',
      movementPattern: 'bicep_curl',
      difficulty: 'Intermedio',
      instructions:
          '1. Ajusta el banco a 45°-60° y recuéstate dejando caer los brazos completamente perpendiculares al suelo detrás del torso.\n'
          '2. Sin adelantar los codos, flexiona los antebrazos sintiendo el estiramiento profundo desde abajo.\n'
          '3. Baja hasta extender el codo por completo.',
      commonMistakes:
          'Llevar los codos hacia adelante al iniciar la subida perdiendo la ventaja del banco inclinado.',
      externalMediaUrl: 'assets/webp/incline_db_curl.webp',
    ),
    Exercise(
      name: 'Curl Predicador en Banco Scott (Barra EZ o Máquina)',
      muscleGroup: 'Bíceps',
      secondaryMuscles: 'Cabeza Corta del Bíceps, Braquial',
      equipment: 'Barra EZ',
      movementPattern: 'bicep_curl',
      difficulty: 'Intermedio',
      instructions:
          '1. Apoya la parte posterior de los brazos (tríceps) firmemente sobre la almohadilla del banco Scott.\n'
          '2. Baja la barra EZ de forma muy controlada hasta casi extender el brazo.\n'
          '3. Sube sin despegar los codos del acolchado.',
      commonMistakes:
          'Levantar el cuerpo del asiento o soltar la tensión de golpe en la parte más baja.',
      externalMediaUrl: 'assets/webp/preacher_curl.webp',
    ),
    Exercise(
      name: 'Curl de Bíceps en Polea Baja (Barra o Cuerda)',
      muscleGroup: 'Bíceps',
      secondaryMuscles: 'Bíceps, Braquiorradial (Tensión Constante)',
      equipment: 'Polea / Cable',
      movementPattern: 'bicep_curl',
      difficulty: 'Principiante',
      instructions:
          '1. Conecta una barra corta o soga a la polea baja.\n'
          '2. Mantén los codos pegados a las costillas y sube el agarre hacia los hombros.\n'
          '3. Aprovecha la tensión continua del cable en todo el rango.',
      commonMistakes:
          'Pararse demasiado lejos de la polea o encorvar los hombros.',
      externalMediaUrl: 'assets/webp/cable_bicep_curl.webp',
    ),
    Exercise(
      name: 'Curl Bayesian en Polea (De Espaldas al Cable)',
      muscleGroup: 'Bíceps',
      secondaryMuscles: 'Cabeza Larga del Bíceps',
      equipment: 'Polea / Cable',
      movementPattern: 'bicep_curl',
      difficulty: 'Intermedio',
      instructions:
          '1.oma un estribo en la polea baja y da un paso adelante quedando de espaldas a la torre con el hombro en extensión (brazo detrás del torso).\n'
          '2. Manteniendo el codo atrás, realiza el curl hacia adelante y regresa lento al estiramiento.',
      commonMistakes:
          'Adelantar el hombro durante la subida.',
    ),

    // =========================================================================
    // 7. TRÍCEPS (TRICEPS)
    // =========================================================================
    Exercise(
      name: 'Extensión de Tríceps en Polea Alta con Cuerda (Soga)',
      muscleGroup: 'Tríceps',
      secondaryMuscles: 'Cabeza Lateral y Medial del Tríceps',
      equipment: 'Polea / Cable',
      movementPattern: 'tricep_pushdown',
      difficulty: 'Principiante',
      instructions:
          '1. Frente a la polea alta, sujeta la cuerda e inclina el torso apenas 15° adelante.\n'
          '2. Fija los codos pegados al torso y extiende los antebrazos hacia abajo.\n'
          '3. Al llegar al final del recorrido, separa las puntas de la cuerda hacia afuera apretando el tríceps 1 segundo.',
      commonMistakes:
          'Subir y bajar los codos usando el pecho y los dorsales para empujar la cuerda.',
      externalMediaUrl: 'assets/webp/tricep_rope_pushdown.webp',
    ),
    Exercise(
      name: 'Extensión de Tríceps en Polea Alta con Barra Recta o V',
      muscleGroup: 'Tríceps',
      secondaryMuscles: 'Cabeza Lateral y Medial del Tríceps',
      equipment: 'Polea / Cable',
      movementPattern: 'tricep_pushdown',
      difficulty: 'Principiante',
      instructions:
          '1. Toma la barra corta o barra en V con agarre prono.\n'
          '2. Con los codos inmóviles a los costados, empuja la barra hasta bloquear los brazos abajo.\n'
          '3. Sube hasta que el antebrazo pase levemente los 90° sin que los codos se separen.',
      commonMistakes:
          'Echarse encima de la barra con los hombros.',
    ),
    Exercise(
      name: 'Press Francés / Rompecráneos con Barra EZ (Skullcrushers)',
      muscleGroup: 'Tríceps',
      secondaryMuscles: 'Cabeza Larga y Medial del Tríceps',
      equipment: 'Barra EZ',
      movementPattern: 'skullcrusher',
      difficulty: 'Intermedio',
      instructions:
          '1. Túmbate en un banco plano o ligeramente inclinado sosteniendo la barra EZ sobre los hombros.\n'
          '2. Inclina los brazos unos 15° hacia atrás (hacia la cabeza) para mantener tensión constante.\n'
          '3. Flexiona únicamente los codos bajando la barra hacia la frente o detrás de la cabeza.\n'
          '4. Extiende los codos volviendo a la posición inicial sin abrirlos hacia afuera.',
      commonMistakes:
          'Abrir los codos lateralmente o mover los brazos como un pull-over.',
      externalMediaUrl: 'assets/webp/skullcrushers.webp',
    ),
    Exercise(
      name: 'Extensión de Tríceps Tras Nuca con Mancuerna o en Polea (Overhead)',
      muscleGroup: 'Tríceps',
      secondaryMuscles: 'Cabeza Larga del Tríceps (Máximo Estiramiento)',
      equipment: 'Mancuernas',
      movementPattern: 'overhead_press',
      difficulty: 'Principiante',
      instructions:
          '1. Sentado o de pie, eleva una mancuerna con ambas manos (o cuerda en polea) por encima de la cabeza.\n'
          '2. Mantén los codos apuntando arriba y cerca de las orejas.\n'
          '3. Baja el peso detrás de la nuca flexionando los codos al máximo y extiende hacia el techo.',
      commonMistakes:
          'Arquear en exceso la columna lumbar por falta de activación abdominal.',
      externalMediaUrl: 'assets/webp/overhead_tricep_ext.webp',
    ),
    Exercise(
      name: 'Press de Banca con Agarre Cerrado (Close-Grip Bench Press)',
      muscleGroup: 'Tríceps',
      secondaryMuscles: 'Pectoral, Deltoides Anterior',
      equipment: 'Barra',
      movementPattern: 'bench_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Acuéstate en el banco plano y toma la barra al ancho exacto de los hombros (no juntes las manos del todo para cuidar las muñecas).\n'
          '2. Baja la barra pegando los codos a las costillas hacia la parte baja del esternón.\n'
          '3. Empuja con fuerza concentrándote en extender los codos con los tríceps.',
      commonMistakes:
          'Juntar las manos a 5 cm dañando las muñecas o abrir los codos como un press convencional.',
      externalMediaUrl: 'assets/webp/close_grip_bench.webp',
    ),
    Exercise(
      name: 'Fondos entre Bancos o en Máquina de Fondos Sentado (Dip Machine)',
      muscleGroup: 'Tríceps',
      secondaryMuscles: 'Deltoides Anterior, Pectoral Inferior',
      equipment: 'Máquina',
      movementPattern: 'tricep_pushdown',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate en la máquina de fondos (o apoya las manos en un banco tras la espalda) manteniendo el torso erguido.\n'
          '2. Empuja hacia abajo extendiendo los codos por completo y regresa despacio hasta 90°.',
      commonMistakes:
          'Encoger los hombros hacia las orejas en la subida.',
    ),

    // =========================================================================
    // 8. ABDOMEN Y CORE (ABS & CORE)
    // =========================================================================
    Exercise(
      name: 'Crunch Abdominal en Polea Alta (Cable Crunch)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Recto Abdominal, Oblicuos',
      equipment: 'Polea / Cable',
      movementPattern: 'crunch',
      difficulty: 'Intermedio',
      instructions:
          '1. Arrodíllate frente a una polea alta sujetando la cuerda a los lados de la cabeza.\n'
          '2. Deja la cadera fija e inmóvil y flexiona la columna vertebral llevando el esternón hacia la pelvis (enrollando el tronco).\n'
          '3. Exhala todo el aire abajo apretando el abdomen y sube estirando vértebra por vértebra.',
      commonMistakes:
          'Sentarse sobre los talones moviendo la cadera con la espalda recta en vez de flexionar la columna.',
      externalMediaUrl: 'assets/webp/cable_crunch.webp',
    ),
    Exercise(
      name: 'Elevación de Piernas Colgado en Barra o Silla Romana',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Recto Abdominal Inferior, Oblicuos, Flexores de Cadera',
      equipment: 'Peso Corporal',
      movementPattern: 'crunch',
      difficulty: 'Intermedio',
      instructions:
          '1. Cuelga de la barra o apóyate en los antebrazos de la silla romana.\n'
          '2. Sube las rodillas o piernas rectas asegurándote de enrollar la pelvis hacia arriba al final (retroversión pélvica).\n'
          '3. Baja lentamente evitando cualquier balanceo del cuerpo.',
      commonMistakes:
          'Subir las piernas solo hasta los 90° sin bascular la pelvis (trabaja solo el psoas ilíaco).',
      externalMediaUrl: 'assets/webp/hanging_leg_raise.webp',
    ),
    Exercise(
      name: 'Plancha Isométrica (Plank Abdominal)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Transverso Abdominal, Recto Abdominal, Glúteos, Serrato Anterior',
      equipment: 'Peso Corporal',
      movementPattern: 'plank',
      difficulty: 'Principiante',
      instructions:
          '1. Apoya los antebrazos y las puntas de los pies en el suelo con los codos alineados exactamente debajo de los hombros.\n'
          '2. Forma una línea recta desde la cabeza hasta los talones contrayendo con máxima fuerza los glúteos y el abdomen (retroversión pélvica).\n'
          '3. Mantén la postura isométrica sin mover la cadera mientras respiras de manera constante.',
      commonMistakes:
          'Dejar caer la zona lumbar arqueando la espalda o subir los glúteos formando una carpa.',
      externalMediaUrl: 'assets/webp/plank.webp',
    ),

    // =========================================================================
    // 9. PANTORRILLAS Y ANTEBRAZOS (CALVES & FOREARMS)
    // =========================================================================
    Exercise(
      name: 'Elevación de Talones de Pie en Máquina o Multipower (Gemelos)',
      muscleGroup: 'Pantorrillas y Antebrazos',
      secondaryMuscles: 'Gastrocnemio (Gemelo Interno y Externo), Sóleo',
      equipment: 'Máquina',
      movementPattern: 'calf_raise',
      difficulty: 'Principiante',
      instructions:
          '1. Apoya los metatarsos (punta de los pies) sobre el escalón con las rodillas extendidas (sin hiperextender).\n'
          '2. Baja los talones todo lo posible durante 2 segundos para estirar el tendón de Aquiles.\n'
          '3. Sube en puntas de pie al máximo y mantén 1-2 segundos arriba en cada repetición.',
      commonMistakes:
          'Rebotar rápido a mitad de recorrido; el tendón de Aquiles es elástico y requiere pausas arriba y abajo para estimular el músculo.',
      externalMediaUrl: 'assets/webp/standing_calf_raise.webp',
    ),
    Exercise(
      name: 'Elevación de Talones Sentado en Máquina (Sóleo)',
      muscleGroup: 'Pantorrillas y Antebrazos',
      secondaryMuscles: 'Sóleo (Trabaja con Rodilla a 90°)',
      equipment: 'Máquina',
      movementPattern: 'calf_raise',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate ajustando las almohadillas sobre el extremo inferior de los muslos.\n'
          '2. Desciende los talones al máximo para estirar el sóleo.\n'
          '3. Eleva los talones con pausa de 1 segundo en la contracción máxima.',
      commonMistakes:
          'Hacer repeticiones cortas y aceleradas.',
      externalMediaUrl: 'assets/webp/seated_calf_raise.webp',
    ),
    Exercise(
      name: 'Curl de Muñeca con Barra o Mancuernas (Antebrazos)',
      muscleGroup: 'Pantorrillas y Antebrazos',
      secondaryMuscles: 'Flexores y Extensores del Carpo',
      equipment: 'Barra',
      movementPattern: 'bicep_curl',
      difficulty: 'Principiante',
      instructions:
          '1. Apoya los antebrazos sobre tus muslos o un banco dejando las muñecas libres en el borde.\n'
          '2. Deja bajar la barra abriendo ligeramente los dedos y luego flexiona las muñecas hacia arriba apretando fuerte.',
      commonMistakes:
          'Levantar todo el antebrazo del banco ayudándose con el bíceps.',
    ),

    // =========================================================================
    // 10. CARDIO, FUNCIONAL, HÍBRIDO Y OLÍMPICOS (CIRCUITOS EMOM / AMRAP / HIIT)
    // =========================================================================
    Exercise(
      name: 'Máquina de Remo (Rowing Ergómetro)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Espalda, Cuádriceps, Glúteos, Isquiotibiales, Core, Bíceps',
      equipment: 'Cardio / Ergómetro',
      movementPattern: 'rowing_machine',
      difficulty: 'Principiante',
      instructions:
          '1. Ajusta las correas de los pies y toma el maneral con agarre prono relajado.\n'
          '2. Empuja primero con las piernas (60% de la potencia), luego inclina levemente el torso hacia atrás (20%) y finalmente tira del maneral hacia la parte baja del pecho (20%).\n'
          '3. Regresa en orden inverso: brazos, torso y finalmente flexión de rodillas manteniendo un ritmo fluido.',
      commonMistakes:
          'Tirar con los brazos antes de extender las piernas o encorvar la zona lumbar al llegar adelante.',
      externalMediaUrl: 'assets/webp/rowing_machine.webp',
    ),
    Exercise(
      name: 'SkiErg (Máquina de Esquí Nórdico)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Dorsales, Tríceps, Abdomen, Core, Hombros, Glúteos',
      equipment: 'Cardio / Ergómetro',
      movementPattern: 'skierg',
      difficulty: 'Principiante',
      instructions:
          '1. Párate frente al SkiErg con pies al ancho de hombros y sujeta las empuñaduras arriba.\n'
          '2. Inicia cada jalón contrayendo el abdomen y bajando la cadera levemente mientras tiras fuerte hacia abajo y atrás con los brazos casi extendidos.\n'
          '3. Vuelve a extenderte hacia arriba con control preparando la siguiente tracción potente.',
      commonMistakes:
          'Hacer fuerza únicamente con los brazos sin involucrar el core ni el peso corporal.',
      externalMediaUrl: 'assets/webp/skierg.webp',
    ),
    Exercise(
      name: 'Bici Fija / Assault Bike (Bicicleta Cardio)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Isquiotibiales, Glúteos, Pantorrillas, Tren Superior (en AirBike)',
      equipment: 'Cardio / Ergómetro',
      movementPattern: 'squat',
      difficulty: 'Principiante',
      instructions:
          '1. Ajusta la altura del asiento para que al pedalear abajo quede una ligera flexión de rodilla.\n'
          '2. Mantén el pecho erguido, cadencia constante (Zona 2-3 para aeróbico o máxima potencia para intervalos) y coordina brazos y piernas si usas Assault Bike.',
      commonMistakes:
          'Asiento demasiado bajo que sobrecarga las rodillas o balancear excesivamente los hombros.',
      externalMediaUrl: 'assets/webp/assault_bike.webp',
    ),
    Exercise(
      name: 'Paseos de Granjero con Pesas Rusas (Farmer\'s Carry)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Trapecios, Antebrazos, Core, Oblicuos, Glúteos, Estabilizadores',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'shrug',
      difficulty: 'Principiante',
      instructions:
          '1. Levanta dos pesas rusas o mancuernas pesadas con técnica de peso muerto (espalda recta).\n'
          '2. Camina con pasos firmes y controlados manteniendo los hombros atrás y abajo, pecho alto y abdomen bloqueado.\n'
          '3. Evita inclinarte hacia los lados durante todo el trayecto.',
      commonMistakes:
          'Dejar caer los hombros hacia adelante o caminar balanceando el torso lateralmente.',
      externalMediaUrl: 'assets/webp/farmers_carry.webp',
    ),
    Exercise(
      name: 'Escaladores (Mountain Climbers)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Abdomen, Core, Flexores de Cadera, Hombros, Cuádriceps',
      equipment: 'Peso Corporal',
      movementPattern: 'mountain_climbers',
      difficulty: 'Principiante',
      instructions:
          '1. Apoya firmemente las manos sobre un cajón (o el suelo) con los hombros alineados sobre las muñecas y el cuerpo en plancha sólida.\n'
          '2. Lleva alternadamente una rodilla hacia el cajón/pecho y estira completamente la pierna hacia atrás a ritmo dinámico.\n'
          '3. Mantén la cadera estable y el abdomen contraído sin rebotar hacia el techo.',
      commonMistakes:
          'Levantar los glúteos formando una carpa o no estirar por completo la pierna trasera.',
      externalMediaUrl: 'assets/webp/mountain_climbers.webp',
    ),
    Exercise(
      name: 'Burpee Broad Jumps (Burpee con Salto Largo)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Glúteos, Pecho, Tríceps, Hombros, Core',
      equipment: 'Peso Corporal',
      movementPattern: 'burpee_broad_jump',
      difficulty: 'Avanzado',
      instructions:
          '1. Baja al suelo apoyando manos, extiende las piernas atrás y toca el pecho en el piso.\n'
          '2. Empuja fuerte con los brazos (flexión) y trae los pies cerca de las manos en posición estable de sentadilla.\n'
          '3. Impúlsate con brazos y piernas en un salto largo hacia el frente aterrizando suavemente con rodillas flexionadas.',
      commonMistakes:
          'Aterrizar con las rodillas rígidas o arquear la zona lumbar al levantarse del suelo.',
      externalMediaUrl: 'assets/webp/burpee_broad_jump.webp',
    ),
    Exercise(
      name: 'Wall Balls (Lanzamiento de Balón Medicinal a Pared)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Glúteos, Hombros, Tríceps, Core',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'wall_ball',
      difficulty: 'Intermedio',
      instructions:
          '1. Párate a un brazo de distancia de la pared sosteniendo la pelota medicinal frente al pecho.\n'
          '2. Baja en sentadilla profunda manteniendo el pecho alto y los codos debajo de la pelota.\n'
          '3. Sube de forma explosiva y lanza la pelota al objetivo en la pared; recíbela amortiguando directo hacia la siguiente sentadilla.',
      commonMistakes:
          'Separarse demasiado de la pared o atrapar la pelota con la espalda encorvada.',
      externalMediaUrl: 'assets/webp/wall_ball.webp',
    ),
    Exercise(
      name: 'Devil Press con Mancuernas',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Hombros, Glúteos, Isquiotibiales, Espalda, Pecho, Core',
      equipment: 'Mancuernas',
      movementPattern: 'devil_press',
      difficulty: 'Avanzado',
      instructions:
          '1. Coloca las dos mancuernas en el piso y haz un burpee completo bajando el pecho entre ellas.\n'
          '2. Empuja y salta llevando los pies por fuera de las mancuernas con la espalda recta.\n'
          '3. Desde el piso, impulsa las mancuernas con un golpe de cadera explosivo hasta bloquearlas arriba de la cabeza y luego regrésalas controladas hasta el piso.',
      commonMistakes:
          'Redondear la espalda baja al despegar las mancuernas del suelo.',
      externalMediaUrl: 'assets/webp/devil_press.webp',
    ),
    Exercise(
      name: 'Mercenarios / Renegade Row con Mancuernas',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Core, Dorsales, Pecho, Tríceps, Hombros, Oblicuos',
      equipment: 'Mancuernas',
      movementPattern: 'renegade_row',
      difficulty: 'Intermedio',
      instructions:
          '1. Colócate en posición de plancha alta sujetando dos mancuernas hexagonales con los pies ligeramente más abiertos que las caderas para estabilizar.\n'
          '2. Realiza una flexión de brazos controlada y luego rema llevando una mancuerna hacia la cadera sin rotar la pelvis.\n'
          '3. Alterna el remo con el brazo contrario manteniendo abdomen y glúteos totalmente tensos.',
      commonMistakes:
          'Girar la cadera de lado a lado al remar o dejar hundir la zona lumbar.',
      externalMediaUrl: 'assets/webp/mercenarios.webp',
    ),
    Exercise(
      name: 'Plancha con Toque de Hombros (Shoulder Taps)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Recto Abdominal, Oblicuos, Deltoides, Estabilizadores',
      equipment: 'Peso Corporal',
      movementPattern: 'shoulder_taps',
      difficulty: 'Principiante',
      instructions:
          '1. Adopta posición de plancha alta con manos bajo hombros y pies al ancho de caderas.\n'
          '2. Despega una mano y toca el hombro contrario mientras resistes cualquier balanceo de la cadera.\n'
          '3. Alterna ambos lados manteniendo la columna neutra y el abdomen firme.',
      commonMistakes:
          'Balancear la pelvis de un lado a otro en cada toque.',
      externalMediaUrl: 'assets/webp/shoulder_taps.webp',
    ),
    Exercise(
      name: 'Empuje de Trineo Pesado (Sled Push)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Glúteos, Pantorrillas, Core, Hombros',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'sled_push',
      difficulty: 'Intermedio',
      instructions:
          '1. Apoya las manos en los postes del trineo con los brazos firmes e inclina el torso a 45°.\n'
          '2. Mantén la espalda neutra, activa el core y empuja el suelo con pasos potentes y constantes extendiendo cadera y rodilla.\n'
          '3. Mantén la mirada hacia abajo y adelante sin encorvar la columna.',
      commonMistakes:
          'Doblar y estirar los brazos perdiendo transferencia de fuerza desde las piernas.',
      externalMediaUrl: 'assets/webp/sled_push.webp',
    ),
    Exercise(
      name: 'Tirón de Trineo hacia Atrás (Sled Pull)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Espalda Alta, Dorsales, Antebrazos, Glúteos, Core',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'sled_pull',
      difficulty: 'Intermedio',
      instructions:
          '1. Toma las correas o cuerda del trineo de frente a él, baja la cadera en media sentadilla e inclina el torso levemente atrás.\n'
          '2. Camina hacia atrás con pasos cortos y firmes manteniendo los brazos tensos.\n'
          '3. Siente la tracción constante en cuádriceps, espalda y agarre durante toda la distancia.',
      commonMistakes:
          'Pararse completamente recto perdiendo palanca o tirar dando sacudones con la zona lumbar.',
      externalMediaUrl: 'assets/webp/sled_pull.webp',
    ),
    Exercise(
      name: 'Estocadas Caminadas con Corebag / Saco en Espalda',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Core, Estabilizadores',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'lunge',
      difficulty: 'Intermedio',
      instructions:
          '1. Coloca el Corebag o saco búlgaro sobre la parte superior de la espalda/hombros sujetando bien las asas.\n'
          '2. Da zancadas amplias hacia adelante bajando la rodilla trasera suavemente cerca del suelo.\n'
          '3. Empuja con toda la planta del pie delantero para avanzar manteniendo el torso erguido y el ritmo constante.',
      commonMistakes:
          'Inclinarse excesivamente hacia adelante o golpear la rodilla contra el suelo.',
      externalMediaUrl: 'assets/webp/corebag_lunges.webp',
    ),
    Exercise(
      name: 'Subidas al Cajón (Box Step-Ups / Box Jumps)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Pantorrillas, Core',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'lunge',
      difficulty: 'Principiante',
      instructions:
          '1. Coloca toda la planta de un pie firmemente sobre el cajón.\n'
          '2. Empuja con la pierna elevada hasta extender completamente cadera y rodilla arriba sin impulsarte en exceso con el pie de abajo.\n'
          '3. Desciende controlado y alterna la pierna (o realiza salto explosivo aterrizando suave si haces Box Jumps).',
      commonMistakes:
          'Dejar el talón colgando fuera del cajón o colapsar la rodilla hacia adentro.',
      externalMediaUrl: 'assets/webp/box_step_ups.webp',
    ),
    Exercise(
      name: 'Clean con Barra (Cargada de Potencia / Power Clean)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Trapecios, Cuádriceps, Espalda, Hombros, Core',
      equipment: 'Barra',
      movementPattern: 'deadlift',
      difficulty: 'Avanzado',
      instructions:
          '1. Inicia en posición de peso muerto con la barra pegada a las tibias y espalda neutra.\n'
          '2. Empuja el suelo con las piernas y, al pasar la barra por los muslos, realiza una triple extensión explosiva (tobillos, rodillas, cadera) encogiendo los hombros.\n'
          '3. Métete rápido bajo la barra recibiéndola en posición de front rack (codos altos al frente) amortiguando con un cuarto de sentadilla.',
      commonMistakes:
          'Tirar de la barra con los bíceps antes de extender la cadera o recibir la barra con los codos apuntando abajo.',
      externalMediaUrl: 'assets/webp/power_clean.webp',
    ),
    Exercise(
      name: 'Snatch con Mancuerna (Arranque Unilateral / DB Snatch)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Hombros, Trapecios, Tríceps, Core',
      equipment: 'Mancuernas',
      movementPattern: 'kettlebell_swing',
      difficulty: 'Intermedio',
      instructions:
          '1. Coloca la mancuerna entre tus pies, baja la cadera con la espalda totalmente recta y tómala con una mano.\n'
          '2. Extiende las piernas y la cadera con potencia guiando la mancuerna pegada al cuerpo (codo alto).\n'
          '3. En un solo movimiento continuo, empújala y bloquéala firme sobre tu cabeza con el brazo extendido; baja con control y alterna.',
      commonMistakes:
          'Alejar la mancuerna del cuerpo en arco como un swing en lugar de subirla en línea vertical pegada al torso.',
      externalMediaUrl: 'assets/webp/db_snatch.webp',
    ),
    Exercise(
      name: 'Sumo Deadlift High Pull (Peso Muerto Sumo + Remo al Mentón)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteos, Aductores, Isquiotibiales, Trapecios, Deltoides, Bíceps',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'deadlift',
      difficulty: 'Intermedio',
      instructions:
          '1. Separa los pies bien anchos (postura sumo) con puntas hacia afuera y la barra o kettlebell en el centro.\n'
          '2. Despega el peso extendiendo piernas y cadera con potencia manteniendo el pecho alto.\n'
          '3. Aprovecha la extensión de cadera para continuar tirando del peso hacia la línea de las clavículas con los codos altos y abiertos.',
      commonMistakes:
          'Flexionar los brazos demasiado pronto antes de extender la cadera o redondear la espalda baja.',
      externalMediaUrl: 'assets/webp/sumo_high_pull.webp',
    ),
    Exercise(
      name: 'Battle Ropes (Cuerdas de Batalla)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Hombros, Antebrazos, Core, Espalda, Cuádriceps (isométrico)',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'row',
      difficulty: 'Principiante',
      instructions:
          '1. Toma los extremos de las cuerdas y adopta una postura atlética en media sentadilla con el abdomen contraído.\n'
          '2. Genera ondas alternas rápidas y potentes moviendo los brazos desde los hombros durante todo el intervalo.\n'
          '3. Mantén la cadera estable y la respiración rítmica sin encorvar la espalda.',
      commonMistakes:
          'Pararse con las rodillas rígidas o mover solo las muñecas haciendo ondas muy cortas.',
      externalMediaUrl: 'assets/webp/battle_ropes.webp',
    ),
    Exercise(
      name: 'Sprint / Carrera de Alta Intensidad (HIIT)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Isquiotibiales, Glúteos, Pantorrillas, Core',
      equipment: 'Peso Corporal',
      movementPattern: 'lunge',
      difficulty: 'Intermedio',
      instructions:
          '1. Realiza un calentamiento progresivo antes de acelerar al 85%-95% de tu velocidad máxima.\n'
          '2. Inclina levemente el cuerpo hacia adelante, eleva las rodillas con braceo enérgico a 90° y apoya con el mediopié.\n'
          '3. Respeta al máximo el intervalo de trabajo y descanso pasivo para sostener alta calidad en cada ronda.',
      commonMistakes:
          'Salir al 100% sin entrar en calor o tensar los hombros y el cuello al correr.',
      externalMediaUrl: 'assets/webp/sprint_hiit.webp',
    ),

    // =========================================================================
    // 11. LEVANTAMIENTO OLÍMPICO Y POTENCIA CON BARRA
    // =========================================================================
    Exercise(
      name: 'Hang Clean (Cargada Colgante)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Trapecios, Cuádriceps, Espalda Alta, Core',
      equipment: 'Barra',
      movementPattern: 'deadlift',
      difficulty: 'Avanzado',
      instructions:
          '1. Comienza de pie sosteniendo la barra a la altura de la mitad del muslo o justo sobre las rodillas con espalda neutra.\n'
          '2. Realiza una triple extensión explosiva de cadera, rodillas y tobillos mientras encoges los hombros hacia arriba.\n'
          '3. Métete rápido bajo la barra recibiéndola en posición de front rack (codos altos al frente) amortiguando con un cuarto de sentadilla.',
      commonMistakes:
          'Jalar la barra con los bíceps antes de completar la extensión de cadera o alejar la barra del cuerpo.',
    ),
    Exercise(
      name: 'Push Press (Empuje de Fuerza)',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides, Tríceps, Cuádriceps, Glúteos, Core',
      equipment: 'Barra',
      movementPattern: 'overhead_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Coloca la barra en front rack sobre los deltoides anteriores con los codos ligeramente adelantados.\n'
          '2. Realiza una flexión corta y vertical de rodillas (dip) manteniendo el torso totalmente recto.\n'
          '3. Extiende las piernas de forma explosiva y transfiere ese impulso para empujar la barra verticalmente hasta bloquear los brazos sobre la cabeza.',
      commonMistakes:
          'Inclinar el torso hacia adelante durante el dip o bajar demasiado profundo como si fuera una sentadilla completa.',
    ),
    Exercise(
      name: 'Push Jerk / Split Jerk (Envión)',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides, Tríceps, Cuádriceps, Glúteos, Core, Estabilizadores',
      equipment: 'Barra',
      movementPattern: 'overhead_press',
      difficulty: 'Avanzado',
      instructions:
          '1. Desde posición de front rack, realiza un dip vertical corto y empuja explosivamente con las piernas hacia arriba.\n'
          '2. Mientras la barra asciende, desciende rápidamente debajo de ella bloqueando los codos (en cuarto de sentadilla para Push Jerk o en tijera de piernas para Split Jerk).\n'
          '3. Estabiliza la barra arriba y recupera la postura erguida con los pies alineados.',
      commonMistakes:
          'Empujar la barra hacia adelante en lugar de vertical o no bloquear firmemente los codos al recibirla.',
    ),
    Exercise(
      name: 'Clean & Jerk (Cargada y Envión Completo)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuerpo Completo: Glúteos, Cuádriceps, Espalda, Hombros, Tríceps, Core',
      equipment: 'Barra',
      movementPattern: 'thruster',
      difficulty: 'Avanzado',
      instructions:
          '1. Despega la barra desde el suelo en postura de peso muerto y ejecuta una cargada explosiva recibiéndola en front rack sobre los hombros.\n'
          '2. Reajusta el agarre y la respiración, realiza un dip corto vertical y ejecuta el envión (Push o Split Jerk) hasta bloquear la barra sobre la cabeza.\n'
          '3. Recupera la estabilidad completa antes de bajar la barra de manera controlada.',
      commonMistakes:
          'Apurar el envión antes de estabilizar la cargada o redondear la columna en el primer tirón desde el piso.',
      externalMediaUrl: 'assets/webp/clean_and_jerk.webp',
    ),
    Exercise(
      name: 'Snatch con Barra (Arranque / Power Snatch)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Espalda, Hombros, Trapecios, Core',
      equipment: 'Barra',
      movementPattern: 'deadlift',
      difficulty: 'Avanzado',
      instructions:
          '1. Toma la barra con un agarre bien ancho (agarre de arranque) y espalda recta sobre la mitad de los pies.\n'
          '2. Asciende manteniendo la barra pegada a las piernas y acelera explosivamente en la cadera con triple extensión.\n'
          '3. En un solo movimiento continuo, deslízate bajo la barra recibiéndola con los brazos totalmente bloqueados sobre la cabeza.',
      commonMistakes:
          'Golpear la barra hacia adelante con la cadera haciendo que describa un arco amplio lejos del cuerpo.',
    ),
    Exercise(
      name: 'Overhead Squat (Sentadilla de Arranque)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Core, Deltoides, Trapecio Inferior, Movilidad Torácica',
      equipment: 'Barra',
      movementPattern: 'squat',
      difficulty: 'Avanzado',
      instructions:
          '1. Sostén la barra con agarre ancho bloqueada firmemente sobre la cabeza, con las axilas rotadas hacia adelante (hombros activos).\n'
          '2. Desciende en sentadilla profunda manteniendo el pecho erguido y la barra alineada siempre sobre el centro de los pies.\n'
          '3. Empuja el suelo con toda la planta para volver arriba sin perder la estabilidad overhead.',
      commonMistakes:
          'Dejar caer la barra hacia adelante por falta de movilidad torácica o doblar los codos al bajar.',
    ),
    Exercise(
      name: 'Cluster (Clean + Thruster)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Glúteos, Isquiotibiales, Hombros, Tríceps, Espalda, Core',
      equipment: 'Barra',
      movementPattern: 'thruster',
      difficulty: 'Avanzado',
      instructions:
          '1. Inicia cada repetición con la barra (o mancuernas) en el suelo y realiza un Squat Clean recibiéndola directamente en sentadilla frontal profunda.\n'
          '2. Aprovecha el rebote controlado al subir de la sentadilla para empujar el peso explosivamente sobre la cabeza como un Thruster.\n'
          '3. Devuelve la barra a los hombros y al suelo antes de encadenar el siguiente Cluster.',
      commonMistakes:
          'Frenar entre la cargada y el empuje perdiendo la transferencia elástica de las piernas.',
    ),

    // =========================================================================
    // 12. ENTRENAMIENTO CON KETTLEBELLS (PESAS RUSAS)
    // =========================================================================
    Exercise(
      name: 'Turkish Get-Up (Levantamiento Turco)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Hombros (Estabilidad), Glúteos, Oblicuos, Cuádriceps, Espalda',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'overhead_press',
      difficulty: 'Avanzado',
      instructions:
          '1. Acostado boca arriba, presiona la kettlebell al techo con el brazo derecho bloqueado y la rodilla derecha flexionada.\n'
          '2. Manteniendo siempre la vista en la pesa y el brazo vertical, incorpórate al codo izquierdo, luego a la mano, eleva la cadera y pasa la pierna izquierda atrás a posición de rodilla.\n'
          '3. Endereza el torso, ponte completamente de pie y revierte paso a paso cada transición con máximo control hasta volver al suelo.',
      commonMistakes:
          'Doblar el codo del brazo cargado, apartar la mirada de la pesa o apurar las transiciones sin estabilidad.',
    ),
    Exercise(
      name: 'Kettlebell Clean & Press (Unilateral o Doble)',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Core Anti-Rotacional, Tríceps, Antebrazos',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'overhead_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Desde una bisagra de cadera, impulsa la pesa rusa suavemente hacia la posición de rack frontal rotando la muñeca alrededor del peso sin golpear el antebrazo.\n'
          '2. Contrae glúteos y abdomen con fuerza para evitar inclinarte hacia el lado contrario.\n'
          '3. Presiona la kettlebell verticalmente hasta bloquear el brazo junto a la oreja y regresa al rack antes de la siguiente repetición.',
      commonMistakes:
          'Dejar que la kettlebell golpee bruscamente el antebrazo o arquear la zona lumbar al presionar.',
    ),
    Exercise(
      name: 'Kettlebell Snatch (Arranque con Pesa Rusa)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Hombros, Espalda Alta, Core, Agarre',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'kettlebell_swing',
      difficulty: 'Avanzado',
      instructions:
          '1. Inicia con un swing unilateral potente impulsado por la cadera.\n'
          '2. Al pasar la altura del pecho, guía el codo hacia arriba y "atraviesa" el asa con la mano en el punto más alto para que la pesa descanse suave sobre el antebrazo con el brazo bloqueado.\n'
          '3. Guía la bajada controladamente entre las piernas encadenando la siguiente bisagra.',
      commonMistakes:
          'Hacer un arco enorme lejos del cuerpo provocando impacto fuerte en la muñeca arriba.',
    ),
    Exercise(
      name: 'Kettlebell Windmill (Molino)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Oblicuos, Estabilidad de Hombro, Isquiotibiales, Glúteo Medio',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'deadlift',
      difficulty: 'Intermedio',
      instructions:
          '1. Sostén una kettlebell bloqueada sobre la cabeza y gira ambos pies unos 45° hacia el lado contrario al brazo cargado.\n'
          '2. Empuja la cadera del lado cargado hacia atrás y desliza la mano libre por la cara interna de la pierna delantera mirando siempre la pesa arriba.\n'
          '3. Extiende la cadera contrayendo glúteos y oblicuos para volver a la vertical.',
      commonMistakes:
          'Flexionar lateralmente la columna en lugar de hacer bisagra de cadera o perder la verticalidad del brazo superior.',
    ),
    Exercise(
      name: 'Kettlebell Halo',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Cintura Escapular, Core, Tríceps, Antebrazos, Movilidad Torácica',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'overhead_press',
      difficulty: 'Principiante',
      instructions:
          '1. De pie o en media rodilla, sujeta la kettlebell por los cuernos invertida (base hacia arriba) frente al pecho.\n'
          '2. Dibuja círculos lentos y cerrados alrededor de la cabeza manteniendo los codos cerca y la pesa pasando detrás de la nuca.\n'
          '3. Mantén las costillas abajo y el torso completamente inmóvil, alternando el sentido de giro.',
      commonMistakes:
          'Mover la cabeza hacia adelante para esquivar la pesa o arquear la espalda baja al pasarla por atrás.',
    ),
    Exercise(
      name: 'Kettlebell Gorilla Row',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Dorsales, Romboides, Isquiotibiales, Glúteos, Core Isométrico',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'row',
      difficulty: 'Intermedio',
      instructions:
          '1. Coloca dos kettlebells en el suelo entre tus pies con una postura amplia y baja en bisagra de cadera sólida con espalda completamente plana.\n'
          '2. Empuja una pesa contra el suelo para estabilizar el torso mientras remas la otra con fuerza hacia la cadera.\n'
          '3. Alterna cada brazo manteniendo la tensión isométrica en la cadena posterior sin rotar los hombros.',
      commonMistakes:
          'Redondear la columna lumbar o girar excesivamente el tronco en cada remo.',
    ),
    Exercise(
      name: 'Sentadilla Cosaca (Cossack Squat)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Aductores, Glúteos, Isquiotibiales, Movilidad de Cadera y Tobillo',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'lunge',
      difficulty: 'Intermedio',
      instructions:
          '1. Separa los pies muy anchos (más del doble del ancho de hombros) sosteniendo una pesa en goblet o con peso corporal.\n'
          '2. Desplaza el peso hacia una pierna bajando en sentadilla profunda mientras la otra pierna queda completamente estirada con la punta del pie hacia arriba.\n'
          '3. Mantén el talón de la pierna flexionada pegado al suelo y el pecho alto; vuelve al centro y alterna de lado.',
      commonMistakes:
          'Levantar el talón de la pierna de apoyo o dejar que la rodilla colapse hacia adentro.',
    ),

    // =========================================================================
    // 13. IMPLEMENTOS INESTABLES Y STRONGMAN FUNCIONAL
    // =========================================================================
    Exercise(
      name: 'Sandbag Clean / Over the Shoulder (Cargada de Bolsa de Arena al Hombro)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Espalda Alta, Bíceps, Core, Antebrazos',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'deadlift',
      difficulty: 'Avanzado',
      instructions:
          '1. Coloca la bolsa de arena entre los pies, baja la cadera con espalda neutra y abrázala por debajo con los dedos entrelazados.\n'
          '2. Extiende las piernas para subir la bolsa al regazo, reajusta el abrazo pegándola fuerte al pecho.\n'
          '3. Extiende explosivamente la cadera llevando la bolsa sobre un hombro (o pásala por encima alternando lados en cada repetición).',
      commonMistakes:
          'Intentar levantar la bolsa solo con la zona lumbar sin acercarla al centro de gravedad.',
      externalMediaUrl: 'assets/webp/sandbag_clean.webp',
    ),
    Exercise(
      name: 'Sandbag Bear Hug Squat / Carry (Sentadilla / Caminata Abrazando Saco)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Espalda Alta, Core, Glúteos, Bíceps, Estabilizadores Respiratorios',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'squat',
      difficulty: 'Intermedio',
      instructions:
          '1. Abraza la bolsa de arena firmemente contra el pecho y el abdomen manteniendo la espalda alta bien erguida.\n'
          '2. Ejecuta sentadillas profundas controladas (o camina a paso firme en modalidad Carry) manteniendo el abdomen presurizado.\n'
          '3. Evita que el peso de la bolsa cierre tu pecho hacia adelante.',
      commonMistakes:
          'Dejar resbalar la bolsa hacia las caderas o redondear la columna torácica.',
      externalMediaUrl: 'assets/webp/sandbag_bear_hug.webp',
    ),
    Exercise(
      name: 'Med Ball Slams (Lanzamiento de Balón al Suelo)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Dorsales, Recto Abdominal, Core, Hombros, Glúteos, Cuádriceps',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'wall_ball',
      difficulty: 'Principiante',
      instructions:
          '1. Toma un balón medicinal sin rebote (slam ball) y elévalo por encima de la cabeza extendiendo todo el cuerpo hasta las puntas de los pies.\n'
          '2. Contrae con máxima explosividad el abdomen y los dorsales para estrellar el balón contra el suelo justo frente a tus pies acompañando con una flexión de cadera.\n'
          '3. Recoge el balón con la espalda neutra y encadena inmediatamente el siguiente lanzamiento.',
      commonMistakes:
          'Encorvar la espalda baja al recoger el balón o lanzar solo con los brazos sin usar el core.',
      externalMediaUrl: 'assets/webp/med_ball_slams.webp',
    ),
    Exercise(
      name: 'Med Ball Rotational Throws (Lanzamientos Rotacionales contra Pared)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Oblicuos, Cadera, Hombros, Pecho, Glúteos (Potencia Transversal)',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'wall_ball',
      difficulty: 'Intermedio',
      instructions:
          '1. Párate de costado a una pared firme sosteniendo el balón medicinal cerca de la cadera trasera.\n'
          '2. Pivotea el pie trasero y rota explosivamente cadera y tronco lanzando el balón con máxima potencia contra la pared.\n'
          '3. Atrapa el rebote amortiguando con el core y trabaja ambos perfiles por igual.',
      commonMistakes:
          'Rotar solo con los brazos manteniendo el pie trasero clavado al suelo (bloquea la cadera y sobrecarga la rodilla).',
      externalMediaUrl: 'assets/webp/med_ball_rotational_throw.webp',
    ),
    Exercise(
      name: 'Med Ball Chest Pass (Empuje Explosivo Horizontal contra Pared)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Tríceps, Deltoides Anterior, Core, Piernas (Transferencia)',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'bench_press',
      difficulty: 'Principiante',
      instructions:
          '1. Párate frente a una pared sólida con un pie levemente adelantado y el balón medicinal pegado al centro del pecho.\n'
          '2. Empuja el balón horizontalmente con máxima velocidad extendiendo brazos y transfiriendo el peso hacia la pierna delantera.\n'
          '3. Recibe el rebote absorbiendo el impacto hacia el pecho y repite con ritmo explosivo.',
      commonMistakes:
          'Dejar caer los codos demasiado abajo o perder la estabilidad del tronco al recibir el balón.',
      externalMediaUrl: 'assets/webp/med_ball_chest_pass.webp',
    ),
    Exercise(
      name: 'Volteo de Neumático (Tire Flip) y Golpes con Maza (Sledgehammer)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteos, Cuádriceps, Isquiotibiales, Espalda, Pecho, Hombros, Core',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'deadlift',
      difficulty: 'Avanzado',
      instructions:
          '1. Para Tire Flip: apoya pecho y hombros contra el neumático, sujeta el borde inferior con espalda recta y empuja hacia adelante y arriba extendiendo piernas y cadera hasta voltearlo con un empuje final de brazos.\n'
          '2. Para Sledgehammer: adopta postura atlética, eleva la maza sobre un hombro y golpea el neumático con rotación explosiva de core deslizando la mano superior hacia la inferior.',
      commonMistakes:
          'Intentar levantar el neumático tirando con los bíceps (riesgo de lesión) en vez de empujarlo con piernas y cadera.',
      externalMediaUrl: 'assets/webp/tire_flip.webp',
    ),
    Exercise(
      name: 'Macebell 360 / Clubbell Mills',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Manguito Rotador, Antebrazos, Agarre, Core, Oblicuos, Dorsales',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'overhead_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Sujeta el macebell vertical frente al centro del pecho con ambas manos juntas y el core firme.\n'
          '2. Lleva el peso hacia un hombro y déjalo caer detrás de la espalda bajando las manos detrás de la nuca en un péndulo controlado.\n'
          '3. Tira del mango hacia adelante trayendo la cabeza del macebell por el hombro opuesto hasta detenerlo firme al frente.',
      commonMistakes:
          'Arquear la zona lumbar cuando el peso pasa atrás o abrir demasiado los codos perdiendo control del péndulo.',
      externalMediaUrl: 'assets/webp/macebell_360.webp',
    ),

    // =========================================================================
    // 14. ACARREOS Y LOCOMOCIÓN (CARRIES & CRAWLS)
    // =========================================================================
    Exercise(
      name: 'Overhead Carry / Waiter\'s Walk (Paseo del Camarero)',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Estabilidad Escapular, Core Anti-Extensión, Oblicuos, Tríceps, Glúteos',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'overhead_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Presiona una kettlebell o mancuerna sobre la cabeza con el codo completamente extendido y el bíceps alineado cerca de la oreja.\n'
          '2. Baja las costillas, activa fuertemente el abdomen y camina a paso controlado en línea recta.\n'
          '3. Mantén la pelvis nivelada sin inclinarte hacia los lados y repite con el otro brazo.',
      commonMistakes:
          'Hiperextender la zona lumbar para compensar falta de movilidad de hombro o encoger el trapecio hacia la oreja.',
      externalMediaUrl: 'assets/webp/overhead_carry.webp',
    ),
    Exercise(
      name: 'Front Rack Carry (Transporte con Kettlebells al Pecho)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Espalda Alta, Extensores Torácicos, Hombros, Glúteos, Antebrazos',
      equipment: 'Kettlebell / Disco',
      movementPattern: 'shrug',
      difficulty: 'Intermedio',
      instructions:
          '1. Carga dos kettlebells en posición de rack frontal con las muñecas rectas, puños cerca del esternón y codos pegados al torso.\n'
          '2. Mantén la postura torácica erguida y el abdomen firme como un bloque.\n'
          '3. Camina con pasos cortos y controlados respirando de manera diafragmática bajo carga.',
      commonMistakes:
          'Dejar caer los codos o inclinarse hacia atrás hiperextendiendo la espalda baja.',
      externalMediaUrl: 'assets/webp/front_rack_carry.webp',
    ),
    Exercise(
      name: 'Zercher Carry (Transporte con Barra en Pliegue de Codos)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Bíceps, Trapecios, Espalda Alta, Glúteos, Cuádriceps, Core',
      equipment: 'Barra',
      movementPattern: 'shrug',
      difficulty: 'Avanzado',
      instructions:
          '1. Apoya la barra en el pliegue interno de ambos codos (puedes usar almohadilla o buzo grueso) cerrando fuerte los puños frente al pecho.\n'
          '2. Retrae los omóplatos, contrae al máximo el abdomen y despega la barra manteniendo el torso alto.\n'
          '3. Camina con pasos firmes y constantes evitando balanceos laterales.',
      commonMistakes:
          'Inclinar la espalda hacia atrás para sostener la barra o relajar la espalda alta.',
      externalMediaUrl: 'assets/webp/zercher_carry.webp',
    ),
    Exercise(
      name: 'Bear Crawl (Caminata del Oso)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Hombros, Cuádriceps, Serrato Anterior, Estabilizadores, Coordinación',
      equipment: 'Peso Corporal',
      movementPattern: 'mountain_climbers',
      difficulty: 'Principiante',
      instructions:
          '1. Colócate en cuadrupedia con manos bajo hombros y rodillas bajo caderas, luego despega las rodillas apenas 3-5 cm del suelo.\n'
          '2. Avanza de forma contralateral (mano derecha + pie izquierdo al mismo tiempo) con pasos cortos.\n'
          '3. Mantén la espalda completamente plana como una mesa sin balancear la cadera.',
      commonMistakes:
          'Subir demasiado los glúteos hacia el techo o dar pasos demasiado largos perdiendo la alineación lumbar.',
    ),
    Exercise(
      name: 'Crab Walk (Caminata del Cangrejo)',
      muscleGroup: 'Tríceps',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Deltoides Posterior, Core, Apertura de Hombros',
      equipment: 'Peso Corporal',
      movementPattern: 'hip_thrust',
      difficulty: 'Principiante',
      instructions:
          '1. Siéntate en el suelo con pies apoyados y manos detrás de la espalda con los dedos apuntando hacia atrás o ligeramente hacia afuera.\n'
          '2. Eleva la cadera abriendo el pecho y activando glúteos y tríceps.\n'
          '3. Desplázate hacia atrás o hacia adelante moviendo mano y pie opuestos sin dejar caer la cadera.',
      commonMistakes:
          'Dejar colgar los glúteos cerca del piso o encoger los hombros hacia las orejas.',
    ),

    // =========================================================================
    // 15. PLIOMETRÍA, AGILIDAD Y METABÓLICO
    // =========================================================================
    Exercise(
      name: 'Broad Jumps (Saltos Horizontales)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Glúteos, Isquiotibiales, Pantorrillas, Core',
      equipment: 'Peso Corporal',
      movementPattern: 'burpee_broad_jump',
      difficulty: 'Intermedio',
      instructions:
          '1. Párate con los pies al ancho de caderas, lleva los brazos atrás y carga la cadera en una media sentadilla rápida.\n'
          '2. Balancea enérgicamente los brazos hacia adelante mientras extiendes explosivamente caderas, rodillas y tobillos saltando lo más lejos posible.\n'
          '3. Aterriza suave y estable con ambos pies a la vez absorbiendo el impacto en media sentadilla.',
      commonMistakes:
          'Aterrizar con las rodillas rígidas o colapsándolas hacia adentro (valgo de rodilla).',
    ),
    Exercise(
      name: 'Skater Jumps / Lateral Bounds (Saltos Laterales)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Glúteo Medio, Cuádriceps, Aductores, Estabilidad de Rodilla y Tobillo',
      equipment: 'Peso Corporal',
      movementPattern: 'lunge',
      difficulty: 'Intermedio',
      instructions:
          '1. Apóyate sobre una pierna con ligera flexión de rodilla y cadera e impúlsate lateralmente con potencia hacia el lado opuesto.\n'
          '2. Aterriza de forma controlada sobre la pierna contraria amortiguando con glúteo y tobillo sin apoyar el pie libre.\n'
          '3. Estabiliza un instante y encadena el salto de regreso al otro lado.',
      commonMistakes:
          'Perder la alineación de la rodilla hacia adentro al aterrizar o inclinarse excesivamente con la espalda encorvada.',
    ),
    Exercise(
      name: 'Depth Jumps (Saltos en Profundidad desde Cajón)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuádriceps, Glúteos, Pantorrillas, Tendón de Aquiles (Reactividad)',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'squat',
      difficulty: 'Avanzado',
      instructions:
          '1. Súbete a un cajón de altura moderada (30-50 cm) y da un paso al frente dejándote caer suavemente (sin saltar hacia arriba al salir).\n'
          '2. Al tocar el suelo con ambos pies, busca el mínimo tiempo de contacto posible rebotando de inmediato en un salto vertical máximo.\n'
          '3. Aterriza controlado y descansa bien entre repeticiones para mantener la máxima reactividad.',
      commonMistakes:
          'Usar un cajón demasiado alto perdiendo velocidad de rebote o permanecer hundido en el suelo demasiado tiempo.',
    ),
    Exercise(
      name: 'Pogo Jumps (Saltos Reactivos de Tobillo)',
      muscleGroup: 'Pantorrillas y Antebrazos',
      secondaryMuscles: 'Gemelos, Sóleo, Tendón de Aquiles, Estabilidad de Pie y Core',
      equipment: 'Peso Corporal',
      movementPattern: 'calf_raise',
      difficulty: 'Principiante',
      instructions:
          '1. De pie con postura erguida, realiza saltos verticales rápidos y rítmicos usando principalmente la rigidez elástica de tobillos y gemelos.\n'
          '2. Mantén las rodillas casi extendidas (solo un micro-desbloqueo) y las puntas de los pies activas hacia arriba en el aire (dorsiflexión).\n'
          '3. Minimiza el tiempo de contacto del metatarso contra el suelo en cada rebote.',
      commonMistakes:
          'Flexionar demasiado las rodillas y caderas convirtiéndolo en saltos lentos o aterrizar sobre los talones.',
    ),
    Exercise(
      name: 'Burpee Box Jump Over (Burpees y Variantes)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Cuerpo Completo: Piernas, Pecho, Hombros, Tríceps, Core',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'burpee_broad_jump',
      difficulty: 'Avanzado',
      instructions:
          '1. Ejecuta un burpee completo frente al cajón tocando el pecho contra el suelo.\n'
          '2. Empuja con brazos, salta llevando los pies cerca del cajón y salta con ambos pies encima de él.\n'
          '3. Baja por el lado opuesto del cajón (dando un paso o saltando suave), gira y encadena el siguiente burpee.',
      commonMistakes:
          'No apoyar completamente ambos pies arriba del cajón o bajar saltando bruscamente fatigando los tendones de Aquiles.',
      externalMediaUrl: 'assets/webp/burpee_box_jump_over.webp',
    ),
    Exercise(
      name: 'Saltos a la Soga (Single Unders y Double Unders)',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Pantorrillas, Hombros, Antebrazos, Core, Coordinación',
      equipment: 'Cardio / Ergómetro',
      movementPattern: 'calf_raise',
      difficulty: 'Principiante',
      instructions:
          '1. Sostén los mangos con codos cerca de las costillas y gira la soga usando exclusivamente las muñecas.\n'
          '2. Para Single Unders realiza rebotes bajos y elásticos; para Double Unders salta ligeramente más alto y acelera el giro de muñecas para que la soga pase dos veces bajo los pies en cada salto.\n'
          '3. Mantén el cuerpo recto y la mirada fija al frente.',
      commonMistakes:
          'Doblar las rodillas hacia atrás (patada de talón) o abrir demasiado los brazos acortando la soga.',
    ),
    Exercise(
      name: 'Sprints en Cinta Curva (AirRunner) y Shuttle Runs',
      muscleGroup: 'Cardio / Funcional',
      secondaryMuscles: 'Isquiotibiales, Glúteos, Cuádriceps, Pantorrillas, Core',
      equipment: 'Cardio / Ergómetro',
      movementPattern: 'lunge',
      difficulty: 'Intermedio',
      instructions:
          '1. En cinta curva (AirRunner): inclina levemente el cuerpo adelante y pisa en el tercio delantero de la banda para acelerar de inmediato con braceo potente.\n'
          '2. En Shuttle Runs: acelera al máximo entre dos marcas, baja el centro de gravedad para frenar y cambiar de dirección explosivamente sin perder tracción.',
      commonMistakes:
          'Talonar en exceso en la cinta curva o frenar con el torso muy erguido al cambiar de dirección.',
    ),

    // =========================================================================
    // 16. CALISTENIA FUNCIONAL, GIMNÁSTICOS Y SUSPENSIÓN (TRX / ANILLAS)
    // =========================================================================
    Exercise(
      name: 'Muscle-Up (en Barra o Anillas)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Dorsales, Pecho, Tríceps, Hombros, Antebrazos, Core',
      equipment: 'Peso Corporal',
      movementPattern: 'lat_pulldown',
      difficulty: 'Avanzado',
      instructions:
          '1. Sujeta la barra o anillas (idealmente con agarre falso en anillas) y realiza una tracción explosiva llevando el pecho hacia el soporte.\n'
          '2. En el punto más alto del tirón, proyecta el pecho rápido hacia adelante rotando los codos por encima de la barra/anillas (transición).\n'
          '3. Empuja con fuerza realizando un fondo completo hasta bloquear los brazos arriba.',
      commonMistakes:
          'Hacer la transición de un solo codo ("chicken wing") en lugar de pasar ambos hombros de forma simétrica.',
    ),
    Exercise(
      name: 'Toes-to-Bar (Pies a la Barra)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Recto Abdominal, Flexores de Cadera, Dorsales, Agarre',
      equipment: 'Peso Corporal',
      movementPattern: 'crunch',
      difficulty: 'Avanzado',
      instructions:
          '1. Cuelga de la barra fija con agarre prono al ancho de los hombros y activa los dorsales empujando la barra hacia abajo.\n'
          '2. Eleva las piernas (estrictas o con ritmo controlado de kipping) hasta tocar la barra con las puntas de ambos pies simultáneamente.\n'
          '3. Controla el descenso evitando balanceos descontrolados.',
      commonMistakes:
          'Colgar pasivamente sin activar hombros/dorsales o no completar el toque real de los pies en la barra.',
    ),
    Exercise(
      name: 'Rope Climb (Trepa de Soga)',
      muscleGroup: 'Espalda',
      secondaryMuscles: 'Bíceps, Antebrazos (Agarre Extremo), Dorsales, Core, Piernas',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'lat_pulldown',
      difficulty: 'Avanzado',
      instructions:
          '1. Salta sujetando la soga lo más alto posible y eleva las rodillas al pecho para trabar la soga firmemente entre los pies (J-Hook o S-Wrap).\n'
          '2. Párate sobre el bloqueo de los pies extendiendo las piernas mientras subes las manos alternadamente.\n'
          '3. Desciende mano sobre mano controlando la fricción con los pies (nunca te deslices rápido para evitar quemaduras).',
      commonMistakes:
          'Intentar trepar solo con fuerza de brazos sin usar el bloqueo de pies o bajar deslizándose sin control.',
    ),
    Exercise(
      name: 'Handstand Push-Ups (Flexiones en Vertical) y Wall Walks',
      muscleGroup: 'Hombros',
      secondaryMuscles: 'Deltoides, Tríceps, Trapecio Superior, Core, Estabilidad Escapular',
      equipment: 'Peso Corporal',
      movementPattern: 'overhead_press',
      difficulty: 'Avanzado',
      instructions:
          '1. Para Wall Walks: inicia en plancha con los pies contra la pared y camina con pies hacia arriba y manos hacia atrás hasta quedar pecho-a-pared; vuelve controlado.\n'
          '2. Para HSPU: en vertical apoyado contra la pared, baja controladamente hasta apoyar la coronilla en una colchoneta formando trípode con las manos, y empuja fuerte hasta extender los brazos.',
      commonMistakes:
          'Arquear excesivamente la zona lumbar ("banana back") o alinear manos y cabeza en línea recta en vez de triángulo.',
    ),
    Exercise(
      name: 'Pistol Squats (Sentadilla a una Pierna)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Glúteos, Isquiotibiales, Core, Equilibrio, Movilidad de Tobillo',
      equipment: 'Peso Corporal',
      movementPattern: 'squat',
      difficulty: 'Avanzado',
      instructions:
          '1. De pie sobre una pierna, extiende la pierna libre recta al frente sin que toque el suelo y extiende los brazos adelante como contrapeso.\n'
          '2. Desciende lentamente en sentadilla profunda manteniendo toda la planta y el talón del pie de apoyo pegados al piso.\n'
          '3. Empuja con fuerza con la pierna de trabajo hasta volver a la posición erguida.',
      commonMistakes:
          'Despegar el talón de apoyo o dejar que la rodilla se meta hacia adentro al iniciar la subida.',
    ),
    Exercise(
      name: 'Ring Dips y Ring Rows (en Anillas o TRX)',
      muscleGroup: 'Pecho',
      secondaryMuscles: 'Tríceps, Dorsales, Romboides, Hombros, Estabilizadores en Inestabilidad',
      equipment: 'Peso Corporal',
      movementPattern: 'bench_press',
      difficulty: 'Intermedio',
      instructions:
          '1. Para Ring Dips: sostente sobre las anillas con brazos bloqueados, baja controladamente con las anillas pegadas al cuerpo hasta pasar los 90° y empuja girando levemente las palmas hacia afuera arriba.\n'
          '2. Para Ring/TRX Rows: colócate inclinado boca arriba en plancha recta y rema llevando las anillas al costado del pecho juntando escápulas.',
      commonMistakes:
          'Dejar que las anillas se abran lateralmente durante el fondo o doblar la cadera durante el remo en suspensión.',
    ),
    Exercise(
      name: 'L-Sit (Escuadra Isométrica)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Flexores de Cadera, Tríceps, Depresores Escapulares, Cuádriceps',
      equipment: 'Peso Corporal',
      movementPattern: 'plank',
      difficulty: 'Avanzado',
      instructions:
          '1. Apoya las manos en paralelas, anillas o el suelo y empuja fuerte hacia abajo deprimiendo los hombros (lejos de las orejas).\n'
          '2. Eleva ambas piernas juntas y totalmente extendidas paralelas al suelo formando una "L" de 90° con el torso.\n'
          '3. Sostén la contracción isométrica respirando corto y controlado.',
      commonMistakes:
          'Hundirse entre los hombros o flexionar las rodillas si buscas la versión estricta.',
    ),
    Exercise(
      name: 'Plancha de Copenhague (Copenhagen Plank)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Aductores (Cadena Cerrada), Oblicuos, Glúteo Medio, Estabilidad Pélvica',
      equipment: 'Peso Corporal',
      movementPattern: 'plank',
      difficulty: 'Intermedio',
      instructions:
          '1. Colócate de costado apoyando el antebrazo bajo el hombro y la cara interna de la pierna superior (rodilla o tobillo) sobre un banco.\n'
          '2. Eleva la cadera formando una línea recta lateral desde cabeza hasta pies y despega la pierna inferior del suelo.\n'
          '3. Sostén firmemente la posición activando aductores y oblicuos; luego cambia de lado.',
      commonMistakes:
          'Dejar caer la cadera hacia el suelo o rotar el torso hacia adelante.',
    ),
    Exercise(
      name: 'TRX Atomic Pike / Fallout',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Recto Abdominal, Transverso, Flexores de Cadera, Dorsales, Hombros',
      equipment: 'Funcional / Trineo / Saco',
      movementPattern: 'plank',
      difficulty: 'Intermedio',
      instructions:
          '1. Para Atomic Pike: coloca los pies en los estribos del TRX en plancha alta, luego eleva la cadera al techo manteniendo las piernas estiradas formando una "V" invertida y regresa lento a plancha.\n'
          '2. Para TRX Fallout: de pie sujetando los agarres, inclina todo el cuerpo hacia adelante extendiendo los brazos por encima de la cabeza sin arquear la zona lumbar y vuelve contrayendo abdomen y dorsales.',
      commonMistakes:
          'Dejar caer la espalda baja en la extensión (hiperextensión lumbar) o hacer los movimientos con impulso.',
    ),

    // =========================================================================
    // 17. TRABAJO ESPECÍFICO EN PLANOS FRONTAL Y TRANSVERSAL
    // =========================================================================
    Exercise(
      name: 'Estocadas Laterales (Lateral Lunges)',
      muscleGroup: 'Cuádriceps',
      secondaryMuscles: 'Aductores, Glúteo Mayor y Medio, Isquiotibiales, Core',
      equipment: 'Mancuernas',
      movementPattern: 'lunge',
      difficulty: 'Principiante',
      instructions:
          '1. De pie con ambos pies apuntando al frente, da un paso amplio hacia un costado manteniendo la otra pierna completamente estirada.\n'
          '2. Lleva la cadera hacia atrás y flexiona la rodilla de la pierna lateral manteniendo el pecho erguido y toda la planta apoyada.\n'
          '3. Empuja con fuerza el suelo para volver a la posición inicial y alterna ambos lados.',
      commonMistakes:
          'Girar el pie hacia afuera de forma descontrolada o dejar caer el torso hacia adelante.',
    ),
    Exercise(
      name: 'Estocadas Cruzadas (Curtsy Lunges)',
      muscleGroup: 'Isquios y Glúteos',
      secondaryMuscles: 'Glúteo Medio (Foco Principal), Cuádriceps, Estabilizadores de Cadera',
      equipment: 'Mancuernas',
      movementPattern: 'lunge',
      difficulty: 'Principiante',
      instructions:
          '1. De pie con el torso firme, lleva una pierna hacia atrás y en diagonal cruzándola por detrás de la pierna de apoyo.\n'
          '2. Desciende controladamente hasta que la rodilla trasera quede cerca del suelo manteniendo las caderas y el pecho orientados al frente.\n'
          '3. Empuja con el talón delantero apretando el glúteo medio para subir y alterna.',
      commonMistakes:
          'Rotar excesivamente la pelvis siguiendo la pierna trasera o cruzar demasiado forzando la rodilla delantera.',
    ),
    Exercise(
      name: 'Diagonales en Polea (Chops & Lifts)',
      muscleGroup: 'Abdomen y Core',
      secondaryMuscles: 'Oblicuos, Transverso, Hombros, Dorsales, Glúteos (Plano Transversal)',
      equipment: 'Polea / Cable',
      movementPattern: 'row',
      difficulty: 'Principiante',
      instructions:
          '1. Colócate de costado a la columna de poleas (de pie o en media rodilla) sujetando el agarre con ambas manos.\n'
          '2. Para Chops (de arriba a abajo) tira en diagonal desde el hombro cercano a la polea hasta la cadera opuesta; para Lifts (de abajo a arriba) sube en diagonal inversa.\n'
          '3. Mantén brazos semirrígidos y genera la potencia rotando y frenando desde el core con total control.',
      commonMistakes:
          'Jalar únicamente doblando los brazos sin controlar la rotación del tronco o dejar que el peso te tire de vuelta sin freno.',
    ),
  ];

  /// Plantillas prearmadas listas para importar en 1 clic
  static List<Map<String, dynamic>> getPresetRoutineTemplates() {
    return [
      {
        'name': 'Rutina Híbrida: Fuerza + Circuitos Metabólicos (5 Días)',
        'days_per_week': 5,
        'description':
            'Combina bloques de fuerza y accesorios de musculación con circuitos metabólicos reales (EMOM 20\' / 40\', AMRAP 15\', Rondas con Trineo/Thrusters y HIIT final). Adaptada 100% al plan híbrido de 5 días.',
        'days': [
          {
            'day_number': 1,
            'day_name': 'Día 1: Tracción y Potencia Cardíaca',
            'blocks': [
              {
                'name': 'Bloque A (Fuerza)',
                'block_type': 'strength',
                'exercises': [
                  {'name': 'Peso Muerto Convencional o Sumo con Barra', 'sets': 3, 'reps': '6-8'},
                  {'name': 'Dominadas Pronas (Pull-Ups)', 'sets': 3, 'reps': '8-10', 'notes': 'O alternar con Remo con barra'},
                ],
              },
              {
                'name': 'Bloque B (Accesorios)',
                'block_type': 'strength',
                'exercises': [
                  {'name': 'Remo Unilateral con Mancuerna (Serrucho)', 'sets': 3, 'reps': '12'},
                  {'name': 'Curl de Bíceps con Barra Recta', 'sets': 3, 'reps': '15'},
                ],
              },
              {
                'name': 'Bloque C (Híbrido / Metabólico)',
                'block_type': 'emom',
                'duration_minutes': 20,
                'rounds': 5,
                'notes': 'Alterna 1 ejercicio cada minuto durante 20 minutos (5 vueltas completas).',
                'exercises': [
                  {'name': 'Máquina de Remo (Rowing Ergómetro)', 'sets': 1, 'reps': 'Minuto 1'},
                  {'name': 'Paseos de Granjero con Pesas Rusas (Farmer\'s Carry)', 'sets': 1, 'reps': 'Minuto 2'},
                  {'name': 'Escaladores (Mountain Climbers)', 'sets': 1, 'reps': 'Minuto 3'},
                  {'name': 'Burpee Broad Jumps (Burpee con Salto Largo)', 'sets': 1, 'reps': 'Minuto 4'},
                ],
              },
            ],
          },
          {
            'day_number': 2,
            'day_name': 'Día 2: Empuje y Resistencia de Brazos',
            'blocks': [
              {
                'name': 'Bloque A (Fuerza)',
                'block_type': 'strength',
                'exercises': [
                  {'name': 'Press de Banca Plano con Barra', 'sets': 3, 'reps': '8', 'notes': 'Con barra o mancuernas'},
                  {'name': 'Press Militar con Barra de Pie o Sentado (Overhead Press)', 'sets': 3, 'reps': '8'},
                ],
              },
              {
                'name': 'Bloque B (Accesorios)',
                'block_type': 'strength',
                'exercises': [
                  {'name': 'Flexiones de Brazos (Push-Ups)', 'sets': 3, 'reps': 'al fallo'},
                  {'name': 'Elevaciones Laterales con Mancuernas', 'sets': 3, 'reps': '15'},
                ],
              },
              {
                'name': 'Bloque C (Híbrido / Metabólico)',
                'block_type': 'amrap',
                'duration_minutes': 15,
                'notes': 'Completa la mayor cantidad de rondas posibles en 15 minutos continuos.',
                'exercises': [
                  {'name': 'Wall Balls (Lanzamiento de Balón Medicinal a Pared)', 'sets': 1, 'reps': '20 reps'},
                  {'name': 'SkiErg (Máquina de Esquí Nórdico)', 'sets': 1, 'reps': '20 Calorías'},
                  {'name': 'Devil Press con Mancuernas', 'sets': 1, 'reps': '10 reps'},
                  {'name': 'Mercenarios / Renegade Row con Mancuernas', 'sets': 1, 'reps': '10 reps'},
                  {'name': 'Plancha con Toque de Hombros (Shoulder Taps)', 'sets': 1, 'reps': '30 reps'},
                ],
              },
            ],
          },
          {
            'day_number': 3,
            'day_name': 'Día 3: Cadena Posterior & Poder Explosivo',
            'blocks': [
              {
                'name': 'Bloque A (Fuerza)',
                'block_type': 'strength',
                'exercises': [
                  {'name': 'Sentadilla Goblet con Mancuerna o Kettlebell', 'sets': 4, 'reps': '10', 'notes': 'Profunda con Pesa Rusa pesada'},
                  {'name': 'Hip Thrust con Barra (Empuje de Cadera)', 'sets': 4, 'reps': '12'},
                ],
              },
              {
                'name': 'Bloque B (Accesorios)',
                'block_type': 'strength',
                'exercises': [
                  {'name': 'Sentadilla Búlgara con Mancuernas o Barra', 'sets': 3, 'reps': '12'},
                  {'name': 'Zancadas / Estocadas con Mancuernas o Barra (Lunges)', 'sets': 3, 'reps': '10'},
                ],
              },
              {
                'name': 'Bloque C (Híbrido)',
                'block_type': 'rounds',
                'rounds': 6,
                'notes': 'Completa las 6 rondas manteniendo buena técnica en trineo y explosividad en swings.',
                'exercises': [
                  {'name': 'Empuje de Trineo Pesado (Sled Push)', 'sets': 1, 'reps': '20 metros'},
                  {'name': 'Sentadillas con Empuje (Thrusters con Mancuernas o Barra)', 'sets': 1, 'reps': '15 reps'},
                  {'name': 'Tirón de Trineo hacia Atrás (Sled Pull)', 'sets': 1, 'reps': '20 metros'},
                  {'name': 'Swing con Pesa Rusa o Mancuerna (Kettlebell Swing)', 'sets': 1, 'reps': '20 reps'},
                ],
              },
            ],
          },
          {
            'day_number': 4,
            'day_name': 'Día 4: Full Body Híbrido (Capacidad Aeróbica)',
            'day_notes': 'Este día busca un ritmo constante (Zona 2-3 de cardio) combinado con movimientos funcionales.',
            'blocks': [
              {
                'name': 'Bloque Único (EMOM Aeróbico)',
                'block_type': 'emom',
                'duration_minutes': 40,
                'rounds': 8,
                'notes': '8 vueltas en total rotando 1 estación por minuto (ritmo constante Zona 2-3).',
                'exercises': [
                  {'name': 'SkiErg (Máquina de Esquí Nórdico)', 'sets': 1, 'reps': 'Minuto 1'},
                  {'name': 'Estocadas Caminadas con Corebag / Saco en Espalda', 'sets': 1, 'reps': 'Minuto 2'},
                  {'name': 'Bici Fija / Assault Bike (Bicicleta Cardio)', 'sets': 1, 'reps': 'Minuto 3'},
                  {'name': 'Subidas al Cajón (Box Step-Ups / Box Jumps)', 'sets': 1, 'reps': 'Minuto 4'},
                  {'name': 'Máquina de Remo (Rowing Ergómetro)', 'sets': 1, 'reps': 'Minuto 5'},
                ],
              },
            ],
          },
          {
            'day_number': 5,
            'day_name': 'Día 5: Compuestos + HIIT Final',
            'blocks': [
              {
                'name': 'Bloque A (Fuerza)',
                'block_type': 'strength',
                'exercises': [
                  {'name': 'Clean con Barra (Cargada de Potencia / Power Clean)', 'sets': 4, 'reps': '6-8'},
                  {'name': 'Press Militar con Barra de Pie o Sentado (Overhead Press)', 'sets': 4, 'reps': '6-8'},
                ],
              },
              {
                'name': 'Bloque B (Circuito Compuesto)',
                'block_type': 'rounds',
                'rounds': 4,
                'exercises': [
                  {'name': 'Snatch con Mancuerna (Arranque Unilateral / DB Snatch)', 'sets': 1, 'reps': '12 reps'},
                  {'name': 'Sumo Deadlift High Pull (Peso Muerto Sumo + Remo al Mentón)', 'sets': 1, 'reps': '12 reps'},
                  {'name': 'Battle Ropes (Cuerdas de Batalla)', 'sets': 1, 'reps': '30 seg'},
                ],
              },
              {
                'name': 'Bloque C (HIIT Quema-Grasa)',
                'block_type': 'hiit',
                'rounds': 20,
                'work_seconds': 30,
                'rest_seconds': 30,
                'notes': '20 Rondas de 30 segundos de sprint máximo / 30 segundos de descanso pasivo.',
                'exercises': [
                  {'name': 'Sprint / Carrera de Alta Intensidad (HIIT)', 'sets': 1, 'reps': '30" sprint / 30" desc.'},
                ],
              },
            ],
          },
        ],
      },
      {
        'name': 'Push / Pull / Legs (Empuje - Tirón - Pierna)',
        'days_per_week': 3,
        'description':
            'División científica de 3 días (escalable a 6 días) que agrupa músculos por patrón biomecánico: Día 1 Empuje (Pecho, Hombro, Tríceps), Día 2 Tirón (Espalda, Bíceps) y Día 3 Piernas completas.',
        'days': [
          {
            'day_number': 1,
            'day_name': 'Día 1: Push (Pecho, Hombros y Tríceps)',
            'exercises': [
              {'name': 'Press de Banca Plano con Barra', 'sets': 4, 'reps': '6-8'},
              {'name': 'Press Inclinado con Mancuernas', 'sets': 3, 'reps': '8-10'},
              {'name': 'Cruce de Poleas Altas (Cable Crossover)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Press Militar con Barra de Pie o Sentado (Overhead Press)', 'sets': 3, 'reps': '8-10'},
              {'name': 'Elevaciones Laterales con Mancuernas', 'sets': 4, 'reps': '12-15'},
              {'name': 'Extensión de Tríceps en Polea Alta con Cuerda (Soga)', 'sets': 3, 'reps': '10-12'},
            ],
          },
          {
            'day_number': 2,
            'day_name': 'Día 2: Pull (Espalda, Deltoides Post. y Bíceps)',
            'exercises': [
              {'name': 'Jalón al Pecho en Polea Alta (Agarre Ancho)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Remo con Barra Inclinado (Agarre Prono o Supino)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Remo en Polea Baja Sentado (Gironda)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Face Pull en Polea con Soga (Tirón a la Cara)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Curl de Bíceps con Barra EZ (Barra W)', 'sets': 3, 'reps': '8-12'},
              {'name': 'Curl Martillo con Mancuernas (Hammer Curl)', 'sets': 3, 'reps': '10-12'},
            ],
          },
          {
            'day_number': 3,
            'day_name': 'Día 3: Legs (Cuádriceps, Isquios, Glúteo y Gemelo)',
            'exercises': [
              {'name': 'Sentadilla Libre con Barra (Back Squat)', 'sets': 4, 'reps': '6-8'},
              {'name': 'Peso Muerto Rumano con Barra (RDL)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Prensa de Piernas 45° (Leg Press)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Curl Femoral Tumbado en Máquina (Lying Leg Curl)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Extensiones de Cuádriceps en Máquina (Leg Extension)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Elevación de Talones de Pie en Máquina o Multipower (Gemelos)', 'sets': 4, 'reps': '12-15'},
            ],
          },
        ],
      },
      {
        'name': 'Torso / Pierna (Upper / Lower - 4 Días)',
        'days_per_week': 4,
        'description':
            'Frecuencia 2 por grupo muscular ideal para hipertrofia y fuerza. Alterna 2 sesiones de tren superior y 2 sesiones de tren inferior por semana.',
        'days': [
          {
            'day_number': 1,
            'day_name': 'Día 1: Torso A (Énfasis Fuerza Horizontal)',
            'exercises': [
              {'name': 'Press de Banca Plano con Barra', 'sets': 4, 'reps': '6-8'},
              {'name': 'Remo con Barra Inclinado (Agarre Prono o Supino)', 'sets': 4, 'reps': '6-8'},
              {'name': 'Press Inclinado con Mancuernas', 'sets': 3, 'reps': '8-10'},
              {'name': 'Jalón al Pecho en Polea Alta (Agarre Ancho)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Elevaciones Laterales con Mancuernas', 'sets': 3, 'reps': '12-15'},
              {'name': 'Press Francés / Rompecráneos con Barra EZ (Skullcrushers)', 'sets': 3, 'reps': '10-12'},
            ],
          },
          {
            'day_number': 2,
            'day_name': 'Día 2: Pierna A (Énfasis Cuádriceps)',
            'exercises': [
              {'name': 'Sentadilla Libre con Barra (Back Squat)', 'sets': 4, 'reps': '6-8'},
              {'name': 'Peso Muerto Rumano con Mancuernas', 'sets': 3, 'reps': '8-10'},
              {'name': 'Prensa de Piernas 45° (Leg Press)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Extensiones de Cuádriceps en Máquina (Leg Extension)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Elevación de Talones de Pie en Máquina o Multipower (Gemelos)', 'sets': 4, 'reps': '12-15'},
              {'name': 'Crunch Abdominal en Polea Alta (Cable Crunch)', 'sets': 3, 'reps': '12-15'},
            ],
          },
          {
            'day_number': 3,
            'day_name': 'Día 3: Torso B (Énfasis Hipertrofia y Vertical)',
            'exercises': [
              {'name': 'Press Militar con Barra de Pie o Sentado (Overhead Press)', 'sets': 4, 'reps': '6-8'},
              {'name': 'Dominadas Pronas (Pull-Ups)', 'sets': 4, 'reps': '6-10'},
              {'name': 'Press de Banca Plano con Mancuernas', 'sets': 3, 'reps': '8-12'},
              {'name': 'Remo Unilateral con Mancuerna (Serrucho)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Aperturas en Máquina Contractora (Pec Deck / Mariposa)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Curl Alterno o Simultáneo con Mancuernas (Con Supinación)', 'sets': 3, 'reps': '10-12'},
            ],
          },
          {
            'day_number': 4,
            'day_name': 'Día 4: Pierna B (Énfasis Cadena Posterior y Glúteo)',
            'exercises': [
              {'name': 'Peso Muerto Convencional o Sumo con Barra', 'sets': 4, 'reps': '5-6'},
              {'name': 'Hip Thrust con Barra (Empuje de Cadera)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Sentadilla Búlgara con Mancuernas o Barra', 'sets': 3, 'reps': '10-12'},
              {'name': 'Curl Femoral Sentado en Máquina (Seated Leg Curl)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Elevación de Talones Sentado en Máquina (Sóleo)', 'sets': 4, 'reps': '12-15'},
              {'name': 'Elevación de Piernas Colgado en Barra o Silla Romana', 'sets': 3, 'reps': '12-15'},
            ],
          },
        ],
      },
      {
        'name': 'Full Body (Cuerpo Completo - 3 Días)',
        'days_per_week': 3,
        'description':
            'Entrena todos los grandes grupos musculares en cada sesión con alta eficiencia (Lunes, Miércoles y Viernes). Excelente para principiantes e intermedios.',
        'days': [
          {
            'day_number': 1,
            'day_name': 'Día 1: Full Body A',
            'exercises': [
              {'name': 'Sentadilla Libre con Barra (Back Squat)', 'sets': 4, 'reps': '6-8'},
              {'name': 'Press de Banca Plano con Barra', 'sets': 4, 'reps': '6-8'},
              {'name': 'Remo en Polea Baja Sentado (Gironda)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Elevaciones Laterales con Mancuernas', 'sets': 3, 'reps': '12-15'},
              {'name': 'Curl de Bíceps con Barra EZ (Barra W)', 'sets': 3, 'reps': '10-12'},
            ],
          },
          {
            'day_number': 2,
            'day_name': 'Día 2: Full Body B',
            'exercises': [
              {'name': 'Peso Muerto Rumano con Barra (RDL)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Press de Hombros Sentado con Mancuernas', 'sets': 4, 'reps': '8-10'},
              {'name': 'Jalón al Pecho en Polea Alta (Agarre Ancho)', 'sets': 4, 'reps': '8-12'},
              {'name': 'Prensa de Piernas 45° (Leg Press)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Extensión de Tríceps en Polea Alta con Cuerda (Soga)', 'sets': 3, 'reps': '10-12'},
            ],
          },
          {
            'day_number': 3,
            'day_name': 'Día 3: Full Body C',
            'exercises': [
              {'name': 'Hip Thrust con Barra (Empuje de Cadera)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Press Inclinado con Mancuernas', 'sets': 4, 'reps': '8-10'},
              {'name': 'Remo Unilateral con Mancuerna (Serrucho)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Extensiones de Cuádriceps en Máquina (Leg Extension)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Face Pull en Polea con Soga (Tirón a la Cara)', 'sets': 3, 'reps': '12-15'},
            ],
          },
        ],
      },
      {
        'name': 'División Clásica Culturista Weider (5 Días)',
        'days_per_week': 5,
        'description':
            'Alto volumen localizado por grupo muscular en 5 sesiones semanales dedicadas.',
        'days': [
          {
            'day_number': 1,
            'day_name': 'Día 1: Pecho y Abdomen',
            'exercises': [
              {'name': 'Press de Banca Plano con Barra', 'sets': 4, 'reps': '6-8'},
              {'name': 'Press Inclinado con Mancuernas', 'sets': 4, 'reps': '8-10'},
              {'name': 'Fondos en Paralelas para Pecho (Dips)', 'sets': 3, 'reps': '8-12'},
              {'name': 'Cruce de Poleas Altas (Cable Crossover)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Crunch Abdominal en Polea Alta (Cable Crunch)', 'sets': 4, 'reps': '12-15'},
            ],
          },
          {
            'day_number': 2,
            'day_name': 'Día 2: Espalda y Trapecios',
            'exercises': [
              {'name': 'Dominadas Pronas (Pull-Ups)', 'sets': 4, 'reps': '6-10'},
              {'name': 'Remo con Barra Inclinado (Agarre Prono o Supino)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Jalón al Pecho con Agarre Neutro / Triángulo (Close-Grip)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Pull-Over en Polea Alta con Brazos Rectos', 'sets': 3, 'reps': '12-15'},
              {'name': 'Encogimientos de Hombros con Mancuernas o Barra (Shrugs)', 'sets': 4, 'reps': '12-15'},
            ],
          },
          {
            'day_number': 3,
            'day_name': 'Día 3: Hombros y Pantorrillas',
            'exercises': [
              {'name': 'Press Militar con Barra de Pie o Sentado (Overhead Press)', 'sets': 4, 'reps': '6-8'},
              {'name': 'Press Arnold con Mancuernas', 'sets': 3, 'reps': '8-10'},
              {'name': 'Elevaciones Laterales con Mancuernas', 'sets': 4, 'reps': '12-15'},
              {'name': 'Pájaros con Mancuernas (Elevaciones Posteriores Inclinado)', 'sets': 4, 'reps': '12-15'},
              {'name': 'Elevación de Talones de Pie en Máquina o Multipower (Gemelos)', 'sets': 4, 'reps': '12-15'},
            ],
          },
          {
            'day_number': 4,
            'day_name': 'Día 4: Piernas Completas',
            'exercises': [
              {'name': 'Sentadilla Libre con Barra (Back Squat)', 'sets': 4, 'reps': '6-8'},
              {'name': 'Prensa de Piernas 45° (Leg Press)', 'sets': 4, 'reps': '10-12'},
              {'name': 'Peso Muerto Rumano con Barra (RDL)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Extensiones de Cuádriceps en Máquina (Leg Extension)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Curl Femoral Tumbado en Máquina (Lying Leg Curl)', 'sets': 3, 'reps': '10-12'},
            ],
          },
          {
            'day_number': 5,
            'day_name': 'Día 5: Brazos (Bíceps, Tríceps y Antebrazo)',
            'exercises': [
              {'name': 'Press de Banca con Agarre Cerrado (Close-Grip Bench Press)', 'sets': 4, 'reps': '8-10'},
              {'name': 'Curl de Bíceps con Barra Recta', 'sets': 4, 'reps': '8-10'},
              {'name': 'Press Francés / Rompecráneos con Barra EZ (Skullcrushers)', 'sets': 3, 'reps': '10-12'},
              {'name': 'Curl de Bíceps en Banco Inclinado con Mancuernas', 'sets': 3, 'reps': '10-12'},
              {'name': 'Extensión de Tríceps en Polea Alta con Cuerda (Soga)', 'sets': 3, 'reps': '12-15'},
              {'name': 'Curl Martillo con Mancuernas (Hammer Curl)', 'sets': 3, 'reps': '10-12'},
            ],
          },
        ],
      },
    ];
  }
}
