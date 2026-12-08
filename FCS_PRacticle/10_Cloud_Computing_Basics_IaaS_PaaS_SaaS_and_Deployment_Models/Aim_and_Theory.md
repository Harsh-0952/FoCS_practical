# 10 Cloud Computing Basics IaaS PaaS SaaS and Deployment Models

Experiment 10:
Title of experiment: Cloud Computing Basics: Service Models (IaaS, PaaS, SaaS) and 
Deployment Models
1. Aim of the Experiment
To understand the basic concepts of cloud computing, including the cloud service models (IaaS, PaaS and 
SaaS) and the deployment models, through hands-on activities.
2. Objectives
• To define cloud computing and list its essential characteristics.
• To differentiate IaaS, PaaS and SaaS and identify the responsibilities of the customer and the  
provider in each.
• To study public, private, hybrid and community deployment models.
• To use a SaaS application, publish a web page using a PaaS-type service and view an IaaS  
resource.
3. Hardware and Software Requirements
Requirement Details
Hardware Computer with internet connection
Software Web browser, Git, terminal
Accounts Google account (SaaS), GitHub account (PaaS-type 
hosting), Google Cloud / AWS free tier (IaaS)
4. Theory
According to the NIST definition (SP 800-145), cloud computing is a model for enabling convenient,  
on-demand network access to a shared pool of configurable computing resources (networks, servers,  
storage,  applications  and  services)  that  can  be  rapidly  provisioned  and  released  with  minimal 
management effort.
Essential characteristics
On-demand self-service • broad network access • resource pooling • rapid elasticity • measured service  
(pay per use).
Figure 10.1: Users access cloud services (SaaS, PaaS, IaaS) from any device through the internet
Service models
• Infrastructure as a Service (IaaS)  — the provider supplies virtual machines, storage and  
networks; the customer installs and manages the operating system, runtime and applications.  
Examples: Amazon EC2, Google Compute Engine, Azure Virtual Machines.
• Platform as a Service (PaaS)  — the provider supplies the operating system, runtime and  
middleware; the customer only deploys the application and its data. Examples: Google App  
Engine, Heroku, AWS Elastic Beanstalk, GitHub Pages (static hosting).
• Software as a Service (SaaS)  — a complete application is delivered through a browser and  
managed entirely by the provider. Examples: Gmail, Google Docs, Microsoft 365, Zoom.
Figure 10.2: Division of responsibility in on-premises, IaaS, PaaS and SaaS
Deployment models
Figure 10.3: Public, private, hybrid and community cloud
Feature IaaS PaaS SaaS
Target user System administrators Developers End users
Customer controls OS, runtime, apps, data Apps and data Only settings / own data
Flexibility Highest Medium Lowest
Effort of management Highest Medium Lowest
Example Compute Engine, EC2 App Engine, Heroku Gmail, Google Docs
5. Procedure (hands-on activities)
Activity 1: SaaS — using Google Docs and Google Drive
1. Sign in at drive.google.com with a Google account.
2. Click New → Google Docs, type a few lines and rename the file “SaaS_Demo”.
3. Share  the  document  with  a  classmate  with  “Editor”  permission  and  observe  real-time  
collaboration.
4. Observation: nothing was installed on the computer, the software was updated automatically and 
the document is available from any device — the provider managed everything.
Activity 2: PaaS-type service — publishing a web page
Figure 10.4: A web page pushed to GitHub is published on the platform and answers with HTTP 200 (illustrative session)
The developer only supplied the application (index.html). The platform provided the server, operating  
system, web server software and network — the characteristic of PaaS-type hosting.
Activity 3: IaaS — viewing a virtual machine resource
Figure 10.5: A running virtual machine listed with gcloud — the customer manages the VM, the provider manages the  
hardware (illustrative session)
For IaaS the customer is given a virtual machine with CPU, memory and disk and must install and  
maintain the operating system and software. Experiment 11 creates and uses such a machine.
6. Observations
• Google Docs (SaaS) required no installation and supported live sharing.
• The web page was served by the platform without the developer configuring any server (PaaS-
type).
• The virtual machine (IaaS) was visible as a rented resource with an internal and external IP address 
and a status.
• The responsibility of the customer decreases from IaaS to PaaS to SaaS.
7. Result
The concepts of cloud computing, the three service models and the four deployment models were studied 
and demonstrated through hands-on activities.
8. Conclusion
Cloud computing delivers computing resources as a service. The choice of IaaS, PaaS or SaaS depends  
on how much control the user needs and how much management effort the user wants to avoid.
9. Precautions
• Do not enter card or personal details on unknown websites while creating cloud accounts.
• Delete or stop cloud resources after the practical to avoid billing.
• Do not store confidential data in public repositories or public cloud folders.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
Page not found (404) after publishing The file must be named index.html and the publishing 
may take a few minutes.
Billing account required Use the free tier / educational credits and verify the 
account.
Cannot share document Check the sharing permission (Viewer / Editor) of the 
Google document.
