# Protocols and servers

## Goals  

1. HTTP/HTTPS
    - Configure a virtual host
    - Deploy a one pager 
2. SSH 
    - Configure key-based authentication
3. SMB
    - Provide network shares to specific clients
4. TELENET
    - Install and configuration
5. FTP
    - Install and configuration


## HTTP, FTP, SMTP, POP3, IMAP, SMB.
Protocols Covered

This lab will give you hands-on experience with the following protocols:
HTTP, HTTPS, SSH, SMB, Telnet, FTP, SMTP, POP3, IMAP.

## Exercises

For this exercises, you will need two virtual machines:

Ubuntu VM – will act as the “target” machine for services (HTTP, FTP, Telnet, SMB, etc.)

Kali VM – will act as the “attacker/client” machine to connect to the Ubuntu VM and test the services

Note: Make sure both VMs are on the same virtual network (Host-only or Bridged) so they can communicate.

## Questions

1. On your kali machine, install ``ngnix`` to have an http server on port 8080. Replace the default page of ngnix by an html page displaying a hello world.
    > No answer required

1. What other well-known service could be used instead of nginx? 
    > Your answer :


1. On your Ubuntu machine, create a temporary http server with python, on port ``5000``. Then on your kali machine, open a browser and go to the address ``your ubuntu ip : the port:``.

1. Let's imagine that a hacker owns the domain name ``g00gle.com``, which tool would allow him to obtain an ssl certificate (https) very easily?
    > Your answer :

1. On a linux machine, what tool could you use to have a self-signed SSL certificate on your local machine (localhost) ? 
    > Your answer : 

1. On your Ubuntu machine, install the ftp service and connect from your kali machine.
    > No answer required

1. What is the default port for ftp? 
    > Your answer :

1. Is the ftp protocol secured?
    > Your answer :

1. On your Ubuntu machine, install the telnet service and connect from your kali machine.
    > No answer required

1. What is the default port for telnet? 
    > Your answer :

1. Is the telnet protocol secured?
    > Your anbswer :
    
1. Create a share file with samba between your Kali machine and your Ubuntu machine.
    > No answer required







