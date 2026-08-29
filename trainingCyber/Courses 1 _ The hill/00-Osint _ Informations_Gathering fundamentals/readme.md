# Passive information gathering

* Type : Drill + Challenge
* Duration : One Week


![](https://media.giphy.com/media/xGdvlOVSWaDvi/giphy.gif)

## * Disclaimer

* Small reminder, all the information, advice, commands, techniques and methods explained in this course are present only in an "Educational" purpose and the use of the tool must of course be done and remain within a "legal" framework, LaPlateforme can not be considered in any case as responsible for your actions or any violation of the penal code ([articles](http://www.ejustice.just.fgov.be/mopdf/2006/09/12_2.pdf#Page6)) [Check Liability release](https://docs.google.com/document/d/1zSvQsnUtEqF2MraJwoR4Bc1DwLbeyZRUXGxViktBQns/edit?usp=sharing)

## Osint is one of the first Pentesting steps : 

* Pre-engagement : This is surely the phase that many novices will neglect/forget, wrongly, because it is during this phase that we will define the scope of the test and the methods that will be used for it.

* **Reconnaissance** : Collecting as much publically accessible information about the target as possible.

* Enumeration/Scanning : Discover the applications and services running on the systems, scan the ports (it's time for nmap).

* Exploitation : Exploit vulnerabilities discovered on a system or application either via public exploits or via exploitation of the application/system logic.

* Privilege Escalation : Once you have successfully exploited a system or application, a foothold in the jargon, you need to extend your access to the system. We talk about horizontal and vertical escalation, horizontal escalation corresponds to a transition to another user with the same permissions, vertical escalation corresponds to access to admin permissions.

* Post-exploitation : This phase is broken down into several sub-steps:

    - Full privilege collection : Additional information with a high-privileged user.

    - Pivoting : Check of other potential targets.

    - Clean-up : Erase the traces of your intrusion.

    - Reporting : Report harvesters, the flaws that have been discovered, the methods used, the paths, the tools, the commands, or any other relevant information that can be used in the last phase.

    - Remediation : Fixing and proposing solutions for all vulnerabilities that were identified during the reporting phase.

*NB : I am attaching the [OSSTMM](./assets/OSSTMM.pdf), "The Open Source Security Testing Methodology Manual" so that you can have a more detailed overview of the whole process, you can find other processes or with a slightly different breakdown but in general, don't bother with it, it will always be the same.*

## So ?

Technically, the reconnaissance phase and the enumeration phase are part of the same whole, which is called information gathering, nevertheless, we must distinguish between passive information gathering (reconnaissance) and active information gathering (enumeration).
For this chapter, we will focus on **passive information gathering**, that is, all the information that we can retrieve in a public way and that does not require any intervention on the system or on the target identified in the scope.

## Now ?
Start these steps 
* [Passif recognition](./01-Passif-recognition/)