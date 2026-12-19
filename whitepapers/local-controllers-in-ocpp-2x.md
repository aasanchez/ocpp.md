# Local Controllers in OCPP 2.x

- [Abbreviations](#abbreviations)
- [1. Introduction](#1-introduction)
- [2. Topology](#2-topology)
- [3. Local Controllers and security](#3-local-controllers-and-security)
  - [3.1. Security risks when using a Local Controller](#31-security-risks-when-using-a-local-controller)
  - [3.2. Potential security benefits when using a Local Controller](#32-potential-security-benefits-when-using-a-local-controller)
    - [Reduced Attack Surface for the Site](#reduced-attack-surface-for-the-site)
    - [Protection of less-secure charging stations](#protection-of-less-secure-charging-stations)
    - [Resilient Offline Logging and Anomaly Detection](#resilient-offline-logging-and-anomaly-detection)
  - [3.3. Security model](#33-security-model)
    - [3.3.1. Connections for profile 2 (TLS with basic authentication)](#331-connections-for-profile-2-tls-with-basic-authentication)
    - [3.3.2. Connections for profile 3 (TLS with client certificates)](#332-connections-for-profile-3-tls-with-client-certificates)
    - [3.3.3. Key management](#333-key-management)
  - [3.4. Customization to sign a Local Controller server certificate](#34-customization-to-sign-a-local-controller-server-certificate)
  - [3.5. Commissioning a Local Controller](#35-commissioning-a-local-controller)
    - [PKI under control of CSO](#pki-under-control-of-cso)
    - [3.5.1. Initial connection using TLS security (security profile 2)](#351-initial-connection-using-tls-security-security-profile-2)
  - [3.6. Upgrading to 2-way TLS security (security profile 3)](#36-upgrading-to-2-way-tls-security-security-profile-3)
  - [3.7. Bootstrapping without TLS security (security profile 1)](#37-bootstrapping-without-tls-security-security-profile-1)
  - [3.8. Commissioning of a charging station in cluster](#38-commissioning-of-a-charging-station-in-cluster)
    - [3.8.1. Commissioning via CSMS](#381-commissioning-via-csms)
    - [3.8.2. Commissioning via Local Controller](#382-commissioning-via-local-controller)
- [4. Common requirements for a Local Controller](#4-common-requirements-for-a-local-controller)
  - [4.1. Connection and Security](#41-connection-and-security)
    - [Requirements for Local Controller](#requirements-for-local-controller)
  - [4.2. Offline](#42-offline)
  - [4.3. Restoring CSMS connection](#43-restoring-csms-connection)
- [5. Local Controller Use Cases](#5-local-controller-use-cases)
  - [5.1. Use case LC01. Local load-balancing](#51-use-case-lc01-local-load-balancing)
    - [5.1.1. Local load-balancing requirements](#511-local-load-balancing-requirements)
  - [5.2. Use case LC02. Local authorization when CSMS offline](#52-use-case-lc02-local-authorization-when-csms-offline)
    - [5.2.1. Local authorization requirements](#521-local-authorization-requirements)
  - [5.3. Use case LC03. Proxy](#53-use-case-lc03-proxy)
    - [5.3.1. Proxy requirements](#531-proxy-requirements)
- [6. Other applications of Local Controllers](#6-other-applications-of-local-controllers)
  - [6.1. Bus depot preconditioning via VDV261](#61-bus-depot-preconditioning-via-vdv261)
    - [IPv6 vs. IPv4 Networking Gateway](#ipv6-vs-ipv4-networking-gateway)
    - [Local TLS Proxy Gateway <> EV](#local-tls-proxy-gateway--ev)
    - [Communication with CSMS and VDV261 Service Provider](#communication-with-csms-and-vdv261-service-provider)
    - [Charging Session Without VDV261 Backend Connection](#charging-session-without-vdv261-backend-connection)
    - [Local Controller Handling VDV261 Without CSMS Support](#local-controller-handling-vdv261-without-csms-support)
    - [Stop Charging on Critical Error](#stop-charging-on-critical-error)
  - [6.2. Low-latency data collection](#62-low-latency-data-collection)
  - [6.3. Local Secure Time Server](#63-local-secure-time-server)
  - [6.4. Internet/WAN Uplink](#64-internetwan-uplink)
  - [6.5. Demand-Response Virtual End Node](#65-demand-response-virtual-end-node)
  - [6.6. Cloud Gateway](#66-cloud-gateway)
- [7. Local Controller configuration variables](#7-local-controller-configuration-variables)
  - [LocalController.Functions](#localcontrollerfunctions)

v1.0 01-12-2026

**OCA Application Note**

Relevant for OCPP version: 2.0.1 and 2.1.

Copyright © 2026 Open Charge Alliance. All rights reserved.

This document is made available under the *Creative Commons Attribution-NoDerivatives 4.0 International Public License*
(<https://creativecommons.org/licenses/by-nd/4.0/legalcode>).

## Abbreviations

| CS | Charging Station |
| --- | --- |
| CSMS | Charging Station Management System |
| CSO | Charging Station Operator |
| DM | (OCPP) Device Model |
| LC | Local Controller |
| PKI | Public Key Infrastructure |

## 1. Introduction

This document describes the “classic” Local Controller, that replicates charging stations’ websockets towards CSMS as
defined in the OCPP specification.

> **NOTE:** A more advanced form of a Local Controller that is able to route all traffic to and from charging stations
> over a single websocket to CSMS, will also be defined by the Networking Task Group. This variant will be named:
> “routing node”.

A Local Controller (LC) is a concept from the OCPP 2.x specification that is mentioned in Part 1 (chapter 8), Part 2
(use case K14) and Part 4 (chapter 6). Between these parts, Part 4 provides the most information, but detailed
requirements are missing. This paper aims to close the gap by providing requirements for setting up connections,
behavior in offline situations and some common use cases for Local Controllers.

A Local Controller is a device that logically sits between the CSMS and one or more charging stations, creating a local
group or cluster. It is typically located close to the charging stations and may even be connected to them through a
wired connection. A Local Controller can help mitigate connectivity issues with a cloud-based CSMS by maintaining local
communication with the charging stations and supporting ongoing charging sessions during a loss of connection to the
CSMS. However, a Local Controller could also be cloud-based. Being in the cloud, this will not help to mitigate
connectivity issues, but it can be used to implement other use cases.

These aspects are practically useful for doing local smart charging including the load balancing between a group of
charging stations on the same location. The Local Controller can see all the messages, ongoing transactions, but can
also send its own messages. It can send charging profiles to the charging stations to influence the energy used by them,
thus preventing the group from using more energy than available at the location at that time.

```mermaid
flowchart LR
    CSMS[["CSMS"]]
    subgraph LG["Local group"]
        LC[["Local Controller<br>CS00"]]
        CS3[["Charging Station<br>CS03"]]
        CS2[["Charging Station<br>CS02"]]
        CS1[["Charging Station<br>CS01"]]
    end
    CSMS --- LC
    LC --- CS3
    LC --- CS2
    LC --- CS1
```

*Figure 1. Local Controller concept*

## 2. Topology

A Local Controller acts as a proxy between a charging station and a CSMS. Typical for the "classic" Local Controller is,
that it replicates every websocket connection it has to a charging station towards CSMS using the identity of the
charging station. This means that CSMS is not aware of the presence of the Local Controller in the connection with the
charging station.

The Local Controller may have its own websocket connection towards CSMS using its own identity, in which case

CSMS will know via the device model that this is a Local Controller and not a charging station. If the Local Controller
has its own websocket connection to CSMS then configuration of the Local Controller can be done by CSMS by setting
device model variables in the Local Controller and sending, for example, a charging profile to the Local Controller for
local load-balancing.

There may be situations where a Local Controller does not have its own websocket connection to CSMS, and configuration
of the Local Controller is done via a different, proprietary channel.

In all cases a Local Controller acts as a CSMS towards the charging station, and as a charging station towards CSMS.

```mermaid
flowchart RL
    subgraph LG["Local group"]
        CS3["Charging Station<br>CS03"]
        CS2["Charging Station<br>CS02"]
        CS1["Charging Station<br>CS01"]
        LC["Local Controller<br>CS00"]
    end
    CSMS["CSMS"]
    CS3 -- "WebSocket<br>ws://controller.example.local/ocpp/CS03" --> LC
    CS2 -- "WebSocket<br>ws://controller.example.local/ocpp/CS02" --> LC
    CS1 -- "WebSocket<br>ws://controller.example.local/ocpp/CS01" --> LC
    LC -- "WebSocket<br>ws://csms.example.com/ocpp/CS00" --> CSMS
    LC -- "WebSocket<br>ws://csms.example.com/ocpp/CS01" --> CSMS
    LC -- "WebSocket<br>ws://csms.example.com/ocpp/CS02" --> CSMS
    LC -- "WebSocket<br>ws://csms.example.com/ocpp/CS03" --> CSMS
```

*Figure 2. Local Controller topology*

## 3. Local Controllers and security

The Local Controller acts as a charging station to the CSMS and as a CSMS to the charging station. It can then act as a
man-in-the-middle for all communications between the CSMS and charging station. This is depicted in figure 2.

Such connections pose a challenge for security, as the OCPP security model assumes to have an end-to-end secure TLS
connection between the CSMS charging station. According to the ENCS analysis, the Local Controller topology creates
inherent risks, as it acts as a man-in-the-middle between the CSMS and the charging station. The OCPP security model is
not set up well to deal with these risks, as it cannot give different access rights to the CSMS and Local Controller.

When using a Local Controller, a security model can be used in which the Local Controller acts as a charging station to
the CSMS and as a CSMS to the charging station. The model mitigates the largest risks under the following assumptions:

- The charging stations are paired to a Local Controller with a unique address (which is part of its server
  certificate), so that the charging stations cannot pair with other Local Controllers in the network (see LC.019).
- The Local Controller is managed remotely to receive security updates and periodic changes in credentials. This
  requires that a Local Controller has a connection to a backend system (which can be the CSMS) to handle this. A
  topology where this is not the case creates a risk (see LC.017).

### 3.1. Security risks when using a Local Controller

The table below provides an overview of the risks associated with using a Local Controller and how these risks can be
mitigated. Because a Local Controller manages a cluster of charging stations, a compromised Local Controller has a
larger potential impact than a compromised individual charging station.

Attacks fall into two categories: logical attacks, where the system is compromised remotely, and physical attacks, where
an attacker gains physical access to the system in order to extract information or bypass security controls. The risks
of logical attacks are not specific to a Local Controller — they apply equally to a CSMS. However, unlike a CSMS hosted
in the cloud, a Local Controller may be deployed on-site and could therefore also be exposed to physical attacks.

The first two risks can be mitigated through the security model proposed in the next section. The last risk, however,
cannot be mitigated without major changes to the OCPP protocol. So, parties seeking to use a Local Controller should
consider if they can accept it.

| Risk | Mitigation |
| --- | --- |
| Extraction of a private key from the Local Controller: the private key that the Local Controller uses to authenticate to the charging station is extracted. This can be done through a logical or physical attack. The private key is then used to authenticate to many other charging stations that were not connected to the Local Controller. | Protect the Local Controller firmware and any stored keys using secure boot, encrypted storage and hardware-backed key storage (e.g. a TPM), making it harder to extract secrets even with physical access. Each charging station should be uniquely paired to its Local Controller, so that it does not accept connections from other local controllers. In the model proposed below this is done by having a unique address for each Local Controller that is included in the certificate. Creating a unique pairing will require additional steps when installing the charging stations. The address of the Local Controller cannot be put into the charging station during manufacturing. |
| Logical attack on the Local Controller: an attacker tries to compromise the Local Controller using, for instance, stolen credentials or a software vulnerability. If they compromise the controller, they can become man-in-the-middle between the CSMS and charging station. In this way, they can send commands to the charging stations, change their configuration, or modify transaction data to commit fraud. | The risk can be largely mitigated by actively managing the Local Controller. Security updates should be applied when vulnerabilities are found. And credentials should be periodically changed. Active management requires a backend (e.g. the CSMS) with a remote connection to the Local Controller. |
| Physical attack on Local Controller: an attacker physically breaks into the Local Controller and uses their access to become man-in-the-middle between the charging stations and CSMS. The attacker gains full access to the charging stations connected to the Local Controller and can, for instance, change their settings or perform transactions. The attacker also gains the ability to impersonate the connected charging stations to the CSMS, for instance, to send fraudulent transaction data. If TLS with basic authentication is used, the attacker would be able to intercept the charging stations passwords. Because the Local Controller only stores salted hashes of these passwords, this is limited to the passwords of charging stations that connect while the attacker is in control. | Protect the Local Controller firmware and any stored keys using secure boot, encrypted storage and hardware-backed key storage (e.g. a TPM), making it harder to extract secrets even with physical access. Once access has been gained, further risks cannot easily be mitigated in the current OCPP model. Mitigation would require giving the Local Controller different access rights than the CSMS. OCPP has no mechanisms to manage these rights, and creating such mechanisms would require major changes. The risk hence would have to be accepted if a party wanted to use a Local Controller. How large the risk is, depends on:<br>• how many charging stations are connected to each Local Controller;<br>• how exposed local controllers are to logical and physical attacks;<br>• which party is managing the Local Controller. Controllers managed by third parties create additional supply chain risks. |

### 3.2. Potential security benefits when using a Local Controller

When introducing a Local Controller (LC), it can serve as a security boundary and aggregation point. A well-designed and
actively managed Local Controller may improve the overall security posture of an EV charging network for several key
reasons, as highlighted below.

#### Reduced Attack Surface for the Site

A well-designed LC imposes a firewall between the charging station network and the untrusted site LAN or internet. It
presents a single, well secured network interface on behalf of all the charging stations at a site. The charging
stations can be isolated in a separate network segment, for instance by using physically different Ethernet ports on the
LC with strong firewalling between the internet WAN and the charging station LAN.

#### Protection of less-secure charging stations

The LC can reasonably be maintained with security updates. It is a single point for the site and will generally run a
mainstream operating system for which security vulnerabilities are discovered, and updates are available. Charging
station firmware is typically not easy to update across a site and security updates may not be available in practice
depending on the model and age of equipment. Given that the LC acts as a firewall for the charging stations it mitigates
potential security issues due to unmaintained charging station firmware. Modern charging stations should however support
efficient security updates, so that this type of protection should not be needed.

#### Resilient Offline Logging and Anomaly Detection

Because an LC sits directly in the path of all local telemetry, it can perform real-time edge analytics and anomaly
detection (e.g., detecting a station rapidly hitting local APIs or behaving erratically). Furthermore, during a WAN
outage, the LC buffers the transaction messages of the charging stations until the connection to the CSMS is restored
(see Offline). Note that the LC can see and alter these messages. LCs typically have more storage available than a
charging station and so low-level logs and data can be retained for much longer periods.

### 3.3. Security model

#### 3.3.1. Connections for profile 2 (TLS with basic authentication)

When the charging stations use profile 2 (TLS with basic authentication) for authentication, connections are set up as
follows (using the addresses from Figure 2 Local Controller topology):

- The CSMS has a server certificate linked to *csms.example.com*
- The Local Controller has a server certificate linked to *controller.example.local*
- The charging station has a unique password and is configured to connect to *controller.example.local*
- The charging station first connects to Local Controller and sends password. The Local Controller then forwards
  password to the CSMS to connect. The connection to the charging station is only allowed if the CSMS accepts the
  passwords.
- Once the connection is established, the Local Controller acts as man-in-the-middle between the CSMS and charging
  station.

In order to allow charging stations to connect to the Local Controller when the CSMS connection is offline, the Local
Controller keeps a local list of charging station credentials (the credentials cache). Credentials are stored the first
time the CSMS accepts the connection of the charging station. For the first connection, the Local Controller then needs
to be connected to the CSMS. Afterward, the Local Controller can authenticate the charging station using the credentials
cache.

The credentials cache only contains a salted hash of each password, in the same way as OCPP recommends for the CSMS
(A01.FR.08). The Local Controller does not need to persist the password itself. A charging station presents its password
every time it opens a websocket connection. The Local Controller therefore has the password in volatile memory as long
as the connection with the charging station exists, and it uses this password to open or re-open the websocket
connection to the CSMS on behalf of the charging station. When the Local Controller reboots, the connections with the
charging stations are closed, and the charging stations present their passwords again when they reconnect.

Even in volatile memory, the credentials should still be treated as sensitive: avoid unnecessary copies, clear them when
no longer needed where feasible, and protect logs/crash dumps from exposing them.

The Local Controller removes the credentials of a charging station from the credentials cache when the CSMS rejects them
(LC.094) and, optionally, when the CSMS has not accepted them for a configurable time (LC.054,
CredentialsCacheLifeTime). This limits how long the credentials of a charging station that has left the cluster, or
stolen credentials, can be used while the CSMS is offline.

> **WARNING:** The credentials cache SHALL only be filled with credentials that a charging station presented and that
> the CSMS accepted (LC.055). The CSMS should not provide any mechanism, in OCPP or otherwise, by which a Local
> Controller can retrieve the credentials of charging stations. Otherwise, an attacker could use a compromised Local
> Controller to download the passwords of all charging stations from the CSMS.

> **NOTE:** For a sequence diagram of the connection process using security profile 2, see Sequence diagram for
> authentication.

#### 3.3.2. Connections for profile 3 (TLS with client certificates)

When the charging stations use security profile 3 (TLS with client certificates) for authentication, connections are set
up as follows (using the addresses from Figure 2 Local Controller topology):

- The CSMS has a server certificate linked to *csms.example.com*
- The Local Controller has a server certificate linked to *controller.example.local* and a client certificate linked to
  CS00.
- The charging stations have client certificates linked to CS01-03 and are configured to connect to
  *controller.example.local*
- The charging stations connect to the Local Controller as CS01-03 with their certificates.
- The Local Controller connects to the CSMS as CS00 for its own connection. It connects to
  wss://csms.example.com/ocpp/C01 for charging station C01, to wss://csms.example.com/ocpp/C02 for C02, etc., to forward
  information from these charging stations **but uses its own CS00 certificate** to authenticate. The CSMS must know
  that CS01-03 connect through CS00 to accept the connection.

#### 3.3.3. Key management

- The Local Controller is delivered with the same certificates and credentials as a charging station:
  - CA certificate needed to verify the CSMS certificate.
  - Password for security profile 2 or charging station client certificate for security profile 3.
- The Local Controller can request a **server** certificate for the connections to charging stations from CSMS by
  following a process similar to the updating of charging station client certificates in use case A02, namely by sending
  a SignCertificateRequest for a new certificate type `LCCertificate`. (This requires a customization described in
  Customization to sign a Local Controller server certificate).
  - The server certificate would be signed by the CSMS CA but it must include a unique identifier of the Local
    Controller in, for instance, the DNS-ID.
  - Local controllers should not all use the same DNS name (such as “*controller.local*”) to avoid the risk that someone
    extracts a private key from one controller and uses it to connect to charging stations of other controllers.
  - Before having the server certificate signed, the CSMS checks that the CSR comes from the Local Controller for which
    the certificate is requested. This prevents a Local Controller, or a charging station, from obtaining a certificate
    for another DNS name. See Customization to sign a Local Controller server
    certificate.

- The charging stations can connect to the Local Controller once the address is configured correctly, as they can verify
  its certificate against the CSMS CA certificate installed on them.
- Key updates for the Local Controller and charging stations can happen through the normal use cases.

Because the CSMS signs the server certificate of the Local Controller and configures the address of the Local Controller
in the charging stations, TLS between the charging stations and the Local Controller can be set up without configuring
each charging station manually.

Certificate revocation is not yet addressed for Local Controllers. The CSMS can check the client certificate of the
Local Controller with online verification, like any charging station certificate (A00.FR.702), and it can refuse the
connections from the Local Controller (LC.083). The server certificate of the Local Controller, however, is validated by
the charging stations, which cannot check revocation. For the CSMS certificate, OCPP uses fast expiration instead (a
validity of less than 24 hours, A00.FR.701). The Local Controller could renew a short-lived server certificate via its
own connection to the CSMS, but this conflicts with offline operation: if the certificate expires during a long CSMS
outage, the charging stations can no longer connect to the Local Controller. Revocation may be addressed in a future
version of this paper.

### 3.4. Customization to sign a Local Controller server certificate

> **NOTE:** OCPP has a mechanism by which a charging station can create a certificate to be used as a client certificate
> in the TLS connection to CSMS, and to request this certificate to be signed by the CSMS CA. For the Local Controller
> we need a similar mechanism such that it can create a certificate to be used as a server certificate in the TLS
> connections to the charging station that connect to it.

A charging station sends the SignCertificateRequest message with a *certificateType* = `ChargingStationCertificate` to
CSMS. A Local Controller needs to use another *certificateType* to tell CSMS that this is a different signing request
that needs to be signed as a server certificate. A customization is required for a new type of certificate.

The OCPP 2.0.1 SignCertificateRequest for a charging station client certificate looks like this:

```text
"SignCertificateRequest": {
    "csr": "<...certificate signing request...>",
    "certificateType": "ChargingStationCertificate"
}
```

The signed certificate is returned in:

```text
"CertificateSignedRequest": {
    "certificateChain": <...certificate chain...>,
    "certificateType": "ChargingStationCertificate"
}
```

Since we cannot extend the *certificateType* enumeration with a new value, we need to add a CustomData extension that
provides the new certificate type, and we omit the existing *certificateType* field:

```text
"SignCertificateRequest": {
    "csr": "<...certificate signing request...>",
    "customData": {
        "vendorId": "org.openchargealliance.othercertificate",
        "otherCertificateType": "LCCertificate"
    },
}
```

The signed certificate is returned in:

```text
"CertificateSignedRequest": {
    "certificateChain": "<...certificate chain...>",
    "customData": {
        "vendorId": "org.openchargealliance.othercertificate",
        "otherCertificateType": "LCCertificate"
    },
}
```

A charging station could abuse this customization to request a server certificate and then pretend to be a Local
Controller. Therefore, the CSMS SHOULD only have a CSR for an `LCCertificate` signed when:

- the SignCertificateRequest was received on the Local Controller’s own connection, i.e. the connection on which the
  LocalController component was reported (LC.011, LC.012), and
- the DNS name in the CSR is the unique address that is assigned to this Local Controller (LC.019).

A Local Controller that supports this customization reports this in the device model as follows:

```text
CustomizationCtrlr.CustomImplementationEnabled[
"org.openchargealliance.othercertificate" ] = true
```

The above is a shorthand notation for: the value of the variable CustomImplementationEnabled with instance
"org.openchargealliance.othercertificate" of component CustomizationCtrlr is true

### 3.5. Commissioning a Local Controller

This section discusses the commissioning of a new Local Controller. The commissioning of a new charging station in a
Local Controller cluster is discussed in the next section.

The first-time connection of a new Local Controller to a CSMS is similar to the first-time connection of a charging
station. If the Local Controller is already equipped with the CSMS root CA certificate, it can connect directly using
TLS. This is the safest option.

If, however, there are no pre-installed manufacturer-managed certificates on the Local Controller and the CSMS root CA
certificate cannot be installed via an interface other than OCPP, then there is no other option, but to first connect
using only basic authentication, after which CSMS will immediately upgrade to a TLS connection. This is described below
as the less secure alternative Bootstrapping without TLS security (security profile 1).

#### PKI under control of CSO

By using a PKI for the certificates that is under control of the CSO, it is possible to use the CSMS Root certificate
also for the LC. In that situation the LC can request CSMS to sign its TLS server certificate. A CS in possession of the
CSMS Root certificate can then connect to the LC with security profile 2, because it can validate the LC TLS server
certificate.

This method will not work when using a PKI from an external certificate authority, because they will not sign a server
certificate in a subdomain of CSMS.

#### 3.5.1. Initial connection using TLS security (security profile 2)

1. LC has a CSMS root certificate, or optionally a manufacturer-managed certificate, to establish an initial TLS
   connection and the basic authentication password that is used for commissioning.

   a. Upon connecting LC sends a BootNotificationRequest.

   b. CSMS responds with BootNotificationResponse with status `Accepted`.<sup>*</sup>

2. If LC is new to CSMS, CSMS requests a device model report.

   a. LC provides the device model report with component LocalController and without any EVSEs.

   b. CSMS now knows the client is a Local Controller, rather than a charging station.

3. CSMS completes all relevant configuration settings and changes the basic authentication password.

   a. Optionally, if a manufacturer-managed certificate was used for the initial connection, then CSMS installs a new
      CSMS root certificate from the operator. (This will only work for a different connection URL).

4. CSMS requests Local Controller to perform a reset.

   a. Local Controller resets and connects using the new credentials.

   b. CSMS responds to the BootNotification with a status `Accepted`.

\*) CSMS may also respond with a status `Pending` in the BootNotificationResponse during commissioning.

##### Signing the LC server certificate

If the Local Controller supports charging stations that connect using security profile 2, then it will send a
certificate signing request (CSR) to CSMS to have its TLS server certificate signed. This requires a customization on LC
and CSMS to support the `LCCertificate`, as described in Customization to sign a Local Controller server certificate.

This signing process consists of the following steps:

1. Local Controller sends a SignCertificateRequest(`LCCertificate`).
2. CSMS checks the CSR as described in Customization to sign a Local Controller server certificate and sends it to CA to
   sign `LCCertificate` as a server certificate for this specific connection, e.g. "*controller.example.local*". (This
   is only possible if the CSO manages the PKI, because an external CA will not sign a server certificate for an
   internal network.)
3. CSMS sends a CertificateSignedRequest(`LCCertificate`).

The Local Controller is now operational and connected using security profile 2.

self CSMS

```mermaid
sequenceDiagram
    participant LC as LC (self)
    participant CSMS
    Note over LC: LC already has<br>CSMS Root CA certificate
    LC-->>CSMS: connect with TLS
    LC->>CSMS: BootNotificationRequest( ... )
    alt
        CSMS-->>LC: BootNotificationResponse( Accepted )
    else
        CSMS-->>LC: BootNotificationResponse( Pending )
    end
    opt If LC is new to CSMS
        Note over CSMS: Get device model report
        CSMS->>LC: GetBaseReportRequest( FullInventory )
        LC-->>CSMS: GetBaseReportResponse( Accepted )
        loop until end of report
            LC->>CSMS: NotifyReportRequest( ... )
            CSMS-->>LC: NotifyReportResponse()
        end
    end
    Note over CSMS: Configure LC
    CSMS->>LC: SetVariablesRequest( config settings, ... )
    LC-->>CSMS: SetVariablesResponse()
    opt Change URL to production URL
        CSMS->>LC: SetVariablesRequest( OcppUrl, ... )
        LC-->>CSMS: SetVariablesResponse()
    end
    CSMS->>LC: SetVariablesRequest( BasicAuthPassword, ... )
    LC-->>CSMS: SetVariablesResponse()
    CSMS->>LC: ResetRequest(Immediate)
    LC-->>CSMS: ResetResponse(Accepted)
    Note over CSMS: Reconnect
    LC-->>CSMS: connect with TLS
    LC->>CSMS: BootNotificationRequest( ... )
    CSMS-->>LC: BootNotificationResponse( Accepted )
```

*Figure 3. Commissioning a Local Controller*

### 3.6. Upgrading to 2-way TLS security (security profile 3)

When security profile 3 is used, the Local Controller needs client certificates. This is exactly the same process as
described in OCPP 2.1 use case "A03 - Update Charging Station Certificate initiated by Charging Station":

1. LC generates a new public / private key pair.
2. LC sends a SignCertificateRequest to the CSMS for certificate `ChargingStationCertificate`.
3. CSMS responds with a SignCertificateResponse, with status Accepted.
4. CSMS checks that the identity in the CSR is that of the Local Controller that sent it.
5. CSMS forwards the CSR to the Certificate Authority Server.
6. The Certificate Authority Server returns the signed certificate to the CSMS.
7. CSMS sends a CertificateSignedRequest with signed certificate to LC.

### 3.7. Bootstrapping without TLS security (security profile 1)

If there are no manufacturer-managed certificates on the Local Controller and the CSMS TLS certificate cannot be
installed via an interface other than OCPP, then the initial connection must be made without TLS.

1. LC connects using the basic authentication password that is used for commissioning

   a. CSMS responds with status `Pending` to a BootNotification

2. CSMS installs the operator’s CSMS root certificate in LC

   a. CSMS changes network profile to security profile 2

3. CSMS requests Local Controller to perform a reset

The Local Controller is now connected using security profile 2 and continues with the steps described above in Initial
connection using TLS security (security profile 2).

> **WARNING:** Bootstrapping without TLS security is not recommended. If no TLS is used, attackers can perform a
> man-in-the-middle attack on the connection between CSMS and Local Controller. In that case, they can install their own
> CSMS root certificate on the Local Controller and take complete control over it.

### 3.8. Commissioning of a charging station in cluster

Two approaches are possible when commissioning a charging station to be used in a cluster controlled by a Local
Controller. The first option that is described, is the situation where a charging station first connects to CSMS which
will then reconfigure it to connect to the Local Controller. This can be a convention option because some charging
stations already come equipped with manufacturer-managed certificates to connect to a number of CSMSs.

The second option describes the commissioning process when the charging station is directly connected to the Local
Controller.

#### 3.8.1. Commissioning via CSMS

When adding a new charging station to a Local Controller cluster, the charging station first connects to CSMS for
commissioning. It is also the most practical way to add a new charging station, because in many cases a charging station
is already preconfigured to be able to connect to a number of CSMSs.

Once connected to the CSMS, the operator can reconfigure the charging station with the connection URL of the Local
Controller and required credentials, such as password and certificate, after which the charging station will connect to
the Local Controller. This method keeps the configuration effort for the technician installing the charging station to a
minimum.

The initial connection to a CSMS is the same as for any charging station that is added to the operator’s network. This
follows the same steps as described above for a Local Controller to CSMS connection. Once the charging station is fully
connected to CSMS with TLS, the operator will reconfigure the charging station to reconnect to the Local Controller, as
follows:

1. CS has a CSMS root certificate, or optionally a manufacturer-managed certificate, to establish an initial TLS
   connection with CSMS (e.g. *csms.example.com*) with a default password used for commissioning.
2. If CS connected to CSMS with a manufacturer-managed certificate, then CSMS will install the CSMS root CA certificate
   in CS.
3. CSMS configures CS via a SetVariablesRequest with a new basic authentication password for this charging station.
4. CSMS reads the OCPP URL and port that LC uses via a GetVariablesRequest to LC for component LocalController and
   variables OcppLcurl, OcppLcPort and OcppLcTlsPort.
5. CSMS configures the OCPP URL in CS to point to LC (e.g. *controller.example.local*).
6. CSMS resets the CS.
7. CS will reconnect to LC using security profile 2, using the CSMS root certificate to validate the LC TLS server
   certificate (which was signed by CSMS root).
8. LC opens a websocket with identity of CS towards CSMS.
9. If CSMS accepts the websocket, then LC stores the charging station’s identity and password in a credentials cache to
   be used in case CSMS is offline.

CS-01 LC CSMS

```mermaid
sequenceDiagram
    participant CS as CS-01
    participant LC
    participant CSMS
    Note over CS: CS already has<br>CSMS Root CA certificate
    CS-->>CSMS: connect as CS-01 to csms.example.com (security profile 2)
    CS->>CSMS: BootNotificationRequest( ... )
    CSMS-->>CS: BootNotificationResponse(Pending)
    opt If CS is new to CSMS
        Note over CSMS: Get device model report
        CSMS->>CS: GetBaseReportRequest(FullInventory)
        CS-->>CSMS: GetBaseReportResponse(Accepted)
        loop until end of report
            CS->>CSMS: NotifyReportRequest( ... )
            CSMS-->>CS: NotifyReportResponse()
        end
    end
    Note over CSMS: Configure CS
    opt Install CSMS Root CA if CA bundle was used
        CSMS->>CS: InstallCertificateRequest( CSMSRootCertificate, ... )
        CS-->>CSMS: InstallCertificateResponse()
    end
    CSMS->>CS: SetVariablesRequest( config settings, ... )
    CS-->>CSMS: SetVariablesResponse()
    Note over CS,CSMS: Configure OcppCsmsUrl to LocalController.OcppLcUrl, e.g. controller.example.local
    CSMS->>CS: SetNetworkProfileRequest( OcppCsmsUrl, ... )
    CS-->>CSMS: SetNetworkProfileResponse()
    Note over LC,CSMS: Set new basic authentication password
    CSMS->>CS: SetVariablesRequest( BasicAuthPassword, ... )
    CS-->>CSMS: SetVariablesResponse()
    Note over LC,CSMS: Reset to force new connection to LC
    CSMS->>CS: ResetRequest(Immediate)
    CS-->>CSMS: ResetResponse(Accepted)
    Note over CS: Reconnect
    CS-->>LC: connect as CS-01 to controller.example.local
    LC-->>CSMS: connect as CS-01 to csms.example.com
    CS->>LC: BootNotificationRequest( ... )
    LC->>CSMS: BootNotificationRequest( ... )
    CSMS-->>LC: BootNotificationResponse( Accepted )
    LC-->>CS: BootNotificationResponse(Accepted)
```

*Figure 4. Commissioning a charging station via CSMS*

#### 3.8.2. Commissioning via Local Controller

An alternative approach is to commission the charging station connection directly on the Local Controller.

1. CS has been configured with the URL and password for LC (e.g via a proprietary vendor interface).
2. CS connects to LC.
3. LC has a CSMS root certificate, or optionally a manufacturer-managed certificate, to establish an initial TLS
   connection to CSMS and the basic authentication password that is used by CSMS for commissioning.
4. LC opens a websocket with identity of CS towards CSMS.
5. If CSMS accepts the websocket, then LC stores the charging station’s identity and password in a credentials cache to
   be used in case CSMS is offline.
6. CSMS installs the CSMS root certificate in CS
7. CSMS configures CS via a SetVariablesRequest with a new basic authentication password for this charging station
8. CSMS resets the CS.
9. CS will reconnect to LC using security profile 2, using the CSMS root certificate to validate the LC TLS server
   certificate (which was signed by CSMS root).
10. LC opens a websocket with identity of CS towards CSMS.
11. If CSMS accepts the websocket, then LC stores the charging station’s identity and password in a credentials cache to
    be used in case CSMS is offline.

CMS CS-01 LC CSMS

```mermaid
sequenceDiagram
    participant CS as CS-01
    participant LC
    participant CSMS
    participant CMS
    Note over LC: LC already has<br>CSMS Root CA certificate<br>or manufacturer certificate
    CS-->>LC: connect as CS-01 to controller.example.local<br>(security profile 1)
    LC-->>CSMS: connect as CS-01 to csms.example.com<br>(security profile 2)
    LC->>LC: store basic authentication password upon acceptance
    CS->>LC: BootNotificationRequest( ... )
    LC->>CSMS: BootNotificationRequest( ... )
    CSMS-->>LC: BootNotificationResponse( Pending )
    LC-->>CS: BootNotificationResponse(Pending)
    opt If CS is new to CSMS
        Note over CSMS: Get device model report
        CSMS->>LC: GetBaseReportRequest(FullInventory)
        LC->>CS: GetBaseReportRequest(FullInventory)
        CS-->>LC: GetBaseReportRequest(FullInventory)
        LC-->>CSMS: GetBaseReportResponse(Accepted)
        loop until end of report
            CS->>LC: NotifyReportRequest( ... )
            LC->>CSMS: NotifyReportRequest( ... )
            CSMS-->>LC: NotifyReportResponse()
            LC-->>CS: NotifyReportResponse()
        end
    end
    Note over CSMS: Install CSMS root
    opt Install CSMS Root CA if CA bundle was used
        CSMS->>LC: InstallCertificateRequest( CSMSRootCertificate, ... )
        LC->>CS: InstallCertificateRequest( CSMSRootCertificate, ... )
        CS-->>LC: InstallCertificateResponse()
        LC-->>CSMS: InstallCertificateResponse()
    end
    Note over LC,CSMS: Set new basic authentication password<br>and security profile 2
    CSMS->>LC: SetVariablesRequest( BasicAuthPassword, ... )
    LC->>CS: SetVariablesRequest( BasicAuthPassword, ... )
    CS-->>LC: SetVariablesResponse()
    LC-->>CSMS: SetVariablesResponse()
    Note over LC,CSMS: Reset to force new connection
    CSMS->>LC: ResetRequest(Immediate)
    LC->>CS: ResetRequest(Immediate)
    CS-->>LC: ResetResponse(Accepted)
    LC-->>CSMS: ResetResponse(Accepted)
    Note over CS: Reconnect with security profile 2
    CS-->>LC: connect as CS-01 to controller.example.local
    LC-->>CSMS: connect as CS-01 to csms.example.com
    LC->>LC: store basic authentication password upon acceptance
```

*Figure 5. Commissioning a charging station via a Local Controller*

> **WARNING:** Because the charging station does not have a CSMS root certificate installed at the start of this
> process, it cannot verify the identity of the Local Controller in step 2. Attackers could spoof the Local Controller
> and install their own root certificate on the charging station to gain control over it. Commissioning via the Local
> Controller should therefore only be used on trusted local networks. Where possible, the commissioning via CSMS process
> should be used.

## 4. Common requirements for a Local Controller

### 4.1. Connection and Security

The following requirements apply to all use cases.

The method of OCPP version selection during the websocket handshake is left open to allow for local controller
implementations that support protocol translation from one version to another.

The concept behind the connection process is that it is the CSMS does the authentication of a charging station — not the
Local Controller. If the CSMS is online when a charging station connects to a Local Controller, then the Local
Controller will open a websocket to CSMS on behalf of the charging station. If CSMS accepts this connection, then the
Local Controller will also accept the websocket from the charging station.

In order to speed up the process and to allow that a charging station connects to the Local Controller even when CSMS is
offline, we added to possibility to locally cache credentials for charging stations that were successfully authenticated
by CSMS. When a Local Controller authenticates a charging station using this local credentials cache, it can immediately
respond to a BootNotificationRequest from the charging station with a response status `Pending`, which keeps the
charging station connected, but does not allow it to initiate any message. (There may be cases where an operator or
implementer may want to send a different status. The configuration variable LocalBootNotificationResponse has been
defined for that purpose.)

Later, or in parallel, the Local Controller will set up a connection with CSMS and then trigger the charging station to
send a new BootNotificationRequest which will be forwarded immediately to the CSMS to get the "official" response from
CSMS for a BootNotificationRequest of this charging station.

For those situations where an operator deems it essential that a charging station can connect to a Local Controller even
when CSMS is offline and its credentials are not in the credential cache, a configuration variable
AcceptConnectionWithoutAuthentication exists. When set to true, this lets the Local Controller accept the charging
station websocket, but a BootNotificationRequest will be answered with a response status `Pending` to instruct the
charging station that it cannot send any messages until CSMS is back online.

The following diagram illustrates the connection process.

LC CSMS CS

```mermaid
sequenceDiagram
    participant CS
    participant LC
    participant CSMS
    CS->>LC: Open WebSocket + credentials
    LC->>LC: Check cached credentials
    alt Locally cached credentials for CS exist
        LC-->>CS: Accept WebSocket
        CS->>LC: BootNotificationRequest
        alt LocalBootNotificationResponse = Accepted
            LC-->>CS: BootNotificationResponse(Accepted)
        else LocalBootNotificationResponse = Pending
            LC-->>CS: BootNotificationResponse(Pending)
        else LocalBootNotificationResponse = Rejected
            LC-->>CS: BootNotificationResponse(Rejected)
        end
        Note over CS,LC: Open associated websocket to CSMS when available
        Note over LC,CSMS: ref: See diagram "When CSMS is available now or later"
    else No locally cached credentials for CS
        alt CSMS available
            Note over CS,LC: Open associated websocket to CSMS
            Note over LC,CSMS: ref: See diagram "When CSMS is available now or later"
        else CSMS unavailable
            alt AcceptConnectionWithoutAuthentication = false
                LC-->>CS: Reject / close WebSocket
            else AcceptConnectionWithoutAuthentication = true
                LC-->>CS: Accept WebSocket
                CS->>LC: BootNotificationRequest
                LC-->>CS: BootNotificationResponse(Pending)
                Note over CS,LC: Wait for CSMS to become available to open associated websocket
                Note over LC,CSMS: ref: See diagram "When CSMS is available now or later"
            end
        end
    end
```

*Figure 6. Sequence diagram for authentication*

LC CSMS CS

```mermaid
sequenceDiagram
    participant CS
    participant LC
    participant CSMS
    opt When CSMS is available now or later
        LC->>CSMS: Authenticate CS and open CSMS websocket
        CSMS-->>LC: Authentication result
        alt Authentication failed
            LC-->>CS: Reject / close WebSocket
            LC->>LC: Remove CS from credentials cache
        else Authentication OK
            opt If websocket was not already accepted by LC
                LC-->>CS: Accept WebSocket
            end
            LC->>LC: Add CS to credentials cache
            LC->>CS: TriggerMessageRequest(BootNotification)
            CS-->>LC: TriggerMessageResponse
            alt TriggerMessageResponse = Accepted
                CS->>LC: BootNotificationRequest
                LC->>CSMS: Forward BootNotificationRequest
                CSMS-->>LC: BootNotificationResponse
                LC-->>CS: Forward BootNotificationResponse
            else TriggerMessageResponse = Rejected
                Note over LC,CSMS: CS refuses because already accepted by LC.<br>Send a new BootNotification on behalf of CS
                LC->>CSMS: BootNotificationRequest(with CS info)
                CSMS-->>LC: BootNotificationResponse
                alt CSMS BootNotificationResponse = Accepted
                    Note over CS,LC: No action
                else CSMS BootNotificationResponse = Pending/Rejected
                    Note over CS,LC: CS should not have been accepted by LC -- reset it
                    LC->>LC: Remove CS from credentials cache
                    LC->>CS: ResetRequest(Immediate)
                    CS-->>LC: ResetResponse
                end
            end
        end
    end
```

*Figure 7. Reference block "When CSMS ia available now or later"*

#### Requirements for Local Controller

> **NOTE:** The table below contains requirements for a Local Controller. Some requirements are describing behavior of
> the charging station. These are not new requirements and this behavior is already described in the OCPP specification.
> There requirements are described as "CS will" instead of "CS SHALL". They are meant to describe the behavior of the
> charging station that is essential to undersand the process.

| ID | Condition | Requirement |
| --- | --- | --- |
| LC.010 | | LC IS RECOMMENDED to create a websocket connection to CSMS with its own identity that CSMS can use to configure and control the LC. |
| LC.011 | LC.010 AND When CSMS requests a device model report | LC SHALL NOT report a ChargingStation, EVSE or Connector component. (Note: this will already tell CSMS that this is not a regular CS, but a LC). |
| LC.012 | LC.011 | LC SHALL report the top tier component LocalController with at least the variable LocalController.Functions with the function(s) it supports. (See Local Controller configuration variables) |
| LC.014 | If LC does not report a value for the variable LocalController.Functions | CSMS SHOULD assume that LC is working in "Proxy" mode. (See use case LC03) |
| LC.015 | LC.010 AND If LC receives a BootNotificationResponse with status = Rejected on its own connection to CSMS | LC SHALL disconnect all websocket connections to CSMS and not open any new websockets to CSMS until a BootNotificationResponse has been received that is not Rejected. |
| LC.016 | LC.010 AND If LC receives a BootNotificationResponse with status = Pending on its own connection to CSMS | This SHALL NOT affect connections from CSs to LC or from LC to CSMS other than LC’s own connection to CSMS. |
| LC.017 | | LC SHALL be actively managed, such that security updates can be installed on LC and its credentials can be changed. (Note: management can be done via LC’s own connection to CSMS (LC.010) or via a separate channel.) |
| LC.018 | | LC IS RECOMMENDED to use secure boot and hardware-backed key storage (e.g. a TPM or secure element) to protect its private keys and other stored secrets. |
| LC.019 | When LC sends a SignCertificateRequest for an LCCertificate | The DNS name in the CSR SHALL be unique to this LC and match the address in OcppLcUrl. (See Customization to sign a Local Controller server certificate.) |
| LC.020 | When a CS connects to a LC AND LC is able to connected to CSMS | LC IS RECOMMENDED to use only the highest common OCPP version that is supported by CS, LC and CSMS in the Sec-WebSocket-Protocol field when creating the websocket connection for this CS to CSMS. |
| LC.022 | When connection between CS and LC is lost | LC SHALL close the associated websocket connection for CS to CSMS |
| LC.030 | When LC is connected to CSMS and CS | LC SHALL forward every request from CSMS to CS and vice versa, unless explicitly defined differently in another requirement |
| LC.040 | When LC is connected to CSMS and CS | LC SHALL forward every response from CSMS for a request from CS to CS, and every response from CS for a request from CSMS to CSMS. (Note: this means that a response from CS to a request from LC will not be forwarded to CSMS.) |
| Following available | requirements are for security profile 2 wh | en no cached credentials for CS exist and CSMS is |
| LC.050 | When CS connects AND CSMS is available AND LC has no cached valid credentials for CS | LC SHALL open a websocket to CSMS on behalf of CS with its (unverified) credentials |
| LC.051 | LC.050 AND CSMS does not authenticate CS | LC SHALL close the websocket from CS to LC |
| LC.052 | LC.050 AND CSMS accepts the connection | LC SHALL accept the websocket connection and store the CS credentials in a cache |
| LC.053 | When LC stores CS credentials in the credentials cache | LC SHALL store only a salted hash of the CS password in the credentials cache AND LC SHALL NOT persist the CS password itself. |
| LC.054 | CredentialsCacheLifeTime exists AND CSMS last accepted the credentials of CS more than CredentialsCacheLifeTime seconds ago | LC SHALL remove the CS credentials from the credentials cache. |
| LC.055 | | LC SHALL only add credentials to the credentials cache that a CS presented when connecting to LC and that CSMS accepted. |
| Following requirements are for security profile 2 when no cached credentials for CS exist and CSMS is not available | | |
| LC.060 | When CS connects AND CSMS is not available AND ( CS credentials are not present in credentials cache AND AcceptConnectionWithoutAuthentication = false ) | LC SHALL refuse/close the websocket from CS to LC |
| LC.061 | When CS connects AND CSMS is not available AND ( CS credentials are not present in credentials cache AND AcceptConnectionWithoutAuthentication = true ) | LC SHALL accept the websocket from CS using its (unverified) credentials. See note 1 below. |
| LC.063 | LC.061 AND When LC receives a BootNotificationRequest | LC SHALL send a BootNotificationResponse(Pending). |
| LC.064 | LC.061 AND When LC receives a message that is not BootNotificationRequest AND LC has not yet sent a BootNotificationResponse(Accepted) | LC SHALL respond with a CALLERROR "SecurityError" |
| LC.065 | When CS is connected AND If CSMS is online or becomes online later in time | LC SHALL open a websocket to CSMS on behalf of CS using its (unverified) credentials |
| LC.066 | LC.065 AND CSMS authenticated the connection | LC SHALL send a TriggerMessageRequest(BootNotification) to CS and store the CS credentials in the credentials cache |
| LC.067 | Following LC.066 | CS will respond with TriggerMessageResponse(Accepted) AND will send a BootNotificationRequest |
| LC.070 | LC.065 AND CSMS did not authenticate the connection | LC SHALL close the websocket between CS and LC |
| Following profile 3 | requirements are for security profile 2 wh | en cached credentials for CS exist or for security |
| LC.080 | When CS connects to LC with security profile 2 AND Locally cached credentials for CS are present AND CS has rebooted prior to connecting | CS will send a BootNotificationRequest. |
| LC.081 | When CS connects to LC with security profile 3 using a valid client certificate | LC SHALL accept the connection (See OCPP requirements A00.FR.4xx, in which LC has the role as a CSMS) |
| LC.082 | LC.081 | LC SHALL open a websocket to CSMS on behalf of CS using its LC client certificate |
| LC.083 | LC.082 | CSMS SHALL check that the identity for which LC opens a connection to CS, is indeed from a CS that is known to be part of the LC cluster. (Note: This is besides the standard validation of a client certificate, as in A00.FR.4xx.) |
| LC.084 | LC.081 AND CS has rebooted prior to connecting | CS will send a BootNotificationRequest. |
| LC.090 | ( LC.080 OR LC.084 ) AND LocalBootNotificationResponse = Accepted | LC SHALL respond to CS with BootNotificationResponse(Accepted) |
| LC.091 | ( LC.080 OR LC.084 ) AND LocalBootNotificationResponse = Pending | LC SHALL respond to CS with BootNotificationResponse(Pending) |
| LC.092 | ( LC.080 OR LC.084 ) AND LocalBootNotificationResponse = Rejected | LC SHALL respond to CS with BootNotificationResponse(Rejected) |
| LC.093 | If CSMS is online or becomes online later in time | LC SHALL open a websocket to CSMS on behalf of CS using the credentials that CS presented when it connected to LC |
| LC.094 | LC.093 AND CSMS rejects the connection | LC SHALL close the websocket to CS and remove CS credentials from credentials cache |
| LC.095 | LC.093 AND CSMS authenticates the connection | LC SHALL send a TriggerMessageRequest(BootNotification) to CS |
| LC.096 | LC.095 AND CS responds with TriggerMessageResponse(Accepted) | LC SHALL forward the BootNotificationRequest from CS to CSMS |
| LC.097 | LC.095 AND CS responds with TriggerMessageResponse(Rejected) | LC SHALL send a BootNotificationRequest on behalf of CS to CSMS (Note: CS cannot send new BootNotificationRequest due to F06.FR.17. LC needs to send the BootNotification with CS info (vendor/model/serial/…) from CS) |
| LC.098 | Following LC.097 AND LC receives a BootNotificationResponse(Rejected or Pending) from CSMS | LC removes CS credentials from credentials cache (Note: CSMS does not accept CS. Reset CS and make it connect without credential cache.) |
| LC.099 | LC.098 | LC sends a ResetRequest(Immediate) to CS |

Note 1: Use this option with care. This allows an unverified system to connect to the Local Controller. Even though all
messages that the system sends will be responded to by a CALLERROR "SecurityError" as long as the
BootNotificationRequest has not been `Accepted`, there is always some security risk to allow opening of a websocket by
an unverified system.

### 4.2. Offline

A charging station or a local controller considers itself to be "offline" when the websocket server it connects to
cannot be reached. A CSMS considers a charging station to be "offline" when the associated websocket client cannot be
reached. For charging stations behind a local controller, this means that when the connection between the CSMS and the
local controller is down, all of these charging stations will be considered "offline" by the CSMS — even though they
still consider themselves "online," since they remain connected to the local controller.

In practical terms, this means that a regularly monitored websocket ping/pong no longer succeeds (i.e., no pong is
received in response to a ping), or, for example, that a request is sent and no response is ever received. Ideally, the
message response timeout should be longer than the websocket ping interval, so that a broken connection is consistently
detected via a missed ping rather than via a message response timeout.

The following requirements apply when a local controller is offline.

| ID | Condition | Requirement |
| --- | --- | --- |
| The following requirement apply to the situation when connection between LC and CSMS is lost | | |
| LC.100 | LC does not support local load-balancing | LC MAY close all websocket connections to connected CSs |
| LC.110 | LC supports local load-balancing | LC SHALL keep the websocket connections to connected CSs open |
| LC.120 | LC receives a StatusNotificationRequest or NotifyEventRequest(AvailabilityState) from a CS | LC SHALL respond to CS that it has accepted this message AND LC SHALL only keep the most recent request in storage and forward it to CSMS when it is back online. |
| LC.121 | LC receives a TransactionEventRequest from a CS | LC SHALL respond to CS with an empty TransactionEventResponse AND LC SHALL store the message and forward the TransactionEventRequest to CSMS when it is back online. |
| LC.122 | LC receives a NotifyEventRequest AND eventData.variable is not "AvailabilityState" AND ( eventData.severity <= MonitoringCtrlr.OfflineQueuingSeverity or MonitoringCtrlr.OfflineQueuingSeverity does not exist ) | LC SHALL respond to CS with a NotifyEventResponse AND LC SHALL store the message and forward the NotifyEventRequest to CSMS when it is back online. Note: if OfflineQueuingSeverity does not exist, queue all NotifyEvents. |
| LC.123 | ( LC.120 OR LC.121 OR LC.122 ) AND LC receives a response from CSMS to this request | LC SHALL discard the response message. |
| LC.124 | LC receives a message from CS that it can handle locally E.g. an AuthorizeRequest when AuthorizationCache or LocalAuthorizationList are active. | LC SHALL respond to CS and process this message. |
| LC.125 | NOT ( LC.120 OR LC.121 OR LC.122 OR LC.124 ) | LC SHALL NOT respond to CS. Note: this mimics that CSMS is offline. |
| LC.130 | LC receives a response message from a CS for a request from CSMS | LC SHALL NOT store this message and not forward it to CSMS when it is back online. (Note: message will have timed out already before CSMS is back online) |
| LC.140 | When LC is running low on memory | The LC MAY drop TransactionEventRequest (eventType = Updated) messages that do not have triggerReason LimitSet, CostLimitReached, EnergyLimitReached, TimeLimitReached or SoCLimitReached in the same way as described for charging stations in E12.FR.04 and J02.FR.12. |
| LC.150 | When connection between LC and CSMS is restored after more than OCPPCommCtrlr.OfflineThreshold seconds | LC SHALL send a StatusNotificationRequest or NotifyEvent(AvailabilityState) for the current availability of the EVSEs of every CS attached to it. (Note: this is to satisfy requirement B04.FR.01. It implies that LC needs to keep track of the availability status.) |

### 4.3. Restoring CSMS connection

| ID | Condition | Requirement |
| --- | --- | --- |
| LC.200 | When connection between LC and CSMS is restored | LC SHALL send all stored and unsent CS messages to CSMS. |
| LC.220 | When sending request messages from the offline queue to CSMS AND The message being sent is a TransactionEventRequest AND The response is a CALLERROR or response message is not received within the timeout (OCPPCommCtrlr.MessageTimeout[Defa ult]) | LC SHALL retry sending the message as defined in OCPP 2.x use case E13 "Transaction-related message not accepted by CSMS". |
| LC.230 | When sending request messages from the offline queue to CSMS AND The message being sent is not a TransactionEventRequest AND A response message is not received within the timeout (OCPPCommCtrlr.MessageTimeout[Defa ult]) | LC SHALL drop this request message. Note, this is standard OCPP behavior. |

## 5. Local Controller Use Cases

### 5.1. Use case LC01. Local load-balancing

The most common use case for Local Controllers is local load-balancing of a group of charging stations. In this use case
the LC ensures that the combined load of the chargers in its cluster will never exceed a certain maximum. A Local
Controller can respond to this much faster than a CSMS in the cloud. This is especially important given a WAN failure to
prevent tripping circuit breakers or worse, blowing the fuses. This use case is described as use case LC01 in this
paper.

Although introducing a Local Controller with load balancing could be viewed as additional complexity when compared with
a cloud-based load balancing solution, load balancing will always require telemetry from local meters. While some meters
are able to connect directly to the WAN and convey their telemetry, many do not and so require some form of gateway.
Local Controllers can often provide that gateway function and simplify local configuration.

A Local Controller controls the overall charging rate of a cluster of charging stations that connect with CSMS via the
Local Controller. CSMS may set an overall limit for the cluster as a ChargingStationMaxProfile on the Local Controller.
The LC then allocates this overall limit among the charging stations in the cluster as needed. The logic for the
allocation resides in the LC. The LC may also receive grid limits from an Energy Management System, instead of from
CSMS.

Alternatively, the LC has the job to make sure that charging in the cluster does not exceed the local maximum grid
capacity. This maximum grid capacity can be a configured value in the LC, or it can be a dynamic value provided by an
energy management system or by reading a smart meter.

#### 5.1.1. Local load-balancing requirements

The following requirements apply to local load-balancing.

| ID | Condition | Requirement |
| --- | --- | --- |
| LC01.FR.010 | When LC supports local load-balancing AND LC receives a GetBaseReportRequest on its own websocket connection to CSMS | LC SHALL report SmartChargingCtrlr.Enabled as true and LocalController.Functions SHALL contain "LocalLoadBalancing". |
| LC01.FR.020 | When EMS sets a ChargingStationExternalConstraints on LC OR: When CSMS sets a ChargingStationMaxProfile on LC OR: When LC is configured with a maximum capacity | LC allocates this capacity among CSs as Tx(Default)Profiles. |
| LC01.FR.030 | When CSMS sends a SetChargingProfileRequest( Tx(Default)Profile ) on CS | LC SHALL NOT forward this SetChargingProfileRequest to CS, but instead LC SHALL ensure that the power allocation to CS adheres to the Tx(Default)Profile in this request. (Note: LC may send a ChargingStationMaxProfile to CS to achieve this, if this type is not used for other purposes.) |
| LC01.FR.040 | | LC MAY set TxDefaultProfile on CS as a safe minimum to start with. (The safe minimum can be 0 A, to ensure that no charging starts without load management, or it can be 6 A on a Mode 3 charging station to ensure that the EV starts charging at the lowest possible current until a load management profile is received.) |

### 5.2. Use case LC02. Local authorization when CSMS offline

A Local Controller in which CSMS has installed a Local Authorization List (whitelist) can take care of authorization
requests from a charging station in the cluster when CSMS is offline.

A Local Controller with an Authorization Cache can act as a central authorization cache for authorization requests of
all charging stations in the cluster. This means that if authorization for an idToken was approved for one charging
station, this idToken also becomes valid for all other charging stations connected to the Local Controller.

Some roaming protocols, like OCPI, can limit the authorization of an idToken to a set of EVSE IDs. OCPI 2.2.1 optionally
allows requesting authorization for a specific LocationReferences, which is a “location” with an optional list of
“evses”. OCPI 3.0 requires the location. OCPI does not group EVSEs as part of a charging station, but as part fo a
"location". The location can be either a charging station, or an entire charging plaza. For Local Controller cluster the
location can refer to charging station IDs or be an ID for the entire cluster, depending on how the CPO structures the
information towards OCPI. An OCPP authorization request is always in the context of a single charging station, but the
response may limit the authorization to a subset of its EVSEs.

The above means that a central authorization cache for the cluster will work, but if an authorization coming from OCPI
was limited to a subset of the charging stations in the cluster, then that limitation will be lost.

#### 5.2.1. Local authorization requirements

| ID | Condition | Requirement |
| --- | --- | --- |
| LC02.FR.010 | When LC receives a GetBaseReportRequest on its own websocket connection to CSMS AND LC supports an authorization cache | LC SHALL report AuthCacheCtrlr.Available as true |
| LC02.FR.020 | LC02.FR.010 AND LC has enabled the authorization cache | LC SHALL report AuthCacheCtrlr.Enabled as true and LocalController.Functions SHALL contain "AuthorizationCache" |
| LC02.FR.030 | When LC receives an AuthorizeRequest from CS AND LC has an Authorization Cache | LC SHALL respond with an AuthorizeResponse with idTokenInfo based on the value in Authorization Cache as described in use case C12. |
| LC02.FR.100 | When LC receives a GetBaseReportRequest on its own websocket connection to CSMS AND LC supports a local authorization list | LC SHALL report LocalAuthListCtrlr.Available as true |
| LC02.FR.110 | LC02.FR.100 AND LC has enabled the local authorization list | LC SHALL report LocalAuthListCtrlr.Enabled as true and LocalController.Functions SHALL contain "LocalAuthorizationList" |
| LC02.FR.120 | When LC receives an AuthorizeRequest from CS AND LC has a Local Authorization List | LC SHALL respond with an AuthorizeResponse with idTokenInfo based on local Authorization List as described in use cases C13, C14. |
| LC02.FR.130 | When LC receives a SendLocalListRequest from CSMS | LC SHALL update its local authorization list accordingly and respond to CSMS |

### 5.3. Use case LC03. Proxy

This use case reduces the Local Controller to a pure proxy between CSMS and charging stations. When the active function
is "Proxy", the Local Controller will pass any message to and from CSMS as-is, without inspection or alteration.

#### 5.3.1. Proxy requirements

| ID | Condition | Requirement |
| --- | --- | --- |
| LC03.FR.010 | When LocalController.Functions = "Proxy" AND LC receives a message from CSMS | LC SHALL pass this message on without any alteration to CS. |
| LC03.FR.020 | When LocalController.Functions = "Proxy" AND LC receives a message from CS | LC SHALL pass this message on without any alteration to CSMS. |
| LC03.FR.030 | | The value "Proxy" for LocalController.Functions SHALL not be used together with any other function. |

## 6. Other applications of Local Controllers

The following describes a number of practical real-life applications for which a Local Controller can be used, besides
the above-mentioned use cases for local load-balancing and authorization caching.

### 6.1. Bus depot preconditioning via VDV261

The VDV261 protocol is run as a Value-Added Service in ISO 15118. It supports the exchange of departure schedule
information and energy needs for bus and HVAC to a backend, such that it can start the preconditioning of the bus on
time. When connection to CSMS is lost, the LC can take over this activity. It can also be beneficial to have a LC to
deal with abnormal operation signals from the battery or hydrogen installation. This ensures that even when CSMS is
offline, LC can stop charging or preconditioning in case of an emergency.

#### IPv6 vs. IPv4 Networking Gateway

Communication per ISO 15118 is exclusively via IPv6. The LC could provide the IPv6 to IPv4 translation towards backend
systems.

#### Local TLS Proxy Gateway <> EV

If the electric vehicle (EV) uses an outdated or deprecated TLS version, a Local Controller should handle this by acting
as a proxy to ensure compatibility and security.

#### Communication with CSMS and VDV261 Service Provider

Connectivity with the Charging Station Management System (CSMS) and VDV261 service provider may be unstable. The Local
Controller mitigates this by acting as a retransmitter. For example, it can cache and send departure time,
preconditioning parameters, and increment the VDV261 seq counter to prevent the vehicle from detecting a lost
connection.

#### Charging Session Without VDV261 Backend Connection

If a charging session begins without a connection to the VDV261 backend, the Local Controller can use predefined
parameters or historical data.

#### Local Controller Handling VDV261 Without CSMS Support

The Local Controller can manage VDV261 communication without CSMS support by using predefined or historical parameters
or retrieving parameters (e.g., temperature or departure time) from an alternative source and forwarding them.

#### Stop Charging on Critical Error

Charging should be halted immediately in case of a critical error indication and LC can do this.

### 6.2. Low-latency data collection

A Local Controller can be used to collect meter values that are sent with short intervals from charging stations within
the cluster. The LC can then either collect this data in a log file, send it in an aggregated form to CSMS, or use the
NotifyPeriodicEventStream message to send batches of the data more efficiently to CSMS. This will greatly reduce mobile
data usage towards CSMS.

### 6.3. Local Secure Time Server

A Local Controller may serve a Network Time Secure (NTS) service to provide a secure, low-jitter time source, which is
particularly beneficial for applications such as real-time local load balancing algorithms. However, this locally
derived time is typically not traceable to an official legal time source, and therefore must not be used in
metrologically relevant contexts. As a result charging stations must be designed to clearly distinguish between these
sources and enforce source-specific constraints when persisting or transmitting time-stamped data.

### 6.4. Internet/WAN Uplink

A Local Controller is a central device within the local area network that provides the Internet/WAN uplink and DHCP,
DNS, etc. configuration for all devices (charging stations) in the LAN. In this sense the Local Controller will also
protect the charging stations from direct access through the Internet or WAN (firewalling).

- PRO: High synergy between TCP/IP networking and OCPP Local Controller features. OCPP might expose LAN configuration
  via the OCPP device model of the Local Controller and future diagnostics methods.
- CONTRA: The Local Controller will suffer from higher regulations under the EU Cyber Resilience Act (Annex I point 27
  (20, 21, 25)). In theory all Local Controller OCPP features could also be provided via a standalone device that is not
  at the same as the Internet /WAN uplink for all devices within the LAN.

### 6.5. Demand-Response Virtual End Node

For example, a Local Controller is acting as “Virtual End Node (VEN)”, receiving OpenADR Event messages for some
“OpenADR Demand/Response Programs” regarding grid-protection and local load-management at the grid connection point via
dedicated regulated networking, e.g. via an Energy Management System or directly via a Smart Meter Gateway connected to
the Intelligent Metering System in Germany. The Local Controller translates the OpenADR messages e.g. into charging
profiles for all connected charging stations and vice versa.

### 6.6. Cloud Gateway

A Cloud Gateway borrows from the Local Controller concept, but has a different intention. It is located in the cloud,
but logically sits between the network’s charging stations and the CSMS. As a gateway it passes OCPP messages between
charging stations and a CSMS, and is able to act upon these messages. Some use cases that can be implemented using a
cloud gateway are:

- Migration from one CSMS to another: The cloud gateway is connected to both the old and the new CSMS. During a
  migration charging stations connected to the cloud gateway can easily be rerouted to the new CSMS without having to
  modify their configuration.
- Protocol translation: If a network contains charging stations with different (non-compliant) dialects of OCPP, the
  cloud gateway can harmonize these into a consistent format towards CSMS.
- REC/GO audit trail: To be eligible for Renewable Energy Certificates or Guarantees of Origin, charging operators must
  demonstrate verifiable, granular accounting of energy delivered — increasingly at hourly resolution under frameworks
  such as EnergyTag and the EU revised Renewable Energy Directive. A cloud gateway is well-positioned to provide this,
  capturing and cryptographically signing meter values as they pass through, producing a tamper-evident audit trail that
  is independent of both the charger firmware and the CSMS platform. Because the GW sits on every message, it can
  provide the chain-of-custody data required for REC/GO issuance without any CSMS-native implementation.

## 7. Local Controller configuration variables

The following table list device model variables for the LocalController component.

A Local Controller reports a LocalController component instead of a ChargingStation component. This means that any
global variables, such as Temperature, that are normally associated with ChargingStation will be associated with the
LocalController component.

*Table 1. LocalController variables*

| LocalController Variables1 | Type | Req uire d | RW RO2 | Description |
| --- | --- | --- | --- | --- |
| Enabled | boolean | No | RO | True if this is a Local Controller. Not mandatory to report, because the component is already known to be active when "Functions" is reported. |
| Functions | MemberList | Yes | RW RO | CSV list of supported functions. The actual value represents the currently active function(s). The valuesList represents the supported functions. It must consist of one or more of the following:<br>LocalLoadBalancing, AuthorizationCache, LocalAuthorizationList, Proxy. (See explanation below the table). |
| LocalBootNotification Response | OptionList | No | RW RO | If this variable exists and the charging station that connects has valid credentials according to the local credential cache, then Local Controller will respond to the BootNotificationRequest as follows:<br>valuesList is: "Accepted, Pending, Rejected" "Accepted": LC will respond with BootNotificationResponse Accepted. "Pending": LC will respond with BootNotificationResponse Pending "Rejected": LC will respond with BootNotificationResponse Rejected |
| AcceptConnectionWithout Authentication | boolean | No | RW | If this variable exists and is true, then LC will accept a connection from a charging station whose credentials are not known in the credential cache and respond to a BootNotificationRequest with status Pending. The CSMS will respond to any message initiated by the charging station in this state with a CALLERROR "SecurityError" (OCPP requirement B01.FR.10). |
| CredentialsCache LifeTime | integer | No | RW | Time in seconds after which LC removes the credentials of a charging station from the credentials cache, counted from the last time that CSMS accepted these credentials (LC.054). If this variable does not exist, the credentials remain in the credentials cache until CSMS rejects them (LC.094). |
| OcppLcUrl | string | Yes | RW | URL for charging stations to connect to the LC, without the charging station identity part. (Read by CSMS when configuring a charging station to connect to LC). |
| OcppLcPort | integer | No | RW | Port number to use for a security profile #1 connection (without TLS) |
| OcppLcTlsPort | integer | No | RW | Port number to use for a security profile #2/#3 connection (TLS) |

1) Variable names are a single word even when printed over two lines
2) RO = Read-only, RW = Read/Write

> **WARNING:** A LocalBootNotificationResponse with value "Accepted" allows a charging station to connect to a local
> controller and start transactions even when CSMS is offline. This should only be used if a local authorization cache
> or local authorization list is present or when no authorization is required at all, because on offline CSMS will not
> be able to respond to an AuthorizeRequest.

### LocalController.Functions

- **LocalLoadBalancing**: LC distributes available power in cluster among charging stations. See Use case LC01. Local
  load-balancing.
- **AuthorizationCache**: LC maintains a central authorization cache for the cluster. See Use case LC02. Local
  authorization when CSMS offline.
- **LocalAuthorizationList**: LC maintains a local authorization list for the cluster. See Use case LC02. Local
  authorization when CSMS offline.
- **Proxy**: LC acts as a proxy, forwarding all messages to and from CSMS without inspection or alteration. This cannot
  be used in combination with any other function. See Use case LC03. Proxy.
