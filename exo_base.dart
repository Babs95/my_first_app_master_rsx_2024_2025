import 'dart:core';
void main () {
  var nomComplet = getFullName(prenom: 'Babacar', nom: "NDIAYE");
  print(nomComplet);
}

String getFullName({String? prenom, String? nom}) {
  return "$prenom ${nom != null ? nom : '' }";
}


section1() {
  print("======== Section 1: Variables et Types de données ========\n");

  print("--- Exo 1.1 ");
  num age = 25;
  String nom = "Alice";
  bool estEtudiant = true;
  double taille = 1.75;
  int? note = null;

  print("age: $age");
  print("nom: $nom");
  print("estEtudiant: $estEtudiant");
  print("taille: $taille");
  print("note: $note");


  print("\n--- Exo 1.2 ");
  var ageVar = 25;
  var nomVar = "Alice";
  var estEtudiantVar = true;
  var tailleVar = 1.75;
  var noteVar = null;

  print("ageVar: $ageVar");
  print("nomVar: $nomVar");
  print("estEtudiantVar: $estEtudiantVar");
  print("tailleVar: $tailleVar");
  print("noteVar: $noteVar");

  print("\n--- Exo 1.3 ");
  const double PI = 3.14159265359;
  const String APP_NAME = "Mon Appli£cation";
  final DATE_ACTUEL = DateTime.now();
  print("PI: $PI");
  print("APP_NAME: $APP_NAME");
  print("DATE_ACTUEL: $DATE_ACTUEL");

}

section2() {
  print("======== Section 2: Collections ========\n");

  print("--- Exo 2.1 ");
  List<String> noms = ["Abdou", "Awa", "Fatou"];
  print(noms);
  //Ajoutez un quatrième nom
  noms.add("Omar");
  print("Après ajout de Omar $noms");
  //Supprimez le deuxième nom
  noms.removeAt(1);
  print("Après suppression $noms");
  //Vérifiez si la liste contient "Alice"
  bool contientAlice = noms.contains("Alice");
  print("La liste contient Alice ?  $contientAlice");
  //Imprimez la taille de la liste
  print("Taille de la liste: ${noms.length}");
}