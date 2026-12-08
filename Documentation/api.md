Continuer semblable, quelques diagramme de flux, s'inspirer de old docs




###### **Users – Post a user**

*Consommateur* = Un utilisateur, aucun droit nécessaire.
*Capacité métier* = crée un nouvelle utilisateur sur MJ.
*Ressource* = users
*Information minimale* = Un body JSON (voir requete)
*risque principal* = Spam de création d'user, détection de email et mdp déja utiliser.

*Create a user based on a given body.*

Method: POST
Endpoint: /api/users
Body JSON format required:
NO JWT required.

```json
{
"User_FirstName": "Thibaut",
"User_LastName": "Figueira",
"User_Email": "thibaut.ynov@hotmail.com",
"User_Password": "azerty",
"User_Phone": "0679034009"
}
```


Example: https://{{myURL}}/api/users
Response:
- 200 – It works! Post effectué!
- 400 – Error during post: {error}.
- 400 – Invalid JSON format.
- 503 – Error, could not send a request (the API is offline).



![[Pasted image 20261207114234.png]]
*Flux de données*



###### Maps - GET a map by id

*Consommateur* = Un utilisateur / admin / aucun droit nécessaire.
*Capacité métier* = récupérer une carte associer à un Id
*Ressource* = Maps
*Information minimale* = Un int
*risque principal* = Spam de requete.

*Return in a JSON a map corresponding to the passed Id.*


Method: GET
Endpoint: /api/maps/{myId}
myId int Required
NO JWT required.


Example: https://{{myURL}/api/maps/4
Response:
- 200 – A JSON of the map.
- 400 – Invalid Id, Error.
- 404 – Invalid endpoint.
- 503 – Error, could not send a request (the API is offline).

![[Pasted image 20261207115100.png]]
*Flux de données*

###### Marks - POST a mark

*Consommateur* = Un utilisateur / admin
*Capacité métier* = crée une mark sur une map associer (la map doit être ouverte)
*Ressource* = Marks
*Information minimale* = Un body JSON (voir requete), un jwt.
*risque principal* = Spam de requete, surcharge de la bdd.

*Create a mark based on a given body.*

Method: POST
Endpoint: /api/marks
Body JSON format required
JWT required.

```json
{
"Map_Id": 5,
"Mark_Name": "mark1",
"Mark_Description": "A sample mark"
"Mark_lat": 102.29,
"Mark_lon": 276.98,
"Mark_ele": 2097
}
```


Example: http://{{myURL}}/api/marks
Response:
- 200 – It works! Post effectué!
- 400 – Error during post: {error}.
- 400 – Invalid JSON format.
- 401 ou 403 – Not connected
- 401 ou 403 – Not valid User
- 503 – Error, could not send a request (the API is offline).

![[Pasted image 20261207120618.png]]
*Flux de données*


###### Marks - DELETE a mark

*Consommateur* = Un utilisateur / admin
*Capacité métier* = supprimer une mark de l'utilisateur actuel
*Ressource* = Marks
*Information minimale* = Un int, un jwt.
*risque principal* = ne pas supprimer les autres marks des autres utilisateurs.

*Delete a mark based on a given Id.*

Method: DELETE
Endpoint: /api/marks/{myId}
myId int Required
JWT required.

Example: http://{{myURL}}/api/marks/1
Response:
- 200 – It works! Mark supprimé!
- 400 – Invalid Id.
- 401 ou 403 – Not valid User
- 401 ou 403 – Not Connected
- 503 – Error, could not send a request (the API is offline).


###### Marks - PUT a mark

*Consommateur* = Un utilisateur / admin
*Capacité métier* = modifie ou crée une mark de l'utilisateur actuel
*Ressource* = Marks
*Information minimale* = Un int, un jwt, un json.
*risque principal* = modifier une mark



*Replace all the data of an existing mark or, if the mark
doesn’t exist, create a mark based on a
given body and Id.*


Method: Put
Endpoint: /api/marks/{myId}
myId int Required
Body JSON format required
JWT required.

```json
{
"Map_Id": 6,
"Mark_Name": "mark2",
"Mark_Description": "An updated sample mark"
"Mark_lat": 102.29,
"Mark_lon": 276.98,
"Mark_ele": 2097
}
```


Example: http://{{myURL}}/api/marks/6
Response:
- 200 – It works! Mark mis à jour!
- 200 – This Id is empty, new mark created.
- 400 – No or bad body sent: {error}.
- 401 ou 403 – Not valid User
- 401 ou 403 – Not Connected
- 503 – Error, could not send a request (the API is offline).

###### Exo 2

>Cas d'usage

**Utilisateurs non connecte** -> est autoriser a accéder aux infos du site_01, mais est règlementer par le tenant_01 et tenant_02.
**Utilisateurs** -> est autoriser a accéder aux infos du site_01, mais est règlementer par le tenant_02.
**Admin** ->  est autoriser a accéder aux infos du site_01 et site_02, aucune règlementation.


**site_01** > zone utilisateur du site
**site_02** > zone admin du site

**tenant_01** > contexte ouvert a un utilisateur non connecter
**tenant_02** > contexte ouvert a tous les utilisateurs connecters

