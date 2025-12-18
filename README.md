Présentation générale du système

Le projet consiste à développer une application décentralisée (DApp) basée sur Ethereum, utilisant un smart contract simple déployé sur une blockchain locale simulée avec Ganache.
Le rôle principal de ce smart contract est de stocker une chaîne de caractères (un nom), de l’afficher à l’utilisateur et de lui permettre de la modifier.

1. Initialisation de l’environnement

Le fonctionnement du système débute par le lancement de Ganache, qui permet de simuler un réseau Ethereum local.
Ganache fournit automatiquement des comptes de test préchargés avec de l’ether fictif, nécessaires à l’exécution et à la validation des transactions.

2. Déploiement du smart contract

Une fois la blockchain locale opérationnelle, le smart contract est compilé et déployé sur le réseau Ganache à l’aide du framework Truffle.
Après le déploiement, une adresse unique est attribuée au contrat, permettant aux applications clientes d’interagir avec celui-ci.

3. Fonctionnement du smart contract

Le smart contract inclut les éléments suivants :

une variable d’état contenant un nom initial,

une fonction de lecture accessible publiquement,

une fonction de mise à jour permettant de modifier le nom stocké.

Scénario d’utilisation

L’utilisateur consulte la valeur initiale enregistrée dans le contrat.

Il saisit un nouveau nom via l’interface.

Une transaction est envoyée à la blockchain locale.

Le contrat met à jour la valeur stockée.

Toute lecture ultérieure affiche la nouvelle valeur enregistrée.

Technologies utilisées
Côté Frontend

L’interface utilisateur est développée avec Flutter, ce qui permet de créer une application multiplateforme à partir d’un seul code source.
La gestion de l’état est assurée par Provider, facilitant la mise à jour automatique de l’interface après chaque interaction avec la blockchain.

La communication avec Ethereum est réalisée grâce à web3dart (v2.3.5), une bibliothèque Dart permettant d’appeler des fonctions de smart contracts et d’envoyer des transactions.
Les bibliothèques http et web_socket_channel sont utilisées respectivement pour les échanges RPC et la communication en temps réel via WebSocket.

Côté Blockchain

Le smart contract est écrit en Solidity (v0.8.18), le langage natif de la blockchain Ethereum.
Truffle est utilisé pour la compilation, le déploiement et les tests du contrat.
Ganache joue le rôle de blockchain locale, offrant un environnement sécurisé et contrôlé pour les phases de développement et de test.

Prérequis

Avant de lancer le projet, les outils suivants doivent être installés :

Flutter SDK (version entre 2.17.0 et 4.0.0)

Node.js (version 14 ou plus)

Truffle installé globalement via npm

Ganache (interface graphique ou ligne de commande)

Installation et lancement du projet

Le projet doit d’abord être cloné depuis le dépôt GitHub, puis les dépendances Flutter doivent être installées.

Ganache est ensuite lancé sur le port 7545, soit via son interface graphique, soit en ligne de commande.
Il est nécessaire de relever l’adresse du premier compte ainsi que sa clé privée, utilisées pour signer les transactions Ethereum.

Cette clé privée est configurée dans l’application Flutter afin d’autoriser les interactions avec la blockchain locale.

Le smart contract est alors compilé et déployé à l’aide de Truffle.
Après le déploiement, l’adresse du contrat est vérifiée pour s’assurer qu’elle correspond bien au réseau Ganache (network_id : 5777).

Enfin, l’application Flutter peut être exécutée sur la plateforme souhaitée (web, desktop ou mobile).

Utilisation de l’application

Au lancement de l’application, la valeur par défaut du nom est affichée.
L’utilisateur peut entrer un nouveau nom et valider l’action.
Cette modification déclenche une transaction Ethereum, qui est enregistrée sur la blockchain locale.

Une fois la transaction confirmée, l’interface se met automatiquement à jour pour afficher la nouvelle valeur.

Aspects techniques supplémentaires

Le smart contract repose sur une variable publique, initialisée lors du déploiement et stockée de manière immuable sur la blockchain.
Chaque modification correspond à une transaction validée par le réseau local.

La configuration réseau s’appuie sur des connexions RPC et WebSocket vers Ganache, en utilisant l’identifiant réseau par défaut.
La version de l’EVM est spécifiée afin d’assurer une compatibilité complète avec l’environnement de test.