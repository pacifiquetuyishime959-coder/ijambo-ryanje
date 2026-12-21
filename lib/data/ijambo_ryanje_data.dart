class IjamboRyanjeTopic {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const IjamboRyanjeTopic({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

class IjamboRyanjeService {
  final String name;
  final String typeFr;
  final String typeRn;
  final String location;
  final String hours;

  const IjamboRyanjeService({
    required this.name,
    required this.typeFr,
    required this.typeRn,
    required this.location,
    required this.hours,
  });
}

class IjamboRyanjeQuizItem {
  final String questionFr;
  final String questionRn;
  final String answerFr;
  final String answerRn;

  const IjamboRyanjeQuizItem({
    required this.questionFr,
    required this.questionRn,
    required this.answerFr,
    required this.answerRn,
  });
}

const List<IjamboRyanjeTopic> ijamboRyanjeTopics = [
  IjamboRyanjeTopic(
    id: 'vbg',
    icon: '🛡️',
    titleFr: 'Comprendre les violences basées sur le genre',
    titleRn: 'Kumenya amabi afatiye ku gitsina',
    pointsFr: [
      'Violences physiques : coups, blessures, bousculades ou toute agression.',
      'Violences sexuelles : viol, attouchements imposés ou rapports sans consentement.',
      'Violences psychologiques : humiliations, menaces, insultes et isolement.',
      'Violences économiques : contrôle abusif de l’argent ou empêchement de travailler.',
    ],
    pointsRn: [
      'Guhohoterwa ku mubiri : gukubita, gukomeretsa canke gusunitsa.',
      'Gufatwa ku nguvu : gufatwa ku nguvu canke gukorwako udashaka.',
      'Guhohoterwa mu mutwe : gutukwa, guterwa ubwoba no gutandukanywa n’abandi.',
      'Guhohoterwa mu butunzi : kubuzwa gukora canke gucungera amafaranga yose wenyene.',
    ],
  ),
  IjamboRyanjeTopic(
    id: 'after',
    icon: '🏥',
    titleFr: 'Que faire après une violence sexuelle ?',
    titleRn: 'Ico wokora inyuma yo gufatwa ku nguvu',
    pointsFr: [
      'Rechercher immédiatement un lieu sûr et une personne de confiance.',
      'Consulter rapidement un centre de santé pour des soins médicaux adaptés.',
      'La victime n’est jamais responsable de la violence qu’elle a subie.',
      'Déposer plainte n’est jamais une condition obligatoire pour recevoir des soins.',
    ],
    pointsRn: [
      'Ja vuba ahantu h’umutekano kandi uhamagare umuntu wizeye.',
      'Ja kwa muganga vuba kugira uvurwe neza.',
      'Uwuhohotewe ntiyigera aba ari we afise ikosa.',
      'Gutanga ikirego si itegeko kugira uvurwe kwa muganga.',
    ],
  ),
  IjamboRyanjeTopic(
    id: 'family',
    icon: '🤝',
    titleFr: 'Ma voix compte dans ma famille',
    titleRn: 'Ijambo ryanje rirumvikana mu muryango',
    pointsFr: [
      'Les décisions importantes (budget, biens, scolarité) se discutent ensemble.',
      'Partager équitablement les tâches ménagères renforce le respect mutuel.',
      'Le dialogue familial n’est proposé que dans les situations sûres, sans violence.',
    ],
    pointsRn: [
      'Ingingo zikomeye (amafaranga, amashure y’abana, amatungo) zifatwa hamwe.',
      'Gufashanya imirimo yo mu nzu bizana icubahiro n’amahoro.',
      'Ikiyago mu muryango kiba gusa iyo ata buhohoteri burimwo.',
    ],
  ),
  IjamboRyanjeTopic(
    id: 'econ',
    icon: '💼',
    titleFr: 'Autonomisation économique',
    titleRn: 'Kwikukira mu butunzi',
    pointsFr: [
      'Tenir un petit cahier séparant les recettes et les dépenses de son activité.',
      'Rejoindre un groupe d’épargne ou une coopérative locale vérifiée.',
      'Ne jamais payer pour obtenir un emploi ou une subvention annoncée.',
    ],
    pointsRn: [
      'Bika agatabo k’ivyinjiye n’ivyasohotse mu rudandaza rwawe.',
      'Ja mu murwi wo kuziganya canke ishirahamwe ryizewe.',
      'Ntiwigere uriha amafaranga kugira uronke akazi canke imfashanyo.',
    ],
  ),
];

const List<IjamboRyanjeService> ijamboRyanjeServices = [
  IjamboRyanjeService(
    name: 'Centre d’écoute & Santé (Démo)',
    typeFr: 'Soins médicaux & soutien psychosocial',
    typeRn: 'Ubuvuzi n’ubujanama',
    location: 'Bujumbura',
    hours: '24h/24 (Démo)',
  ),
  IjamboRyanjeService(
    name: 'Clinique Juridique Femmes (Démo)',
    typeFr: 'Information & orientation juridique',
    typeRn: 'Impanuro z’amategeko',
    location: 'Gitega',
    hours: 'Lun - Ven · 08h00 - 16h30',
  ),
  IjamboRyanjeService(
    name: 'Maison de Protection Locale (Démo)',
    typeFr: 'Accompagnement social & orientation',
    typeRn: 'Gufasha mu kibano n’ubuhungiro',
    location: 'Ngozi',
    hours: 'Lun - Sam · 08h00 - 17h00',
  ),
];

const List<IjamboRyanjeQuizItem> ijamboRyanjeQuiz = [
  IjamboRyanjeQuizItem(
    questionFr: 'Le contrôle abusif de l’argent est-il une violence économique ?',
    questionRn: 'Gucungera nabi amafaranga ni igihohoteri mu butunzi?',
    answerFr: 'Oui. Priver injustement une personne d’accès aux ressources ou l’empêcher de travailler est une violence économique.',
    answerRn: 'Ego. Kubuza umuntu gukora canke gukoresha amafaranga y’urugo ni igihohoteri mu butunzi.',
  ),
  IjamboRyanjeQuizItem(
    questionFr: 'Une victime de violence sexuelle est-elle responsable de ce qui lui est arrivé ?',
    questionRn: 'Uwufashwe ku nguvu yoba ari we afise ikosa?',
    answerFr: 'Non, jamais. Seul l’auteur de la violence est responsable de son acte.',
    answerRn: 'Oya, ntiyigera. Uwakora iryo kosa ni we wenyene abazwa.',
  ),
  IjamboRyanjeQuizItem(
    questionFr: 'Une femme a-t-elle le droit de participer aux décisions familiales ?',
    questionRn: 'Umugore arafise uburenganzira bwo kugira ijambo mu ngingo z’urugo?',
    answerFr: 'Oui. Les décisions concernant les enfants, le budget et les biens familiaux doivent être partagées dans le respect.',
    answerRn: 'Ego. Ingingo zerekeye abana, amafaranga n’amatungo zifatwa hamwe mu cubahiro.',
  ),
];
