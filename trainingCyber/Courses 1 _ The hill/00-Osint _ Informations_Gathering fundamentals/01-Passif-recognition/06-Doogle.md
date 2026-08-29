# Doogle (Discord OSINT)

## Introduction

Doogle is a specialized OSINT search engine dedicated to Discord.  
It enables investigators, analysts, and security professionals to explore publicly accessible information related to Discord servers, invitations, usernames, and indexed content.

Unlike traditional search engines, Doogle does not aim to retrieve web pages but rather metadata and references linked to Discord infrastructure. It focuses on discovering communities, mapping relationships between servers, and identifying publicly exposed content that may be relevant to an investigation.


## How it work ? 
Doogle work with message id 

To find a Discord User ID: Enable Developer Mode in Settings > Advanced, then right-click any user’s profile and select “Copy User ID”. The unique 17-18 digit number will be copied to your clipboard. This works on both mobile and desktop versions of Discord.

## Learning objectives

- Understand how the Doogle search engine works  
- Learn how to conduct OSINT investigations on Discord ecosystems  
- Identify publicly exposed Discord servers, users, and communities  
- Structure a professional investigation and report

## Operational context

Discord has become a central platform for communities related to cybersecurity, gaming, finance, activism, and sometimes malicious activities. Many servers are public or semi-public and can be indexed through open sources.

Doogle aggregates and indexes publicly accessible Discord-related data such as:

- Public invitation links  
- Server names and descriptions  
- Usernames or tags appearing in public sources  
- Archived or indexed messages  
- References to communities across the web  


## Access and usage

Doogle is typically accessible through a web interface from : https://doogle.gg/ 
The interface works similarly to a search engine. Queries can include:

- Keywords related to a topic  
- Server names  
- Usernames and message id
- Invite codes  
- Community themes  

Investigators should adopt a structured approach when performing searches. A typical workflow includes defining a target topic, identifying related communities, collecting invite links, and mapping relationships between servers and users.

Search queries should remain precise and contextual. Testing multiple variations of a keyword, language, or username often improves results. 

## Investigation methodology

A professional investigation follow a clear analytical process.

First, define the scope of the investigation. This may include a topic (cybercrime, crypto, gaming), a username, a group, or a threat category.

Second, perform exploratory searches to identify relevant servers and communities. The objective is to detect patterns such as recurring usernames, shared invite links, or thematic overlaps between servers.

Third, collect and document findings. Each result should be analyzed in context: server theme, activity level, type of users, and potential risks. Documentation must remain neutral and factual.




## Practical exercises

### Exercise 1 — Identification of a thematic community

Objective:  
Identify public Discord servers related to cybersecurity.

Instructions:  
Use Doogle and search for keywords such as:

- cybersecurity  
- osint  
- pentest  
- blue team  

Tasks:  
Identify at least three public Discord servers. For each server, document:

- Server name  
- Main topic  
- Estimated activity level  
- Type of members (students, professionals, hobbyists, etc.)  

Deliverable:  
Write a short analytical paragraph describing the ecosystem you observed and which server appears the most relevant from an investigative perspective.

---

### Exercise 2 — Username investigation

Objective:  
Investigate a potentially reused username across Discord communities.

Target usernames to investigate (choose one):

- `shadow_admin`  
- `intel_drop`  
- `zero_trace`  
- `crypticmod`  

Instructions:  
Search the username directly in Doogle.  
Try variations if needed (with or without tag numbers).

Tasks:

1. Identify where the username appears (servers, mentions, leaks, archives).
2. Determine the context of appearance (cyber, gaming, crypto, etc.).
3. Check if the same username appears across multiple communities.
4. Assess whether it is likely the same individual or different users.

Deliverable:  
Produce a short investigation note summarizing where the username appears and what conclusions can be drawn.

---

### Exercise 3 — Threat intelligence search

Objective:  
Identify Discord servers potentially linked to suspicious activity.

Search keywords (use at least three):

- stealer  
- logs  
- cracked  
- combo  
- malware  
- builder  

Instructions:  
Run searches in Doogle using the keywords above.

Tasks:

1. Identify at least two Discord servers or invite references.
2. Note the server names and themes.
3. Observe the type of discussions referenced (tools, leaks, trading, etc.).
4. Evaluate the potential risk level (low / medium / high).

Deliverable:  
Write a short threat-oriented summary describing what type of ecosystem these servers belong to and why they may be monitored in a security context.

---

### Exercise 4 — Community mapping

Objective: Map connections between Discord communities in a specific niche.

Choose one theme:

- Cryptocurrency trading  
- Gaming cheats  
- OSINT communities  
- NFT/airdrops  


Tasks:

1. Identify five Discord servers related to the chosen theme.
2. Note invite links or server names.
3. Look for overlaps (same invite reused, same usernames, same branding).
4. Identify central communities acting as hubs.

Deliverable:  
Create a simple relationship map (even textual) and write a short analysis explaining how these communities connect to each other.




## Additional resources

Students are encouraged to complement this course with broader OSINT methodologies and Discord investigation frameworks.  
Other tools such as Maltego, Spiderfoot, or general OSINT frameworks may be used to enrich analysis and correlation work.



