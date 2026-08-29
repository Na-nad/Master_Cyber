**Courses 1 : The hill /03-Operational-cybersecuirty-advanced : incident responses/01-Phishing/1.phishing_analysis**

**Rapport d’analyse – Email 1**

L’analyse des headers montre que l’email a été envoyé le Mon, 20 Mar 2023 08:57:04 -0700. L’expéditeur affiché est [service@paypal.be](mailto:service@paypal.be), avec la même adresse utilisée pour les communications associées à l’email. Aucun champ Reply-To spécifique n’a été identifié, ce qui signifie qu’une réponse serait envoyée à cette adresse.

L’objet du message mentionne un reçu pour un paiement Spotify, ce qui suggère une tentative d’usurpation de la marque PayPal afin d’inciter le destinataire à vérifier une transaction supposée.

L’analyse des headers permet également d’identifier l’adresse IP d’origine 66[.]211[.]170[.]87. Un domaine associé au contenu du message est paypalobjects[.]com, qui peut apparaître suspect dans le contexte de cet email.

Aucune URL raccourcie n’a été identifiée lors de l’analyse.

Au vu de ces éléments, cet email peut être considéré comme un email de phishing, utilisant l’usurpation de la marque PayPal afin d’inciter la victime à interagir avec le contenu du message.

**Rapport d’analyse – Email 2**

L’analyse des headers montre que l’email a été envoyé le Mon, 12 Dec 2022 09:56:36 +0100. L’expéditeur affiché est noreply, avec l’adresse email [stainless@midnightmagicevents.com](mailto:stainless@midnightmagicevents.com). Le champ Reply-To indique la même adresse, ce qui signifie que toute réponse serait envoyée à cette adresse.

Le sujet du message est “Trust Wallet”, ce qui suggère une tentative d’usurpation de la marque Trust Wallet afin de tromper le destinataire.

L’analyse des headers permet également d’identifier l’adresse IP d’origine 172[.]81[.]119[.]154. Le domaine associé à l’expéditeur est midnightmagicevents[.]com, qui apparaît comme suspect dans le contexte de cet email.

Aucune URL raccourcie n’a été identifiée lors de l’analyse.

Au vu de ces éléments, cet email peut être considéré comme un email de phishing, utilisant l’usurpation d’identité d’une marque afin d’inciter la victime à interagir avec le message.

**Rapport d’analyse – Email 3**

L’analyse des headers montre que l’email a été reçu le Sun, 26 Mar 2023 10:31:57 +0000. L’expéditeur affiché est Tinder, avec l’adresse email [gq@80-78-255-128.cloudvps.regruhosting.ru](mailto:gq@80-78-255-128.cloudvps.regruhosting.ru).

L’objet du message est “It's a Match!”, ce qui suggère une tentative d’usurpation de la marque Tinder afin d’attirer l’attention du destinataire.

L’analyse des headers permet également d’identifier l’adresse IP d’origine 80[.]78[.]255[.]128. Le domaine associé à l’expéditeur est 80-78-255-128.cloudvps.regruhosting[.]ru, qui apparaît comme suspect puisqu’il ne correspond pas au domaine officiel de Tinder.

De plus, les résultats d’authentification indiquent spf=none, dkim=none et dmarc=none, ce qui signifie que l’email ne dispose pas des mécanismes d’authentification habituellement utilisés par les services légitimes.

Aucune URL raccourcie n’a été identifiée lors de l’analyse.

Au vu de ces éléments, cet email peut être considéré comme un email de phishing, utilisant l’usurpation de la marque Tinder afin d’inciter la victime à interagir avec le message.

**Rapport d’analyse – Email 4**

L’analyse des headers montre que l’email a été envoyé le Fri, 3 Mar 2023 03:44:03 -0800 (PST). L’expéditeur affiché est Dr. Dan Miller, avec l’adresse email [babakingsouthmichael@gmail.com](mailto:babakingsouthmichael@gmail.com), tandis que le champ Reply-To indique [imorourafiatou0@gmail.com](mailto:imorourafiatou0@gmail.com).

L’objet du message est “RELIEF / COMPENSATION FUND OF $1,500,000.00 USD”, ce qui correspond à une technique classique utilisée dans les campagnes de fraude pour attirer l’attention du destinataire avec une promesse d’argent.

L’analyse des headers permet également d’identifier l’adresse IP 209[.]85[.]220[.]41, associée au serveur mail-sor-f41.google.com, indiquant que l’email a été envoyé via l’infrastructure Gmail.

Le message utilise des adresses Gmail génériques et présente une incohérence entre l’adresse From et Reply-To, ce qui constitue un indicateur fréquent dans les emails frauduleux.

Aucune URL raccourcie n’a été identifiée lors de l’analyse.

Au vu de ces éléments, cet email peut être considéré comme un email de phishing, utilisant une fausse promesse de compensation financière afin d’inciter la victime à répondre au message.

**Rapport d’analyse – Email 5**

****L’analyse des headers montre que l’email a été envoyé le Sat, 27 Aug 2022 09:42:09 +0000. L’expéditeur affiché est Ariana, avec l’adresse email [newsmail@app9l.serenitepure.fr](mailto:newsmail@app9l.serenitepure.fr), tandis que le champ Reply-To indique [news@aichakandisha.com](mailto:news@aichakandisha.com).

L’objet du message est “Het begint weer warm te worden”, ce qui correspond à un message promotionnel. Le contenu de l’email contient un lien vers le domaine secure-netcloud.com, qui apparaît comme suspect dans ce contexte.

L’analyse des headers permet également d’identifier l’adresse IP d’origine 51[.]83[.]34[.]109. Le domaine associé à l’expéditeur est app9l.serenitepure[.]fr, qui ne correspond pas clairement au service présenté dans le message.

Aucune URL raccourcie n’a été identifiée lors de l’analyse.

Au vu de ces éléments, cet email peut être considéré comme un email de phishing ou de spam, utilisant un message promotionnel afin d’inciter le destinataire à cliquer sur un lien externe.
