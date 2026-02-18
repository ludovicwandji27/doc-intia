Instructions de déploiement et test
==============================================================

1- Déploiement de l'app sur votre serveur  
	- Téléchargez l'archive "intia-php-sources-lwandji.zip"  
	- Allez dans le répertoire racine de votre serveur (www pour wamp, htdocs pour XAMPP), déposez l'archive "intia-php-sources-lwandji.zip"  
	- Extrayez l'archive directement (clic droit : extraire ici).  
	- Vous aurez dans le répertoire racine de votre serveur un nouveau dossier "intia-lwandji", qui sera le dossier de l'application sur votre serveur

2- Création et initialisation de la base de données  
	- Créez une base de données nommé "intia_lwandji"  
	- Ouvrez le fichier db-install.sql à la racine du repository et copiez tout son contenu, sélectionnez la bd créée, en suite allez dans l'éditeur de SQL et coller le SQL copié et exécutez-le.

3- Vérification des configurations  
	- A partir du dossier de l'application sur votre serveur, ouvrez le sous-dossier "settings", puis le fichier "main.json" et vérifiez les paramètres d'accès à votre serveur de base de données, si les paramètres de votre serveur sont différents de ceux configurés, modifiez ce fichier JSON avec valeurs exactes et enregistrez le.
	
4- Exécution de l'application :  
	- Pour exécuter l'application, dans votre navigateur web, tapez http://localhost/intia-lwandji/  
	- Connectez-vous et testez toutes les fonctionnalités  
	- Les comptes utilisateurs de tests sont :  
	  - (login : superadmin  ;  pass : 12345678)  
	  - (login : usertest  ;  pass : 11111111)  
	  - (login : usertoto  ;  pass : 00000000)
