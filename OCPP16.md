# Open Charge Point Protocol 1.6

- [Open Charge Point Protocol 1.6](#open-charge-point-protocol-16)
  - [Version History](#version-history)
  - [1. Scope](#1-scope)
  - [2. Terminology and Conventions](#2-terminology-and-conventions)
    - [2.1. Conventions](#21-conventions)
    - [2.2. Definitions](#22-definitions)
    - [2.3. Abbreviations](#23-abbreviations)
    - [2.4. References](#24-references)
  - [3. Introduction](#3-introduction)
    - [3.1. Edition 2](#31-edition-2)
    - [3.2. Document structure](#32-document-structure)
    - [3.3. Feature Profiles](#33-feature-profiles)
    - [3.4. General views of operation](#34-general-views-of-operation)
    - [3.5. Local Authorization \& Offline Behavior](#35-local-authorization--offline-behavior)
      - [3.5.1. Authorization Cache](#351-authorization-cache)
      - [3.5.2. Local Authorization List](#352-local-authorization-list)
      - [3.5.3. Relation between Authorization Cache and Local Authorization List](#353-relation-between-authorization-cache-and-local-authorization-list)
      - [3.5.4. Unknown Offline Authorization](#354-unknown-offline-authorization)
    - [3.6. Transaction in relation to Energy Transfer Period](#36-transaction-in-relation-to-energy-transfer-period)
    - [3.7. Transaction-related messages](#37-transaction-related-messages)
      - [3.7.1. Error responses to transaction-related messages](#371-error-responses-to-transaction-related-messages)
    - [3.8. Connector numbering](#38-connector-numbering)
  - [3.9. ID Tokens](#39-id-tokens)
    - [3.10. Parent idTag](#310-parent-idtag)
    - [3.11. Reservations](#311-reservations)
    - [3.12. Vendor-specific data transfer](#312-vendor-specific-data-transfer)
    - [3.13. Smart Charging](#313-smart-charging)
      - [3.13.1. Charging profile purposes](#3131-charging-profile-purposes)
        - [ChargePointMaxProfile](#chargepointmaxprofile)
        - [TxDefaultProfile](#txdefaultprofile)
        - [TxProfile](#txprofile)
      - [3.13.2. Stacking charging profiles](#3132-stacking-charging-profiles)
    - [3.14. Time zones](#314-time-zones)
      - [3.13.3. Combining charging profile purposes](#3133-combining-charging-profile-purposes)
    - [3.15. Time notations](#315-time-notations)
    - [3.16. Metering Data](#316-metering-data)
  - [4. Operations Initiated by Charge Point](#4-operations-initiated-by-charge-point)
    - [4.1. Authorize](#41-authorize)
    - [4.2. Boot Notification](#42-boot-notification)
    - [4.3. Data Transfer](#43-data-transfer)
    - [4.4. Diagnostics Status Notification](#44-diagnostics-status-notification)
    - [4.5. Firmware Status Notification](#45-firmware-status-notification)
    - [4.6. Heartbeat](#46-heartbeat)
    - [4.7. Meter Values](#47-meter-values)
    - [4.8. Start Transaction](#48-start-transaction)
    - [4.9. Status Notification](#49-status-notification)
    - [4.10. Stop Transaction](#410-stop-transaction)
  - [5. Operations Initiated by Central System](#5-operations-initiated-by-central-system)
    - [5.1. Cancel Reservation](#51-cancel-reservation)
    - [5.2. Change Availability](#52-change-availability)
    - [5.3. Change Configuration](#53-change-configuration)
    - [5.4. Clear Cache](#54-clear-cache)
    - [5.5. Clear Charging Profile](#55-clear-charging-profile)
    - [5.6. Data Transfer](#56-data-transfer)
    - [5.7. Get Composite Schedule](#57-get-composite-schedule)
    - [5.8. Get Configuration](#58-get-configuration)
    - [5.9. Get Diagnostics](#59-get-diagnostics)
    - [5.10. Get Local List Version](#510-get-local-list-version)
    - [5.11. Remote Start Transaction](#511-remote-start-transaction)
    - [5.12. Remote Stop Transaction](#512-remote-stop-transaction)
    - [5.13. Reserve Now](#513-reserve-now)
    - [5.14. Reset](#514-reset)
    - [5.15. Send Local List](#515-send-local-list)
    - [5.17. Trigger Message](#517-trigger-message)
    - [5.18. Unlock Connector](#518-unlock-connector)
    - [5.19. Update Firmware](#519-update-firmware)
  - [6. Messages](#6-messages)
    - [6.1. Authorize.req](#61-authorizereq)
    - [6.2. Authorize.conf](#62-authorizeconf)
    - [6.3. BootNotification.req](#63-bootnotificationreq)
    - [6.4. BootNotification.conf](#64-bootnotificationconf)
    - [6.5. CancelReservation.req](#65-cancelreservationreq)
    - [6.6. CancelReservation.conf](#66-cancelreservationconf)
    - [6.7. ChangeAvailability.req](#67-changeavailabilityreq)
    - [6.8. ChangeAvailability.conf](#68-changeavailabilityconf)
    - [6.9. ChangeConfiguration.req](#69-changeconfigurationreq)
    - [6.10. ChangeConfiguration.conf](#610-changeconfigurationconf)
    - [6.11. ClearCache.req](#611-clearcachereq)
    - [6.12. ClearCache.conf](#612-clearcacheconf)
    - [6.13. ClearChargingProfile.req](#613-clearchargingprofilereq)
    - [6.14. ClearChargingProfile.conf](#614-clearchargingprofileconf)
    - [6.15. DataTransfer.req](#615-datatransferreq)
    - [6.16. DataTransfer.conf](#616-datatransferconf)
    - [6.17. DiagnosticsStatusNotification.req](#617-diagnosticsstatusnotificationreq)
    - [6.18. DiagnosticsStatusNotification.conf](#618-diagnosticsstatusnotificationconf)
    - [6.19. FirmwareStatusNotification.req](#619-firmwarestatusnotificationreq)
    - [6.20. FirmwareStatusNotification.conf](#620-firmwarestatusnotificationconf)
    - [6.21. GetCompositeSchedule.req](#621-getcompositeschedulereq)
    - [6.22. GetCompositeSchedule.conf](#622-getcompositescheduleconf)
    - [6.23. GetConfiguration.req](#623-getconfigurationreq)
    - [6.24. GetConfiguration.conf](#624-getconfigurationconf)
    - [6.25. GetDiagnostics.req](#625-getdiagnosticsreq)
    - [6.26. GetDiagnostics.conf](#626-getdiagnosticsconf)
    - [6.27. GetLocalListVersion.req](#627-getlocallistversionreq)
    - [6.28. GetLocalListVersion.conf](#628-getlocallistversionconf)
    - [6.29. Heartbeat.req](#629-heartbeatreq)
    - [6.30. Heartbeat.conf](#630-heartbeatconf)
    - [6.31. MeterValues.req](#631-metervaluesreq)
    - [6.32. MeterValues.conf](#632-metervaluesconf)
    - [6.33. RemoteStartTransaction.req](#633-remotestarttransactionreq)
    - [6.34. RemoteStartTransaction.conf](#634-remotestarttransactionconf)
    - [6.35. RemoteStopTransaction.req](#635-remotestoptransactionreq)
    - [6.36. RemoteStopTransaction.conf](#636-remotestoptransactionconf)
    - [6.37. ReserveNow.req](#637-reservenowreq)
    - [6.38. ReserveNow.conf](#638-reservenowconf)
    - [6.39. Reset.req](#639-resetreq)
    - [6.40. Reset.conf](#640-resetconf)
    - [6.41. SendLocalList.req](#641-sendlocallistreq)
    - [6.42. SendLocalList.conf](#642-sendlocallistconf)
    - [6.43. SetChargingProfile.req](#643-setchargingprofilereq)
    - [6.44. SetChargingProfile.conf](#644-setchargingprofileconf)
    - [6.45. StartTransaction.req](#645-starttransactionreq)
    - [6.46. StartTransaction.conf](#646-starttransactionconf)
    - [6.47. StatusNotification.req](#647-statusnotificationreq)
    - [6.49. StopTransaction.req](#649-stoptransactionreq)
    - [6.50. StopTransaction.conf](#650-stoptransactionconf)
    - [6.51. TriggerMessage.req](#651-triggermessagereq)
    - [6.52. TriggerMessage.conf](#652-triggermessageconf)
    - [6.53. UnlockConnector.req](#653-unlockconnectorreq)
    - [6.54. UnlockConnector.conf](#654-unlockconnectorconf)
    - [6.55. UpdateFirmware.req](#655-updatefirmwarereq)
    - [6.56. UpdateFirmware.conf](#656-updatefirmwareconf)
  - [7. Types](#7-types)
    - [7.1. AuthorizationData](#71-authorizationdata)
    - [7.2. AuthorizationStatus](#72-authorizationstatus)
    - [7.3. AvailabilityStatus](#73-availabilitystatus)
    - [7.4. AvailabilityType](#74-availabilitytype)
    - [7.5. CancelReservationStatus](#75-cancelreservationstatus)
    - [7.6. ChargePointErrorCode](#76-chargepointerrorcode)
    - [7.7. ChargePointStatus](#77-chargepointstatus)
    - [7.8. ChargingProfile](#78-chargingprofile)
    - [7.9. ChargingProfileKindType](#79-chargingprofilekindtype)
    - [7.10. ChargingProfilePurposeType](#710-chargingprofilepurposetype)
    - [7.11. ChargingProfileStatus](#711-chargingprofilestatus)
    - [7.12. ChargingRateUnitType](#712-chargingrateunittype)
    - [7.13. ChargingSchedule](#713-chargingschedule)
    - [7.14. ChargingSchedulePeriod](#714-chargingscheduleperiod)
    - [7.15. CiString20Type](#715-cistring20type)
    - [7.16. CiString25Type](#716-cistring25type)
    - [7.17. CiString50Type](#717-cistring50type)
    - [7.18. CiString255Type](#718-cistring255type)
    - [7.19. CiString500Type](#719-cistring500type)
    - [7.20. ClearCacheStatus](#720-clearcachestatus)
    - [7.21. ClearChargingProfileStatus](#721-clearchargingprofilestatus)
    - [7.22. ConfigurationStatus](#722-configurationstatus)
    - [7.23. DataTransferStatus](#723-datatransferstatus)
    - [7.24. DiagnosticsStatus](#724-diagnosticsstatus)
    - [7.25. FirmwareStatus](#725-firmwarestatus)
    - [7.26. GetCompositeScheduleStatus](#726-getcompositeschedulestatus)
    - [7.27. IdTagInfo](#727-idtaginfo)
    - [7.28. IdToken](#728-idtoken)
    - [7.29. KeyValue](#729-keyvalue)
    - [7.30. Location](#730-location)
    - [7.31. Measurand](#731-measurand)
    - [7.32. MessageTrigger](#732-messagetrigger)
    - [7.33. MeterValue](#733-metervalue)
    - [7.34. Phase](#734-phase)
    - [7.35. ReadingContext](#735-readingcontext)
    - [7.36. Reason](#736-reason)
    - [7.37. RecurrencyKindType](#737-recurrencykindtype)
    - [7.38. RegistrationStatus](#738-registrationstatus)
    - [7.39. RemoteStartStopStatus](#739-remotestartstopstatus)
    - [7.40. ReservationStatus](#740-reservationstatus)
    - [7.41. ResetStatus](#741-resetstatus)
    - [7.42. ResetType](#742-resettype)
    - [7.44. TriggerMessageStatus](#744-triggermessagestatus)
    - [7.45. UnitOfMeasure](#745-unitofmeasure)
    - [7.46. UnlockStatus](#746-unlockstatus)
    - [7.47. UpdateStatus](#747-updatestatus)
    - [7.48. UpdateType](#748-updatetype)
    - [7.49. ValueFormat](#749-valueformat)
  - [8. Firmware and Diagnostics File Transfer](#8-firmware-and-diagnostics-file-transfer)
    - [8.1. Download Firmware](#81-download-firmware)
    - [8.2. Upload Diagnostics](#82-upload-diagnostics)
  - [9. Standard Configuration Key Names \& Values](#9-standard-configuration-key-names--values)
    - [9.1. Core Profile](#91-core-profile)
      - [9.1.1. AllowOfflineTxForUnknownId](#911-allowofflinetxforunknownid)
      - [9.1.2. AuthorizationCacheEnabled](#912-authorizationcacheenabled)
      - [9.1.12. LocalAuthorizeOffline](#9112-localauthorizeoffline)
      - [9.1.13. LocalPreAuthorize](#9113-localpreauthorize)
      - [9.1.14. MaxEnergyOnInvalidId](#9114-maxenergyoninvalidid)
      - [9.1.24. StopTransactionOnInvalidId](#9124-stoptransactiononinvalidid)
      - [9.1.29. SupportedFeatureProfiles](#9129-supportedfeatureprofiles)
    - [9.2. Local Auth List Management Profile](#92-local-auth-list-management-profile)
      - [9.2.1. LocalAuthListEnabled](#921-localauthlistenabled)
      - [9.2.2. LocalAuthListMaxLength](#922-localauthlistmaxlength)
    - [9.3. Reservation Profile](#93-reservation-profile)
    - [9.4. Smart Charging Profile](#94-smart-charging-profile)
    - [Appendix A: New in OCPP 1.6](#appendix-a-new-in-ocpp-16)
    - [A.1. Updated/New Messages](#a1-updatednew-messages)

Copyright © 2010 – 2017 Open Charge Alliance. All rights reserved.

This document is made available under the *Creative Commons Attribution-NoDerivatives 4.0 International Public License*
(<https://creativecommons.org/licenses/by-nd/4.0/legalcode>).

## Version History

| Version       | Date       | Author                                                                                                                                                                       | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
|---------------|------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| 1.6 edition 2 | 2017-09-28 | Robert de Leeuw *IHomer*, Brendan McMahon *ESB ecars*, Klaas van Zuuren *ElaadNL*                                                                                            | OCPP 1.6 edition 2 Final release. Contains all of the known erratas (including v3.0) and improved styling.                                                                                                                                                                                                                                                                                                                                                                |
| 1.6           | 2015-10-08 | Reinier Lamers *The New Motion*, Brendan McMahon *ESB ecars*, Lambert Muhlenberg *Alfen*, Patrick Rademakers *IHomer*, Sergiu Tcaciuc *smartlab*, Klaas van Zuuren *ElaadNL* | OCPP 1.6 Final Release. For changes relative to 1.5, see appendix [New in OCPP 1.6](#appendix-a-new-in-ocpp-16)                                                                                                                                                                                                                                                                                                                                                           |
| 1.5           | 2012-06-01 | Franc Buve                                                                                                                                                                   | Specification ready for release. Includes: CR-01 Authentication/authorization lists, CR-02 Interval meter readings, CR-03 Charge point reservation, CR-04 Generic data transfer, CR-05 More detailed status notifications, CR-06 Query configuration parameters, CR-07 Timestamp in BootNotification mandatory, CR-08 Response to StartTransaction.req with status other than Accepted is not clearly defined, CR-09 Increase size of firmwareVersion in BootNotification |
| 1.2           | 2011-02-21 | Franc Buve                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| 1.0           | 2010-10-19 | Franc Buve                                                                                                                                                                   | Final version approved by e-laad.nl. Identical to version 0.12.                                                                                                                                                                                                                                                                                                                                                                                                           |

## 1. Scope

This document defines the protocol used between a **Charge Point** and **Central System**. If the protocol requires a
certain action or response from one side or the other, then this will be stated in this document.

The specification does not define the communication technology. Any technology will do, as long as it supports TCP/IP
connectivity.

## 2. Terminology and Conventions

### 2.1. Conventions

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and
"OPTIONAL" in this document are to be interpreted as described in **RFC2119**, subject to the following additional
clarification clause:

The phrase "valid reasons in particular circumstances" relating to the usage of the terms "SHOULD", "SHOULD NOT",
"RECOMMENDED", and "NOT RECOMMENDED" is to be taken to mean technically valid reasons, such as the absence of necessary
hardware to support a function from a charge point design: for the purposes of this specification it specifically
excludes decisions made on commercial, or other non-technical grounds, such as cost of implementation, or likelihood of
use.

All sections and appendixes, except "Scope" and "Terminology and Conventions", are normative, unless they are explicitly
indicated to be informative.

### 2.2. Definitions

This section contains the terminology that is used throughout this document.

| Definition                  | Explination                                                                                                                                                                                                                                                                                                                                                                                                    |
|-----------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Central System              | Charge Point Management System: the central system that manages Charge Points and has the information for authorizing users for using its Charge Points.                                                                                                                                                                                                                                                       |
| Charge Point                | The Charge Point is the physical system where an electric vehicle can be charged. A Charge Point has one or more connectors.                                                                                                                                                                                                                                                                                   |
| Charging Profile            | Generic Charging Profile, used for different types of Profiles. Contains information about the Profile and holds the [Charging Schedule](#713-chargingschedule). In future versions of OCPP it might hold more than 1 [Charging Schedule](#713-chargingschedule).                                                                                                                                              |
| Charging Schedule           | Part of a Charging Profile. Defines a block of charging Power or Current limits. Can contain a start time and length.                                                                                                                                                                                                                                                                                          |
| Charging Session            | A Charging Session is started when first interaction with user or EV occurs. This can be a card swipe, remote start of transaction, connection of cable and/or EV, parking bay occupancy detector, etc.                                                                                                                                                                                                        |
| CiString                    | Case Insensitive String. Only printable ASCII allowed.                                                                                                                                                                                                                                                                                                                                                         |
| Composite Charging Schedule | The charging schedule as calculated by the Charge Point. It is the result of the calculation of all active schedules and possible local limits present in the Charge Point. Local Limits might be taken into account.                                                                                                                                                                                          |
| Connector                   | The term "Connector", as used in this specification, refers to an independently operated and managed electrical outlet on a Charge Point. This usually corresponds to a single physical connector, but in some cases a single outlet may have multiple physical socket types and/or tethered cable/connector arrangements to facilitate different vehicle types (e.g. four-wheeled EVs and electric scooters). |
| Control Pilot signal        | Signal used by a Charge Point to inform EV of maximum Charging power or current limit, as defined by **IEC61851-1**.                                                                                                                                                                                                                                                                                           |
| Energy Offer Period         | Energy Offer Period starts when the EVSE is ready and willing to supply energy.                                                                                                                                                                                                                                                                                                                                |
| Energy Offer SuspendPeriod  | During a transaction, there may be periods the EnergyOffer to EV is suspended by the EVSE, for instance due to Smart Charging or local balancing.                                                                                                                                                                                                                                                              |
| Energy Transfer Period      | Time during which an EV chooses to take offered energy, or return it. Multiple Energy Transfer Periods are possible during a Transaction.                                                                                                                                                                                                                                                                      |
| Local Controller            | Optional device in a smart charging infrastructure. Located on the premises with a number of Charge Points connected to it. Sits between the Charge Points and Central System. Understands and speaks OCPP messages. Controls the Power or Current in other Charge Point by using OCPP smart charging messages. Can be a Charge Point itself.                                                                  |
| OCPP-J                      | OCPP via JSON over WebSocket                                                                                                                                                                                                                                                                                                                                                                                   |
| OCPP-S                      | OCPP via SOAP                                                                                                                                                                                                                                                                                                                                                                                                  |
| Phase Rotation              | Defines the wiring order of the phases between the electrical meter (or if absent, the grid connection), and the Charge Point connector.                                                                                                                                                                                                                                                                       |
| String                      | Case Sensitive String. Only printable ASCII allowed. All strings in messages and enumerations are case sensitive, unless explicitly stated otherwise.                                                                                                                                                                                                                                                          |
| Transaction                 | The part of the charging process that starts when all relevant preconditions (e.g. authorization, plug inserted) are met, and ends at the moment when the Charge Point irrevocably leaves this state.                                                                                                                                                                                                          |

### 2.3. Abbreviations

| Definition | Description                                                                  |
|------------|------------------------------------------------------------------------------|
| CPO        | Charge Point Operator                                                        |
| CSL        | Comma Separated List                                                         |
| DNS        | Domain Name System                                                           |
| DST        | Daylight Saving Time                                                         |
| EV         | Electrical Vehicle, this can be BEV (battery EV) or PHEV (plug-in hybrid EV) |
| EVSE       | Electric Vehicle Supply Equipment **IEC61851-1**                             |
| FTP(S)     | File Transport Protocol (Secure)                                             |
| HTTP(S)    | HyperText Transport Protocol (Secure)                                        |
| ICCID      | Integrated Circuit Card Identifier                                           |
| IMSI       | International Mobile Subscription Identity                                   |
| JSON       | JavaScript Object Notation                                                   |
| NAT        | Native Address Translation                                                   |
| PDU        | Protocol Data Unit                                                           |
| SC         | Smart Charging                                                               |
| SOAP       | Simple Object Access Protocol                                                |
| URL        | Uniform Resource Locator                                                     |
| RST        | 3 phase power connection, Standard Reference Phasing                         |
| RTS        | 3 phase power connection, Reversed Reference Phasing                         |
| SRT        | 3 phase power connection, Reversed 240 degree rotation                       |
| STR        | 3 phase power connection, Standard 120 degree rotation                       |
| TRS        | 3 phase power connection, Standard 240 degree rotation                       |
| TSR        | 3 phase power connection, Reversed 120 degree rotation                       |
| UTC        | Coordinated Universal Time                                                   |

### 2.4. References

| Definition | Description                                                                                                              |
|------------|--------------------------------------------------------------------------------------------------------------------------|
| OCPP1.5    | "OCPP 1.5: Open Charge Proint Protocol 1.5 <http://www.openchargealliance.org/downloads/>                                |
| OCPP_1.6CT | "OCPP 1.6 Compliance testing" <http://www.openchargealliance.org/downloads/>                                             |
| OCPP_IMP_J | "OCPP JSON Specification" <http://www.openchargealliance.org/downloads/>                                                 |
| OCPP_IMP_S | "OCPP SOAP Specification" <http://www.openchargealliance.org/downloads/>                                                 |
| RFC2119    | "Key words for use in RFCs to Indicate Requirement Levels" S. Bradner. March 1997. <http://www.ietf.org/rfc/rfc2119.txt> |

## 3. Introduction

This is the specification for OCPP version 1.6.

OCPP is a standard open protocol for communication between Charge Points and a Central System and is designed to
accommodate any type of charging technique.

OCPP 1.6 introduces new features to accommodate the market: Smart Charging, OCPP using JSON over Websockets, better
diagnostics possibilities ([Reason](#736-reason)), more Charge Point [Statuses](#77-chargepointstatus) and
[TriggerMessage](#517-trigger-message). OCPP 1.6 is based on OCPP 1.5, with some new features and a lot of textual
improvements, clarifications and fixes for all known ambiguities. Due to improvements and new features, OCPP 1.6 is not
backward compatible with OCPP 1.5.

For a full list of changes, see: [New in OCPP 1.6](#appendix-a-new-in-ocpp-16).

Some basic concepts are explained in the sections below in this introductory chapter. The chapters:
[Operations Initiated by Charge Point](#4-operations-initiated-by-charge-point) and [Operations Initiated by Central System](#5-operations-initiated-by-central-system)
describe the operations supported by the protocol. The exact messages and their parameters are detailed in the chapter:
[Messages](#6-messages) and data types are described in chapter: [Types](#7-types). Defined configuration keys are
described in the chapter: [Standard Configuration Key Names & Values](#9-standard-configuration-key-names--values).

### 3.1. Edition 2

This document is OCPP 1.6 edition 2. This document still describes the same protocol: OCPP 1.6, only the documentation
is improved. On message level there are no changes compared to the original release of OCPP 1.6 of October 2015. All
known errata (previously published in a separate document) have been merged into this document, making it easier for the
implementers to work with the specification. When there is doubt about the way OCPP 1.6 should be implemented, this
document over rules the original document.

### 3.2. Document structure

With the introduction of OCPP 1.6, there are two different flavours of OCPP; next to the SOAP based implementations,
there is the possibility to use the much more compact JSON alternative. To avoid confusion in communication on the type
of implementation we recommend using the distinct suffixes -J and -S to indicate JSON or SOAP. In generic terms this
would be OCPP-J for JSON and OCPP-S for SOAP.

To support the different flavours, the OCPP standard is divided in multiple documents. The base document (the one you
are reading now) contains the technical protocol specification. The technical protocol specification must be used with
one of the transport protocol specifications. the OCPP **SOAP Specification** contains the implementation
specification needed to make a OCPP-S implementation. For OCPP-J, the OCPP **JSON Specification** must be
used.

For improved interoperabillity between the Central Systems and Charge Points, it is adviced to meet the requirements
stated in the **OCPP 1.6 Compliance testing** documentation.

### 3.3. Feature Profiles

This section is normative.

In OCPP 1.6 features and associated messages are grouped in *profiles*. Depending on the required functionality,
implementers can choose to implement one or more of the following profiles.

- **Core:** Basic Charge Point functionality comparable with OCPP 1.5 **OCPP1.5** without support for
  firmware updates, local authorization list management and reservations
- **Firmware Management** Support for firmware update management and diagnostic log file download.
- **Local Auth List Management:** Features to manage the local authorization list in Charge Points.
- **Reservation:** Support for reservation of a Charge Point.
- **Smart Charging:** Support for basic Smart Charging, for instance using control pilot.
- **Remote Trigger** Support for remote triggering of Charge Point initiated messages

These profiles can be used by a customer to determine if a OCPP 1.6 product has the required functionality for their
business case. Compliance testing will test per profile if a product is compliant with the OCPP 1.6 specification.

Implementation of the Core profile is required. Other profiles are optional.

When the profiles **Core**, **Firmware Management**, **Local Auth List Management** and **Reservation** are implemented,
all functions originating from **OCPP1.5** are covered.

The grouping of all messages in their profiles can be found in the list below.

| Definition                                                             | Core | Firmware Management | Local Auth List Management | Remote Trigger | Reservation | Smart Charging |
|------------------------------------------------------------------------|:----:|:-------------------:|:--------------------------:|:--------------:|:-----------:|:--------------:|
| [Authorize](#61-authorizereq)                                          |  X   |                     |                            |                |             |                |
| [BootNotification](#63-bootnotificationreq)                            |  X   |                     |                            |                |             |                |
| [ChangeAvailability](#67-changeavailabilityreq)                        |  X   |                     |                            |                |             |                |
| [ChangeConfiguration](#69-changeconfigurationreq)                      |  X   |                     |                            |                |             |                |
| [ClearCache](#611-clearcachereq)                                       |  X   |                     |                            |                |             |                |
| [DataTransfer](#615-datatransferreq)                                   |  X   |                     |                            |                |             |                |
| [GetConfiguration](#623-getconfigurationreq)                           |  X   |                     |                            |                |             |                |
| [Heartbeat](#629-heartbeatreq)                                         |  X   |                     |                            |                |             |                |
| [MeterValues](#631-metervaluesreq)                                     |  X   |                     |                            |                |             |                |
| [RemoteStartTransaction](#633-remotestarttransactionreq)               |  X   |                     |                            |                |             |                |
| [RemoteStopTransaction](#635-remotestoptransactionreq)                 |  X   |                     |                            |                |             |                |
| [Reset](#639-resetreq)                                                 |  X   |                     |                            |                |             |                |
| [StartTransaction](#645-starttransactionreq)                           |  X   |                     |                            |                |             |                |
| [StatusNotification](#647-statusnotificationreq)                       |  X   |                     |                            |                |             |                |
| [StopTransaction](#649-stoptransactionreq)                             |  X   |                     |                            |                |             |                |
| [UnlockConnector](#653-unlockconnectorreq)                             |  X   |                     |                            |                |             |                |
| [GetDiagnostics](#625-getdiagnosticsreq)                               |      |          X          |                            |                |             |                |
| [DiagnosticsStatusNotification](#617-diagnosticsstatusnotificationreq) |      |          X          |                            |                |             |                |
| [FirmwareStatusNotification](#627-getlocallistversionreq)              |      |          X          |                            |                |             |                |
| [UpdateFirmware](#655-updatefirmwarereq)                               |      |          X          |                            |                |             |                |
| [GetLocalListVersion](#641-sendlocallistreq)                           |      |                     |             X              |                |             |                |
| [SendLocalList](#641-sendlocallistreq)                                 |      |                     |             X              |                |             |                |
| [CancelReservation](#65-cancelreservationreq)                          |      |                     |                            |       X        |             |                |
| [ReserveNow](#637-reservenowreq)                                       |      |                     |                            |       X        |             |                |
| [ClearChargingProfile](#613-clearchargingprofilereq)                   |      |                     |                            |                |      X      |                |
| [GetCompositeSchedule](#621-getcompositeschedulereq)                   |      |                     |                            |                |      X      |                |
| [SetChargingProfile](#643-setchargingprofilereq)                       |      |                     |                            |                |      X      |                |
| [TriggerMessage](#651-triggermessagereq)                               |      |                     |                            |                |             |       X        |

The support for the specific feature profiles is reported by the [SupportedFeatureProfiles](#9129-supportedfeatureprofiles)
configuration key.

### 3.4. General views of operation

This section is informative.

The following figures describe the general views of the operations between Charge Point and Central System for two cases:

1. a Charge Point requesting authentication of a card and sending charge transaction status,
1. Central System requesting a Charge Point to update its firmware.

The arrow labels in the following figures indicate the PDUs exchanged during the invocations of the operations.

These PDUs are defined in detail in the [Messages](#6-messages) section

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: Authorize.req(idTag)
    CS-->>CP: Authorize.conf(idTagInfo)

    Note over CP: Start Charging
    CP->>CS: StartTransaction.req(connectorId, idTag, meterStart, timestamp, [reservationId])
    CS-->>CP: StartTransaction.conf(idTagInfo, transactionId)

    Note over CP: Charging...
    CP->>CS: Authorize.req(idTag)
    CS-->>CP: Authorize.conf(idTagInfo)

    Note over CP: Stop Charging
    CP->>CS: StopTransaction.req(meterStop, timestamp, transactionId, [reason], [idTag], [transactionData])
    CS-->>CP: StopTransaction.conf(idTagInfo)
```

> *Figure 1. Sequence Diagram: Example of starting and stopping a transaction*

When a Charge Point needs to charge an electric vehicle, it needs to authenticate the user first before the charging can
be started. If the user is authorized the Charge Point informs the Central System that it has started with charging.

When a user wishes to unplug the electric vehicle from the Charge Point, the Charge Point needs to verify that the user
is either the one that initiated the charging or that the user is in the same group and thus allowed to terminate the
charging. Once authorized, the Charge Point informs the Central System that the charging has been stopped.

> A Charge Point MUST NOT send an [Authorize.req](#61-authorizereq) before stopping a transaction if the presented idTag
> is the same as the idTag presented to start the transaction.

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    Note over CP: Update Firmware
    CP->>CS: UpdateFirmware.req(location, retrieveDate, [retries], [retryInterval])
    activate CS
    CS-->>CP: UpdateFirmware.conf()
    deactivate CS

    Note over CP: Downloading firmware...
    CP->>CS: FirmwareStatusNotification.req(status: Downloaded)
    activate CS
    CS-->>CP: FirmwareStatusNotification.conf()
    deactivate CS

    Note over CP: Installing...
    CP->>CS: FirmwareStatusNotification.req(status: Installed)
    activate CS
    CS-->>CP: FirmwareStatusNotification.conf()
    deactivate CS

    Note over CP: Reboot
    CP->>CS: BootNotification.req(chargePointModel, chargePointVendor, [chargeBoxSerialNumber], [chargePointSerialNumber], [firmwareVersion], [iccid], [imsi], [meterSerialNumber], [meterType])
    activate CS
    CS-->>CP: BootNotification.conf(currentTime, heartbeatInterval, status)
    deactivate CS
```

> *Figure 2. Sequence Diagram: Example of a firmware update*

When a Charge Point needs to be updated with new firmware, the Central System informs the Charge Point of the time at
which the Charge Point can start downloading the new firmware. The Charge Point SHALL notify the Central System after
each step as it downloads and installs the new firmware.

### 3.5. Local Authorization & Offline Behavior

This section is normative.

In the event of unavailability of the communications or even of the Central System, the Charge Point is designed to
operate stand-alone. In that situation, the Charge Point is said to be *offline*.

To improve the experience for users, a Charge Point MAY support local authorization of identifiers, using an
[Authorization Cache](#351-authorization-cache) and/or a [Local Authorization List](#352-local-authorization-list).

This allows (a) authorization of a user when *offline*, and (b) faster (apparent) authorization response time when
communication between Charge Point and Central System is slow.

The [`LocalAuthorizeOffline`](#9112-localauthorizeoffline) configuration key controls whether a Charge Point will
authorize a user when *offline* using the Authorization Cache and/or the Local Authorization List.

The [`LocalPreAuthorize`](#9113-localpreauthorize) configuration key controls whether a Charge Point will use the
Authorization Cache and/or the Local Authorization List to start a transaction without waiting for an authorization
response from the Central System.

A Charge Point MAY support the (automatic) auth#orization of any presented identifier when *offline*, to avoid refusal
of charging to bona-fide users that cannot be explicitly authorized by Local Authorization List/Authorization Cache
entries. This functionality is explained in more detail in [Unknown Offline Authorization](#354-unknown-offline-authorization).

#### 3.5.1. Authorization Cache

A Charge Point MAY implement an *Authorization Cache* that autonomously maintains a record of previously presented
identifiers that have been successfully authorized by the Central System. (*Successfully* meaning: a response received
on a message containing an idTag).

If implemented, the Authorization Cache SHOULD conform to the following semantics:

- The Cache contains all the latest received identifiers (i.e. valid and NOT-valid).
- The Cache is updated using all received [IdTagInfo](#727-idtaginfo) (from [Authorize.conf](#62-authorizeconf),
  [StartTransaction.conf](#646-starttransactionconf) and [StopTransaction.conf](#650-stoptransactionconf))
- When the validity of a Cache entry expires, it SHALL be changed to expired in the Cache.
- When an [IdTagInfo](#727-idtaginfo) is received for an identifier in the Cache, it SHALL be updated.
- If new identifier authorization data is received and the Authorization Cache is full, the Charge Point SHALL remove
  any NOT-valid entries, and then, if necessary, the oldest valid entries to make space for the new entry.
- Cache values SHOULD be stored in non-volatile memory, and SHOULD be persisted across reboots and power outages.
- When an identifier is presented that is stored in the cache as NOT-valid, and the Charge Point is *online*: an
  [Authorize.req](#61-authorizereq) SHOULD be sent to the central System to check the current state of the identifier.

Operation of the Authorization Cache, when present, is reported (and controlled, where possible) by the
[`AuthorizationCacheEnabled`](#912-authorizationcacheenabled) configuration key.

#### 3.5.2. Local Authorization List

The Local Authorization List is a li st of identifiers that can be synchronized with the Central System.

The list contains the authorization status of all (or a selection of) identifiers and the authorization
status/expiration date.

Identifiers in the Local Authorization list can be marked as **valid**, **expired**, **(temporarily) blocked**, or
**blacklisted**, corresponding to [IdTagInfo](#727-idtaginfo) status values *Accepted/ConcurrentTx*, *Expired*,
*Blocked*, and *Invalid*, respectively.

These values may be used to provide more fine grained information to users (e.g. by display message) during local
authorization.

The Local Authorization List SHOULD be maintained by the Charge Point in non-volatile memory, and SHOULD be persisted
across reboots and power outages.

A Charge Point that supports Local Authorization List SHOULD implement the configuration key:
[`LocalAuthListMaxLength`](#922-localauthlistmaxlength) This gives the Central System a way to known the the maximum
possible number of Local Authorization List elements in Charge Point

The Charge Point indicates whether the Local Authorization List is supported by the presence or absence of the
`LocalAuthListManagement` element in the value of the [SupportedFeatureProfiles](#9129-supportedfeatureprofiles)
configuration key. Whether the Local Authorization List is enabled is reported and controlled by the
[LocalAuthListEnabled](#921-localauthlistenabled) configuration key.

The Central System can synchronize this list by either (1) sending a complete list of identifiers to replace the Local
Authorization List or (2) by sending a list of changes (add, update, delete) to apply to the Local Authorization List.
The operations to support this are [Get Local List Version](#510-get-local-list-version) and
[Send Local List](#515-send-local-list).

```text
+----------------+                                    +------------------+
|  Charge Point  |                                    |  Central System  |
+----------------+                                    +------------------+
       |                                                      |
       |  UpdateFirmware.req(location, retrieveDate,          |
       |           [retries], [retryInterval])                |
       | ---------------------------------------------------> |
       |                                                      |
       |                UpdateFirmware.conf()                 |
       | <--------------------------------------------------- |
       |                                                      |
       |   --- Downloading firmware...                        |
       |                                                      |
       |  FirmwareStatusNotification.req(status: Downloaded)  |
       | ---------------------------------------------------> |
       |                                                      |
       |        FirmwareStatusNotification.conf()             |
       | <--------------------------------------------------- |
       |                                                      |
       |   --- Installing...                                  |
       |                                                      |
       |  FirmwareStatusNotification.req(status: Installed)   |
       | ---------------------------------------------------> |
       |                                                      |
       |        FirmwareStatusNotification.conf()             |
       | <--------------------------------------------------- |
       |                                                      |
       |   --- Reboot                                         |
       |                                                      |
       |  BootNotification.req(chargePointModel,              |
       |    chargePointVendor, [chargeBoxSerialNumber],       |
       |    [chargePointSerialNumber], [firmwareVersion],     |
       |    [iccid], [imsi], [meterSerialNumber], [meterType])|
       | ---------------------------------------------------> |
       |                                                      |
       |  BootNotification.conf(currentTime,                  |
       |                      heartbeatInterval, status)      |
       | <--------------------------------------------------- |
       |                                                      |
+----------------+                                    +------------------+
|  Charge Point  |                                    |  Central System  |
+----------------+                                    +------------------+
```

> *Figure 3. Sequence Diagram: Example of a full local authorization
> list update*

```text
+----------------+                                    +------------------+
|  Charge Point  |                                    |  Central System  |
+----------------+                                    +------------------+
       |                                                      |
       |         Authorize.req(idTag)                         |
       | ---------------------------------------------------> |
       |                                                      |
       |         Authorize.conf(idTagInfo)                    |
       | <--------------------------------------------------- |
       |                                                      |
       |   --- Start Charging                                 |
       |                                                      |
       |  StartTransaction.req(connectorId, idTag,            |
       |      meterStart, timestamp, [reservationId])         |
       | ---------------------------------------------------> |
       |                                                      |
       |  StartTransaction.conf(idTagInfo, transactionId)     |
       | <--------------------------------------------------- |
       |                                                      |
       |   --- Charging...                                    |
       |                                                      |
       |              Authorize.req(idTag)                    |
       | ---------------------------------------------------> |
       |                                                      |
       |              Authorize.conf(idTagInfo)               |
       | <--------------------------------------------------- |
       |                                                      |
       |   --- Stop Charging                                  |
       |                                                      |
       | StopTransaction.req(meterStop, timestamp,            |
       |  transactionId, [reason], [idTag], [transactionData])|
       | ---------------------------------------------------> |
       |                                                      |
       |         StopTransaction.conf(idTagInfo)              |
       | <--------------------------------------------------- |
       |                                                      |
+----------------+                                    +------------------+
|  Charge Point  |                                    |  Central System  |
+----------------+                                    +------------------+
```

> *Figure 4. Sequence Diagram: Example of a differential local
> authorization list update*

The Charge Point SHALL NOT modify the contents of the Authorization List
by any other means than upon a the receipt of a SendLocalList PDU from
the Central System.

> Conflicts between the local authorization list and the validity
> reported in, for instance, a [StartTransaction.conf](#646-starttransactionconf)
> message might occur. When this happens the Charge Point SHALL inform
> the Central System by sending a [StatusNotification](#49-status-notification)
> with ConnectorId set to 0, and ErrorCode set to 'LocalListConflict'.

#### 3.5.3. Relation between Authorization Cache and Local Authorization List

The Authorization Cache and Local Authorization List are distinct
logical data structures. Identifiers known in the Local Authorization
List SHALL NOT be added to the Authorization Cache.

Where both Authorization Cache and Local Authorization List are
supported, a Charge Point SHALL treat Local Authorization List entries
as having priority over Authorization Cache entries for the same
identifiers.

#### 3.5.4. Unknown Offline Authorization

When *offline*, a Charge Point MAY allow automatic authorization of any
"unknown" identifiers that cannot be explicitly authorized by Local
Authorization List or Authorization Cache entries. Identifiers that are
present in a Local Authorization List that have a status other than
"Accepted" (Invalid, Blocked, Expired) MUST be rejected. Identifiers
that were valid but are apparently expired due to passage of time MUST
also be rejected.

Operation of the Unknown Offline Authorization capability, when
supported, is reported (and controlled, where possible) by the
[`AllowOfflineTxForUnknownId`](#911-allowofflinetxforunknownid)
configuration key.

When connection to the Central Server is restored, the Charge Point
SHALL send a [Start Transaction](#48-start-transaction) request for any
transaction that was authorized *offline*, as required by
[transaction-related message handling](#37-transaction-related-messages).
When the authorization status in the [StartTransaction.conf](#646-starttransactionconf)
is not *Accepted*, and the transaction is still ongoing, the Charge
Point SHOULD:

- when [`StopTransactionOnInvalidId`](#9124-stoptransactiononinvalidid)
  is set to *true*: stop the transaction normally as stated in
  [Stop Transaction](#410-stop-transaction). The [Reason](#736-reason)
  field in the [Stop Transaction](#410-stop-transaction)
  request should be set to *DeAuthorized*. If the Charge Point has the
  possibility to lock the Charging Cable, it SHOULD keep the Charging
  Cable locked until the owner presents his identifier.
- when [`StopTransactionOnInvalidId`](#9124-stoptransactiononinvalidid)
  is set to *false*: only stop energy delivery to the vehicle.

> In the case of an invalid identifier, an operator MAY choose to charge
> the EV with a minimum amount of energy so the EV is able to drive away.
> This amount is controlled by the optional configuration key:
> [`MaxEnergyOnInvalidId`](#9114-maxenergyoninvalidid).

### 3.6. Transaction in relation to Energy Transfer Period

This section is informative.

The **Energy Transfer Period** is a period
of time during wich energy is transferred between the EV and the EVSE.
There MAY be multiple Energy Transfer Periods during a
**Transaction**.

Multiple Energy Transfer Periods can be separated by either:

- an EVSE-initiated supense of transfer during which de EVSE does not
  offer energy transfer
- an EV-initiated suspense of transfer during which the EV remains
  electrically connected to the EVSE
- an EV-initiated suspense of transfer during which the EV is not
  electrically connected to the EVSE.

A Central System MAY deduce the start and end of an Energy Transfer
Period from: the MeterValues that are sent during the Transaction, the
status notifications: Charging, SuspendedEV and/or SuspendedEVSE. etc.
Central System implementations need to take into account factors such
as: Some EVs don't go to state SuspendedEV: they might continue to
trickle charge. Some Charge Point don't even have a electrical meter.

![figure05](img/figure01.svg)
>*Figure 5. OCPP Charging Session and transaction definition*

### 3.7. Transaction-related messages

This section is normative.

The Charge Point SHOULD deliver transaction-related messages to the
Central System in chronological order as soon as possible.
Transaction-related messages are StartTransaction.req,
StopTransaction.req and periodic or clock-aligned MeterValues.req
messages.

When *offline*, the Charge Point MUST queue any transaction-related
messages that it would have sent to the Central System if the Charge
Point had been online.

In the event that a Charge Point has transaction-related messages queued
to be sent to the Central System, new messages that are not
transaction-related MAY be delivered immediately without waiting for the
queue to be emptied. It is therefore allowed to send, for example, an
Authorize request or a Notifications request before the
transaction-related message queue has been emptied, so that customers
are not kept waiting and urgent notifications are not delayed.

The delivery of new transaction-related messages SHALL wait until the
queue has been emptied. This is to ensure that transaction-related
messages are always delivered in chronological order.

When the Central System receives a transaction-related message that was
queued on the Charge Point for some time, the Central System will not
be aware that this is a historical message, other than by inference
given that the various timestamps are significantly in the past. It
SHOULD process such a message as any other.

#### 3.7.1. Error responses to transaction-related messages

It is permissible for the Charge Point to skip a transaction-related
message if and only if the Central System repeatedly reports a `failure
to process the message'. Such a stipulation is necessary, because
otherwise the requirement to deliver every transaction-related message
in chronological order would entail that the Charge Point cannot deliver
any transaction-related messages to the Central System after a software
bug causes the Central System not to acknowledge one of the Charge
Point’s transaction-related messages.

What kind of response, or failure to respond, constitutes a `failure to
process the message' is defined in the documents OCPP JSON Specification
and OCPP SOAP Specification.

The number of times and the interval with which the Charge Point should
retry such failed transaction-related messages MAY be configured using
the TransactionMessageAttempts and TransactionMessageRetryInterval
configuration keys.

When the Charge Point encounters a first failure to deliver a certain
transaction-related message, it SHOULD send this message again as long
as it keeps resulting in a failure to process the message and it has not
yet encountered as many failures to process the message for this message
as specified in its TransactionMessageAttempts configuration key. Before
every retransmission, it SHOULD wait as many seconds as specified in its
TransactionMessageRetryInterval key, multiplied by the number of
preceding transmissions of this same message.

As an example, consider a Charge Point that has the value "3" for the
TransactionMessageAttempts configuration key and the value "60" for the
TransactionMessageRetryInterval configuration key. It sends a
StopTransaction message and detects a failure to process the message in
the Central System. The Charge Point

SHALL wait for 60 seconds, and resend the message. In the case when
there is a second failure, the Charge Point SHALL wait for 120 seconds,
before resending the message. If this final attempt fails, the Charge
Point SHOULD discard the message and continue with the next
transaction-related message, if there is any.

### 3.8. Connector numbering

This section is normative.

To enable Central System to be able to address all the connectors of a
Charge Point, ConnectorIds MUST always be numbered in the same way.

Connectors numbering (ConnectorIds) MUST be as follows:

- ID of the first connector MUST be 1
- Additional connectors MUST be sequentially numbered (no numbers may be
  skipped)
- ConnectorIds MUST never be higher than the total number of connectors
  of a Charge Point
- For operations intiated by the Central System, ConnectorId 0 is
  reserved for addressing the entire Charge Point.
- For operations initiated by the Charge Point (when reporting),
  ConnectorId 0 is reserved for the Charge Point main
- controller.

Example: A Charge Point with 3 connectors: All connectors MUST be
numbered with the IDs: 1, 2 and 3. It is advisable to number the
connectors of a Charge Point in a logical way: from left to right, top
to bottom incrementing

## 3.9. ID Tokens

This section is normative.

In most cases, [IdToken](#728-idtoken) data acquired via local token
reader hardware is usually a (4 or 7 byte) UID value of a physical RFID
card, typically represented as 8/14 hexadecimal digit characters.

However, [IdTokens](#728-idtoken) sent to Charge Points by Central
Systems for remotely initiated charging sessions may commonly be (single
use) virtual transaction authorization codes, or virtual RFID tokens
that deliberately use a non-standard UID format to avoid possible
conflict with real UID values.

Also, [IdTokens](#728-idtoken) data used as [ParentIds](#310-parent-idtag)
may often use a shared central account identifier for the ParentId,
instead of a UID of the first/master RFID card of an account.

Therefore, message data elements of the [IdTokens](#728-idtoken) class
(including ParentId) MAY contain any data, subject to the constraints of
the data-type (CiString20Type), that is meaningful to a Central System
(e.g. for the purpose of identifying the initiator of charging activity),
and Charge Points MUST NOT make any presumptions as to the format or
content of such data (e.g. by assuming that it is a UID-like value that
must be hex characters only and/or an even number of digits).

### 3.10. Parent idTag

This section is normative.

A Central System has the ability to treat a set of identity tokens as a
"group”, thereby allowing any one token in the group to start a
transaction and for the same token, or another token in the same group,
to stop the transaction. This supports the common use-cases of families
or businesses with multiple drivers using one or more shared electric
vehicles on a single recharging contract account.

Tokens (idTags) are grouped for authorization purposes by specifying a
common group identifier in the optional ParentId element in
[IdTagInfo](#727-idtaginfo): two idTags are considered to be in the same
group if their ParentIdTags match.

> Even though the ParentId has the same nominal data type
> ([IdTokens](#728-idtoken)) as an idTag, the value of this element may
> not be in the common format of [IdTokens](#728-idtoken)s and/or may
> not represent an actual valid [IdTokens](#728-idtoken) (e.g. it may
> be a common shared "account number"): therefore, the ParentId value
> SHOULD NOT be used for comparison against a presented Token value
> (unless it also occurs as an idTag value).

### 3.11. Reservations

This section is informative.

Reservation of a Charge Point is possible using the
[Reserve Now](#513-reserve-now) operation. This operation reserves the
Charge Point until a certain expiry time for a specific idTag. A parent
idTag may be included in the reservation to support ‘group’ reservations.
It is possible to reserve a specific connector on a Charge Point or to
reserve any connector on a Charge Point. A reservation is released when
the reserved idTag is used on the reserved connector (when specified) or
on any connector (when unspecified) or when the expiry time is reached
or when the reservation is explicitly canceled.

### 3.12. Vendor-specific data transfer

This section is informative.

The mechanism of vendor-specific data transfer allows for the exchange
of data or messages not standardized in OCPP . As such, it offers a
framework within OCPP for experimental functionality that may find its
way into future OCPP versions. Experimenting can be done without creating
new (possibly incompatible) OCPP dialects. Secondly, it offers a
possibility to implement additional functionality agreed upon between
specific Central System and Charge Point vendors.

The operation Vendor Specific Data MAY be initiated either by the Central
System or by the Charge Point.

> Please use with extreme caution and only for optional functionality,
> since it will impact your compatibility with other systems that do not
> make use of this option. We recommend mentioning the usage explicitly
> in your documentation and/or communication. Please consider consulting
> the Open Charge Alliance before turning to this option to add
> functionality.

### 3.13. Smart Charging

This section is normative.

With Smart Charging a Central System gains the ability to influence the
charging power or current of a specific EV, or the total allowed energy
consumption on an entire Charge Point / a group of Charge Points, for
instance, based on a grid connection, energy availability on the gird or
the wiring of a building. Influencing the charge power or current is
based on energy transfer limits at specific points in time. Those limits
are combined in a Charging Profile

#### 3.13.1. Charging profile purposes

A charging profile consists of a charging schedule, which is basically a
list of time intervals with their maximum charge power or current, and
some values to specify the time period and recurrence of the schedule.

There are three different types of charging profiles, depending on their
purpose:

##### ChargePointMaxProfile

In load balancing scenarios, the Charge Point has one or more local
charging profiles that limit the power or current to be shared by all
connectors of the Charge Point. The Central System SHALL configure such
a profile with ChargingProfilePurpose set to “ChargePointMaxProfile”.
ChargePointMaxProfile can only be set at Charge Point ConnectorId 0.

##### TxDefaultProfile

Default schedules for new transactions MAY be used to impose charging
policies. An example could be a policy that prevents charging during the
day. For schedules of this purpose, ChargingProfilePurpose SHALL be set
to

*If TxDefaultProfile is set to ConnectorId 0, the TxDefaultProfile is
applicable to all Connectors.*

*If ConnectorId is set >0, it only applies to that specific connector.*

*In the event a TxDefaultProfile for connector 0 is installed, and the
Central System sends a new profile with ConnectorId >0, the
TxDefaultProfile SHALL be replaced only for that specific connector.*

##### TxProfile

If a transaction-specific profile with purpose TxProfile is present, it
SHALL overrule the default charging profile with purpose
[TxDefaultProfile](#txdefaultprofile) for the duration of the current
transaction only. After the transaction is stopped, the profile SHOULD
be deleted. If there is no transaction active on the connector specified
in a charging profile of type TxProfile, then the Charge Point SHALL
discard it and return an error status in
[SetChargingProfile.conf](#644-setchargingprofileconf).

#### 3.13.2. Stacking charging profiles

It is allowed to stack charging profiles of the same charging profile
purpose in order to describe complex calendars. For example, one can
define a charging profile of purpose [TxDefaultProfile](#txdefaultprofile)
with a duration and recurrence of one week that allows full power or
current charging on weekdays from 23:00h to 06:00h and from 00:00h to
24:00h in weekends and reduced power or current charging at other times.
On top of that, one can define other [TxDefaultProfiles](#txdefaultprofile)
that define exception to this rule, for example for holidays.

Precedence of charging profiles is determined by the value of their
StackLevel parameter. At any point in time the prevailing charging
rofile SHALL be the charging profile with the highest stackLevel among
the profiles that are valid at that point in time, as determined by
their validFrom and validTo parameters.

To avoid conflicts, the existence of multiple Charging Profiles with the
same stackLevel and Purposes in a Charge Point is not allowed. Whenever
a Charge Point receives a Charging Profile with a stackLevel and Purpose
that already exists in the Charge Point, the Charge Point SHALL replace
the existing profile.

> In the case an updated charging profile (with the same stackLevel and
> purpose) is sent with a validFrom dateTime in the future, the Charge
> Point SHALL replace the installed profile and SHALL revert to default
> behavior until validFrom is reached. It is RECOMMENDED to provide a
> start time in the past to prevent gaps.

> If you use Stacking without a duration, on the highest stack level,
> the Charge Point will never fall back to a lower stack level profile.

### 3.14. Time zones

The final schedule constraints that apply to a transaction are determined
by merging the profiles with purposes ChargePointMaxProfile with the
profile TxProfile or the [TxDefaultProfile](#txdefaultprofile) in case
no profile of purpose TxProfile is provided. TxProfile SHALL only be set
at Charge Point ConnectorId >0.

#### 3.13.3. Combining charging profile purposes

The Composite Schedule that will guide the charging level is a
combination of the prevailing Charging Profiles of the different
chargingProfilePurposes.

This Composite Schedule is calculated by taking the minimum value for
each time interval. Note that time intervals do not have to be of fixed
length, nor do they have to be the same for every charging profile
purpose. This means that a resulting Composite Schedule MAY contain
intervals of different lengths.

At any point in time, the available power or current in the Composite
Schedule, which is the result of merging the schedules of charging
profiles ChargePointMaxProfile and TxDefaultProfile (or TxProfile),
SHALL be less than or equal to lowest value of available power or
current in any of the merged schedules.

In the case the Charge Point is equipped with more than one Connector,
the limit value of ChargePointMaxProfile is the limit for all connectors
combined. The combined energy flow of all connectors SHALL NOT be greater
then the limit set by ChargePointMaxProfile.

### 3.15. Time notations

### 3.16. Metering Data

## 4. Operations Initiated by Charge Point

### 4.1. Authorize

### 4.2. Boot Notification

### 4.3. Data Transfer

### 4.4. Diagnostics Status Notification

### 4.5. Firmware Status Notification

### 4.6. Heartbeat

### 4.7. Meter Values

### 4.8. Start Transaction

### 4.9. Status Notification

### 4.10. Stop Transaction

## 5. Operations Initiated by Central System

### 5.1. Cancel Reservation

### 5.2. Change Availability

### 5.3. Change Configuration

### 5.4. Clear Cache

### 5.5. Clear Charging Profile

### 5.6. Data Transfer

### 5.7. Get Composite Schedule

### 5.8. Get Configuration

### 5.9. Get Diagnostics

### 5.10. Get Local List Version

### 5.11. Remote Start Transaction

### 5.12. Remote Stop Transaction

### 5.13. Reserve Now

### 5.14. Reset

### 5.15. Send Local List

### 5.17. Trigger Message

### 5.18. Unlock Connector

### 5.19. Update Firmware

## 6. Messages

### 6.1. Authorize.req

### 6.2. Authorize.conf

### 6.3. BootNotification.req

### 6.4. BootNotification.conf

### 6.5. CancelReservation.req

### 6.6. CancelReservation.conf

### 6.7. ChangeAvailability.req

### 6.8. ChangeAvailability.conf

### 6.9. ChangeConfiguration.req

### 6.10. ChangeConfiguration.conf

### 6.11. ClearCache.req

### 6.12. ClearCache.conf

### 6.13. ClearChargingProfile.req

### 6.14. ClearChargingProfile.conf

### 6.15. DataTransfer.req

### 6.16. DataTransfer.conf

### 6.17. DiagnosticsStatusNotification.req

### 6.18. DiagnosticsStatusNotification.conf

### 6.19. FirmwareStatusNotification.req

### 6.20. FirmwareStatusNotification.conf

### 6.21. GetCompositeSchedule.req

### 6.22. GetCompositeSchedule.conf

### 6.23. GetConfiguration.req

### 6.24. GetConfiguration.conf

### 6.25. GetDiagnostics.req

### 6.26. GetDiagnostics.conf

### 6.27. GetLocalListVersion.req

### 6.28. GetLocalListVersion.conf

### 6.29. Heartbeat.req

### 6.30. Heartbeat.conf

### 6.31. MeterValues.req

### 6.32. MeterValues.conf

### 6.33. RemoteStartTransaction.req

### 6.34. RemoteStartTransaction.conf

### 6.35. RemoteStopTransaction.req

### 6.36. RemoteStopTransaction.conf

### 6.37. ReserveNow.req

### 6.38. ReserveNow.conf

### 6.39. Reset.req

### 6.40. Reset.conf

### 6.41. SendLocalList.req

### 6.42. SendLocalList.conf

### 6.43. SetChargingProfile.req

### 6.44. SetChargingProfile.conf

### 6.45. StartTransaction.req

### 6.46. StartTransaction.conf

### 6.47. StatusNotification.req

### 6.49. StopTransaction.req

### 6.50. StopTransaction.conf

### 6.51. TriggerMessage.req

### 6.52. TriggerMessage.conf

### 6.53. UnlockConnector.req

### 6.54. UnlockConnector.conf

### 6.55. UpdateFirmware.req

### 6.56. UpdateFirmware.conf

## 7. Types

### 7.1. AuthorizationData

### 7.2. AuthorizationStatus

### 7.3. AvailabilityStatus

### 7.4. AvailabilityType

### 7.5. CancelReservationStatus

### 7.6. ChargePointErrorCode

### 7.7. ChargePointStatus

### 7.8. ChargingProfile

### 7.9. ChargingProfileKindType

### 7.10. ChargingProfilePurposeType

### 7.11. ChargingProfileStatus

### 7.12. ChargingRateUnitType

### 7.13. ChargingSchedule

### 7.14. ChargingSchedulePeriod

### 7.15. CiString20Type

### 7.16. CiString25Type

### 7.17. CiString50Type

### 7.18. CiString255Type

### 7.19. CiString500Type

### 7.20. ClearCacheStatus

### 7.21. ClearChargingProfileStatus

### 7.22. ConfigurationStatus

### 7.23. DataTransferStatus

### 7.24. DiagnosticsStatus

### 7.25. FirmwareStatus

### 7.26. GetCompositeScheduleStatus

### 7.27. IdTagInfo

### 7.28. IdToken

### 7.29. KeyValue

### 7.30. Location

### 7.31. Measurand

### 7.32. MessageTrigger

### 7.33. MeterValue

### 7.34. Phase

### 7.35. ReadingContext

### 7.36. Reason

### 7.37. RecurrencyKindType

### 7.38. RegistrationStatus

### 7.39. RemoteStartStopStatus

### 7.40. ReservationStatus

### 7.41. ResetStatus

### 7.42. ResetType

### 7.44. TriggerMessageStatus

### 7.45. UnitOfMeasure

### 7.46. UnlockStatus

### 7.47. UpdateStatus

### 7.48. UpdateType

### 7.49. ValueFormat

## 8. Firmware and Diagnostics File Transfer

### 8.1. Download Firmware

### 8.2. Upload Diagnostics

## 9. Standard Configuration Key Names & Values

### 9.1. Core Profile

#### 9.1.1. AllowOfflineTxForUnknownId

#### 9.1.2. AuthorizationCacheEnabled

#### 9.1.12. LocalAuthorizeOffline

#### 9.1.13. LocalPreAuthorize

#### 9.1.14. MaxEnergyOnInvalidId

#### 9.1.24. StopTransactionOnInvalidId

#### 9.1.29. SupportedFeatureProfiles

### 9.2. Local Auth List Management Profile

#### 9.2.1. LocalAuthListEnabled

#### 9.2.2. LocalAuthListMaxLength

### 9.3. Reservation Profile

### 9.4. Smart Charging Profile

### Appendix A: New in OCPP 1.6

### A.1. Updated/New Messages
