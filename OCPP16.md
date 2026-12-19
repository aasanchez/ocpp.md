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
      - [3.13.2. Stacking charging profiles](#3132-stacking-charging-profiles)
      - [3.13.3. Combining charging profile purposes](#3133-combining-charging-profile-purposes)
      - [3.13.4. Smart Charging Use Cases](#3134-smart-charging-use-cases)
      - [3.13.5. Discovery of Charge Point Capabilities](#3135-discovery-of-charge-point-capabilities)
      - [3.13.6. Offline behavior of smart charging](#3136-offline-behavior-of-smart-charging)
      - [3.13.7. Example data structure for smart charging](#3137-example-data-structure-for-smart-charging)
    - [3.14. Time zones](#314-time-zones)
    - [3.15. Time notations](#315-time-notations)
    - [3.16. Metering Data](#316-metering-data)
      - [3.16.1. Charging Session Meter Values](#3161-charging-session-meter-values)
      - [3.16.2. Clock-Aligned Meter Values](#3162-clock-aligned-meter-values)
      - [3.16.3. Multiple Locations/Phases](#3163-multiple-locationsphases)
      - [3.16.4. Unsupported measurands](#3164-unsupported-measurands)
      - [3.16.5. No metering data in a Stop Transaction](#3165-no-metering-data-in-a-stop-transaction)
  - [4. Operations Initiated by Charge Point](#4-operations-initiated-by-charge-point)
    - [4.1. Authorize](#41-authorize)
    - [4.2. Boot Notification](#42-boot-notification)
      - [4.2.1. Transactions before being accepted by a Central System](#421-transactions-before-being-accepted-by-a-central-system)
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
    - [5.16. Set Charging Profile](#516-set-charging-profile)
      - [5.16.1. Setting a charging profile at start of transaction](#5161-setting-a-charging-profile-at-start-of-transaction)
      - [5.16.2. Setting a charge profile in a RemoteStartTransaction request](#5162-setting-a-charge-profile-in-a-remotestarttransaction-request)
      - [5.16.3. Setting a charging profile during a transaction.](#5163-setting-a-charging-profile-during-a-transaction)
      - [5.16.4. Setting a charging profile outside of a transaction](#5164-setting-a-charging-profile-outside-of-a-transaction)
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
    - [6.48. StatusNotification.conf](#648-statusnotificationconf)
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
    - [7.43. SampledValue](#743-sampledvalue)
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
      - [9.1.3. AuthorizeRemoteTxRequests](#913-authorizeremotetxrequests)
      - [9.1.4. BlinkRepeat](#914-blinkrepeat)
      - [9.1.5. ClockAlignedDataInterval](#915-clockaligneddatainterval)
      - [9.1.6. ConnectionTimeOut](#916-connectiontimeout)
      - [9.1.7. ConnectorPhaseRotation](#917-connectorphaserotation)
      - [9.1.8. ConnectorPhaseRotationMaxLength](#918-connectorphaserotationmaxlength)
      - [9.1.9. GetConfigurationMaxKeys](#919-getconfigurationmaxkeys)
      - [9.1.10. HeartbeatInterval](#9110-heartbeatinterval)
      - [9.1.11. LightIntensity](#9111-lightintensity)
      - [9.1.12. LocalAuthorizeOffline](#9112-localauthorizeoffline)
      - [9.1.13. LocalPreAuthorize](#9113-localpreauthorize)
      - [9.1.14. MaxEnergyOnInvalidId](#9114-maxenergyoninvalidid)
      - [9.1.15. MeterValuesAlignedData](#9115-metervaluesaligneddata)
      - [9.1.16. MeterValuesAlignedDataMaxLength](#9116-metervaluesaligneddatamaxlength)
      - [9.1.17. MeterValuesSampledData](#9117-metervaluessampleddata)
      - [9.1.18. MeterValuesSampledDataMaxLength](#9118-metervaluessampleddatamaxlength)
      - [9.1.19. MeterValueSampleInterval](#9119-metervaluesampleinterval)
      - [9.1.20. MinimumStatusDuration](#9120-minimumstatusduration)
      - [9.1.21. NumberOfConnectors](#9121-numberofconnectors)
      - [9.1.22. ResetRetries](#9122-resetretries)
      - [9.1.23. StopTransactionOnEVSideDisconnect](#9123-stoptransactiononevsidedisconnect)
      - [9.1.24. StopTransactionOnInvalidId](#9124-stoptransactiononinvalidid)
      - [9.1.25. StopTxnAlignedData](#9125-stoptxnaligneddata)
      - [9.1.26. StopTxnAlignedDataMaxLength](#9126-stoptxnaligneddatamaxlength)
      - [9.1.27. StopTxnSampledData](#9127-stoptxnsampleddata)
      - [9.1.28. StopTxnSampledDataMaxLength](#9128-stoptxnsampleddatamaxlength)
      - [9.1.29. SupportedFeatureProfiles](#9129-supportedfeatureprofiles)
      - [9.1.30. SupportedFeatureProfilesMaxLength](#9130-supportedfeatureprofilesmaxlength)
      - [9.1.31. TransactionMessageAttempts](#9131-transactionmessageattempts)
      - [9.1.32. TransactionMessageRetryInterval](#9132-transactionmessageretryinterval)
      - [9.1.33. UnlockConnectorOnEVSideDisconnect](#9133-unlockconnectoronevsidedisconnect)
      - [9.1.34. WebSocketPingInterval](#9134-websocketpinginterval)
    - [9.2. Local Auth List Management Profile](#92-local-auth-list-management-profile)
      - [9.2.1. LocalAuthListEnabled](#921-localauthlistenabled)
      - [9.2.2. LocalAuthListMaxLength](#922-localauthlistmaxlength)
      - [9.2.3. SendLocalListMaxLength](#923-sendlocallistmaxlength)
    - [9.3. Reservation Profile](#93-reservation-profile)
      - [9.3.1. ReserveConnectorZeroSupported](#931-reserveconnectorzerosupported)
    - [9.4. Smart Charging Profile](#94-smart-charging-profile)
      - [9.4.1. ChargeProfileMaxStackLevel](#941-chargeprofilemaxstacklevel)
      - [9.4.2. ChargingScheduleAllowedChargingRateUnit](#942-chargingscheduleallowedchargingrateunit)
      - [9.4.3. ChargingScheduleMaxPeriods](#943-chargingschedulemaxperiods)
      - [9.4.4. ConnectorSwitch3to1PhaseSupported](#944-connectorswitch3to1phasesupported)
      - [9.4.5. MaxChargingProfilesInstalled](#945-maxchargingprofilesinstalled)
  - [Appendix A: New in OCPP 1.6](#appendix-a-new-in-ocpp-16)
    - [A.1. Updated/New Messages:](#a1-updatednew-messages)
- [Open Charge Point Protocol JSON 1.6, OCPP-J 1.6 Specification](#open-charge-point-protocol-json-16-ocpp-j-16-specification)
  - [Version History](#version-history-1)
  - [1. Introduction](#1-introduction)
    - [1.1. Purpose of this document](#11-purpose-of-this-document)
    - [1.2. Intended audience](#12-intended-audience)
    - [1.3. OCPP-S and OCPP-J](#13-ocpp-s-and-ocpp-j)
    - [1.4. Conventions](#14-conventions)
    - [1.5. Definitions \& Abbreviations](#15-definitions--abbreviations)
    - [1.6. References](#16-references)
  - [2. Benefits \& Issues](#2-benefits--issues)
  - [3. Connection](#3-connection)
    - [3.1. Client request](#31-client-request)
      - [3.1.1. The connection URL](#311-the-connection-url)
      - [3.1.2. OCPP version](#312-ocpp-version)
      - [3.1.3. Example of an opening HTTP request](#313-example-of-an-opening-http-request)
    - [3.2. Server response](#32-server-response)
    - [3.3. More information](#33-more-information)
  - [4. RPC framework](#4-rpc-framework)
    - [4.1. Introduction](#41-introduction)
      - [4.1.1. Synchronicity](#411-synchronicity)
      - [4.1.2. Character encoding](#412-character-encoding)
      - [4.1.3. The message type](#413-the-message-type)
      - [4.1.4. The message ID](#414-the-message-id)
    - [4.2. Message structures for different message types](#42-message-structures-for-different-message-types)
      - [4.2.1. Call](#421-call)
      - [4.2.2. CallResult](#422-callresult)
      - [4.2.3. CallError](#423-callerror)
  - [5. Connection](#5-connection)
    - [5.1. Compression](#51-compression)
    - [5.2. Data integrity](#52-data-integrity)
    - [5.3. WebSocket Ping in relation to OCPP Heartbeat](#53-websocket-ping-in-relation-to-ocpp-heartbeat)
    - [5.4. Reconnecting](#54-reconnecting)
    - [5.5. Network node hierarchy](#55-network-node-hierarchy)
  - [6. Security](#6-security)
    - [6.1. Network-level security](#61-network-level-security)
    - [6.2. OCPP-J over TLS](#62-ocpp-j-over-tls)
      - [6.2.1. Encryption](#621-encryption)
      - [6.2.2. Charge point authentication](#622-charge-point-authentication)
      - [6.2.3. What it does and does not secure](#623-what-it-does-and-does-not-secure)
      - [6.2.4. Applicability to OCPP-S](#624-applicability-to-ocpp-s)
  - [7. Configuration](#7-configuration)
- [Improved security for OCPP 1.6-J](#improved-security-for-ocpp-16-j)
  - [Version History](#version-history-2)
  - [1. Scope](#1-scope-1)
    - [1.1. Edition 4](#11-edition-4)
    - [1.2. Security Objectives](#12-security-objectives)
    - [1.3. Design Considerations](#13-design-considerations)
    - [1.4. OCPP-J Only](#14-ocpp-j-only)
    - [1.5. General documentation remarks](#15-general-documentation-remarks)
    - [1.6. Conventions](#16-conventions)
    - [1.7. References](#17-references)
  - [2. Secure connection setup](#2-secure-connection-setup)
    - [2.1. Security Profiles](#21-security-profiles)
    - [2.2. Generic Security Profile requirements](#22-generic-security-profile-requirements)
    - [2.3. Unsecured Transport with Basic Authentication Profile - 1](#23-unsecured-transport-with-basic-authentication-profile---1)
      - [2.3.1. Unsecured Transport with Basic Authentication Profile - Requirements](#231-unsecured-transport-with-basic-authentication-profile---requirements)
    - [2.4. TLS with Basic Authentication Profile - 2](#24-tls-with-basic-authentication-profile---2)
      - [2.4.1. TLS with Basic Authentication Profile - Requirements](#241-tls-with-basic-authentication-profile---requirements)
    - [2.5. TLS with Client Side Certificates Profile - 3](#25-tls-with-client-side-certificates-profile---3)
      - [2.5.1. TLS with Client Side Certificates Profile - Requirements](#251-tls-with-client-side-certificates-profile---requirements)
    - [2.6. Keys used in OCPP](#26-keys-used-in-ocpp)
      - [2.6.1. Certificate Properties](#261-certificate-properties)
      - [2.6.2. Certificate Hierarchy](#262-certificate-hierarchy)
      - [2.6.3. Certificate Revocation](#263-certificate-revocation)
      - [2.6.4. Installation during manufacturing or installation.](#264-installation-during-manufacturing-or-installation)
    - [A01 - Update Charge Point Password for HTTP Basic Authentication](#a01---update-charge-point-password-for-http-basic-authentication)
      - [A01 - Update Charge Point Password for HTTP Basic Authentication - Requirements](#a01---update-charge-point-password-for-http-basic-authentication---requirements)
    - [A02 - Update Charge Point Certificate by request of Central System](#a02---update-charge-point-certificate-by-request-of-central-system)
      - [A02 - Update Charge Point Certificate by request of Central System - Requirements](#a02---update-charge-point-certificate-by-request-of-central-system---requirements)
    - [A03 - Update Charge Point Certificate initiated by the Charge Point](#a03---update-charge-point-certificate-initiated-by-the-charge-point)
      - [A03 - Update Charge Point Certificate initiated by the Charge Point - Requirements](#a03---update-charge-point-certificate-initiated-by-the-charge-point---requirements)
    - [A05 - Upgrade Charge Point Security Profile](#a05---upgrade-charge-point-security-profile)
      - [A05 - Upgrade Charge Point Security Profile - Requirements](#a05---upgrade-charge-point-security-profile---requirements)
    - [M03 - Retrieve list of available certificates from a Charge Point](#m03---retrieve-list-of-available-certificates-from-a-charge-point)
      - [M03 - Retrieve list of available certificates from a Charge Point - Requirements](#m03---retrieve-list-of-available-certificates-from-a-charge-point---requirements)
    - [M04 - Delete a specific certificate from a Charge Point](#m04---delete-a-specific-certificate-from-a-charge-point)
      - [M04 - Delete a specific certificate from a Charge Point - Requirements](#m04---delete-a-specific-certificate-from-a-charge-point---requirements)
    - [M05 - Install CA certificate in a Charge Point](#m05---install-ca-certificate-in-a-charge-point)
      - [M05 - Install CA certificate in a Charge Point - Requirements](#m05---install-ca-certificate-in-a-charge-point---requirements)
  - [3. Security events/logging](#3-security-eventslogging)
    - [A04 - Security Event Notification](#a04---security-event-notification)
      - [A04 - Security Event Notification - Requirements](#a04---security-event-notification---requirements)
    - [N01 - Retrieve Log Information](#n01---retrieve-log-information)
      - [N01 - Retrieve Log Information - Requirements](#n01---retrieve-log-information---requirements)
  - [4. Secure firmware update](#4-secure-firmware-update)
    - [L01 - Secure Firmware Update](#l01---secure-firmware-update)
      - [L01 - Secure Firmware Update - Requirements](#l01---secure-firmware-update---requirements)
  - [5. Messages](#5-messages)
    - [5.1. CertificateSigned.req](#51-certificatesignedreq)
    - [5.2. CertificateSigned.conf](#52-certificatesignedconf)
    - [5.3. DeleteCertificate.req](#53-deletecertificatereq)
    - [5.4. DeleteCertificate.conf](#54-deletecertificateconf)
    - [5.5. ExtendedTriggerMessage.req](#55-extendedtriggermessagereq)
    - [5.6. ExtendedTriggerMessage.conf](#56-extendedtriggermessageconf)
    - [5.7. GetInstalledCertificateIds.req](#57-getinstalledcertificateidsreq)
    - [5.8. GetInstalledCertificateIds.conf](#58-getinstalledcertificateidsconf)
    - [5.9. GetLog.req](#59-getlogreq)
    - [5.10. GetLog.conf](#510-getlogconf)
    - [5.11. InstallCertificate.req](#511-installcertificatereq)
    - [5.12. InstallCertificate.conf](#512-installcertificateconf)
    - [5.13. LogStatusNotification.req](#513-logstatusnotificationreq)
    - [5.14. LogStatusNotification.conf](#514-logstatusnotificationconf)
    - [5.15. SecurityEventNotification.req](#515-securityeventnotificationreq)
    - [5.16. SecurityEventNotification.conf](#516-securityeventnotificationconf)
    - [5.17. SignCertificate.req](#517-signcertificatereq)
    - [5.18. SignCertificate.conf](#518-signcertificateconf)
    - [5.19. SignedFirmwareStatusNotification.req](#519-signedfirmwarestatusnotificationreq)
    - [5.20. SignedFirmwareStatusNotification.conf](#520-signedfirmwarestatusnotificationconf)
    - [5.21. SignedUpdateFirmware.req](#521-signedupdatefirmwarereq)
    - [5.22. SignedUpdateFirmware.conf](#522-signedupdatefirmwareconf)
  - [6. Datatypes](#6-datatypes)
    - [6.1. CertificateHashDataType](#61-certificatehashdatatype)
    - [6.2. CertificateSignedStatusEnumType](#62-certificatesignedstatusenumtype)
    - [6.3. CertificateStatusEnumType](#63-certificatestatusenumtype)
    - [6.4. CertificateUseEnumType](#64-certificateuseenumtype)
    - [6.5. CiString40Type](#65-cistring40type)
    - [6.6. CiString128Type](#66-cistring128type)
    - [6.7. DeleteCertificateStatusEnumType](#67-deletecertificatestatusenumtype)
    - [6.8. FirmwareStatusEnumType](#68-firmwarestatusenumtype)
    - [6.9. FirmwareType](#69-firmwaretype)
    - [6.10. GenericStatusEnumType](#610-genericstatusenumtype)
    - [6.11. GetInstalledCertificateStatusEnumType](#611-getinstalledcertificatestatusenumtype)
    - [6.12. HashAlgorithmEnumType](#612-hashalgorithmenumtype)
    - [6.13. LogEnumType](#613-logenumtype)
    - [6.14. LogParametersType](#614-logparameterstype)
    - [6.15. LogStatusEnumType](#615-logstatusenumtype)
    - [6.16. MessageTriggerEnumType](#616-messagetriggerenumtype)
    - [6.17. TriggerMessageStatusEnumType](#617-triggermessagestatusenumtype)
    - [6.18. UpdateFirmwareStatusEnumType](#618-updatefirmwarestatusenumtype)
    - [6.19. UploadLogStatusEnumType](#619-uploadlogstatusenumtype)
  - [7. Configuration Keys](#7-configuration-keys)
    - [7.1. AdditionalRootCertificateCheck](#71-additionalrootcertificatecheck)
    - [7.2. AuthorizationKey](#72-authorizationkey)
    - [7.3. CertificateSignedMaxChainSize](#73-certificatesignedmaxchainsize)
    - [7.4. CertificateStoreMaxLength](#74-certificatestoremaxlength)
    - [7.5. CpoName](#75-cponame)
    - [7.6. SecurityProfile](#76-securityprofile)
    - [7.7. AllowCentralSystemTLSWildcards](#77-allowcentralsystemtlswildcards)
    - [7.8. AllowSecurityProfileDowngrade](#78-allowsecurityprofiledowngrade)
    - [7.9. CertSigningWaitMinimum](#79-certsigningwaitminimum)
    - [7.10. CertSigningRepeatTimes](#710-certsigningrepeattimes)
  - [8. Security Events](#8-security-events)
  - [9. Changelog Edition 2](#9-changelog-edition-2)
  - [10. Changelog Edition 3](#10-changelog-edition-3)
  - [11. Changelog Edition 4](#11-changelog-edition-4)

Copyright © 2010 – 2017 Open Charge Alliance. All rights reserved.

This document is made available under the *Creative Commons Attribution-NoDerivatives 4.0 International Public License*
(<https://creativecommons.org/licenses/by-nd/4.0/legalcode>).

> **About the errata notes.** This document is a Markdown copy of OCPP 1.6 Edition 2. The Edition 2 text is not
> changed. Edition 2 already contains the errata up to errata sheet v3.0. The corrections that the *OCPP 1.6 Errata
> sheet v4.0* (2019-10-23, `spec.d/ocpp-1.6-errata-sheet.pdf`) adds are shown as notes next to the text they correct.
> Each note starts with "Errata v4.0, item" and the item number in the errata sheet. Where a note applies, the errata
> text replaces or adds to the Edition 2 text.

## Version History

| Version       | Date       | Author                                                                                                                                                                       | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
|---------------|------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| 1.6 edition 2 | 2017-09-28 | Robert de Leeuw *IHomer*, Brendan McMahon *ESB ecars*, Klaas van Zuuren *ElaadNL*                                                                                            | OCPP 1.6 edition 2 Final release. Contains all of the known erratas (including v3.0) and improved styling.                                                                                                                                                                                                                                                                                                                                                                |
| 1.6           | 2015-10-08 | Robert de Leeuw *IHomer*, Reinier Lamers *The New Motion*, Brendan McMahon *ESB ecars*, Lambert Muhlenberg *Alfen*, Patrick Rademakers *IHomer*, Sergiu Tcaciuc *smartlab*, Klaas van Zuuren *ElaadNL* | 1.6 Final Release. For changes relative to 1.5, see appendix [New in OCPP 1.6](#appendix-a-new-in-ocpp-16)                                                                                                                                                                                                                                                                                                                                                           |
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

| Definition                  | Explanation                                                                                                                                                                                                                                                                                                                                                                                                    |
|-----------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Central System              | Charge Point Management System: the central system that manages Charge Points and has the information for authorizing users for using its Charge Points.                                                                                                                                                                                                                                                       |
| CiString                    | Case Insensitive String. Only printable ASCII allowed.                                                                                                                                                                                                                                                                                                                                                         |
| Charge Point                | The Charge Point is the physical system where an electric vehicle can be charged. A Charge Point has one or more connectors.                                                                                                                                                                                                                                                                                   |
| Charging Profile            | Generic Charging Profile, used for different types of Profiles. Contains information about the Profile and holds the [Charging Schedule](#713-chargingschedule). In future versions of OCPP it might hold more than 1 [Charging Schedule](#713-chargingschedule).                                                                                                                                              |
| Charging Schedule           | Part of a Charging Profile. Defines a block of charging Power or Current limits. Can contain a start time and length.                                                                                                                                                                                                                                                                                          |
| Charging Session            | A Charging Session is started when first interaction with user or EV occurs. This can be a card swipe, remote start of transaction, connection of cable and/or EV, parking bay occupancy detector, etc.                                                                                                                                                                                                        |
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
| Transaction                 | The part of the charging process that starts when all relevant preconditions (e.g. authorization, plug inserted) are met, and ends at the moment when the Charge Point irrevocably leaves this state.                                                                                                                                                                                                          |
| String                      | Case Sensitive String. Only printable ASCII allowed. All strings in messages and enumerations are case sensitive, unless explicitly stated otherwise.                                                                                                                                                                                                                                                          |

### 2.3. Abbreviations

| Definition | Description                                                                  |
|------------|------------------------------------------------------------------------------|
| CSL        | Comma Separated List                                                         |
| CPO        | Charge Point Operator                                                        |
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
| IEC61851-1 | "IEC 61851-1 2010: Electric vehicle conductive charging system - Part 1: General requirements" <https://webstore.iec.ch/publication/6029> |
| OCPP1.5    | "OCPP 1.5: Open Charge Proint Protocol 1.5" <http://www.openchargealliance.org/downloads/>                                |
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
[Operations Initiated by Charge Point](#4-operations-initiated-by-charge-point) and [Operations Initiated by Central
System](#5-operations-initiated-by-central-system)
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

| Profile name               | Description                                                                                                                      |
|----------------------------|----------------------------------------------------------------------------------------------------------------------------------|
| Core                       | Basic Charge Point functionality comparable with OCPP 1.5 **OCPP1.5** without support for firmware updates, local authorization list management and reservations. |
| Firmware Management        | Support for firmware update management and diagnostic log file download.                                                         |
| Local Auth List Management | Features to manage the local authorization list in Charge Points.                                                                |
| Reservation                | Support for reservation of a Charge Point.                                                                                       |
| Smart Charging             | Support for basic Smart Charging, for instance using control pilot.                                                              |
| Remote Trigger             | Support for remote triggering of Charge Point initiated messages                                                                 |

These profiles can be used by a customer to determine if a OCPP 1.6 product has the required functionality for their
business case. Compliance testing will test per profile if a product is compliant with the OCPP 1.6 specification.

Implementation of the Core profile is required. Other profiles are optional.

When the profiles **Core**, **Firmware Management**, **Local Auth List Management** and **Reservation** are implemented,
all functions originating from **OCPP1.5** are covered.

The grouping of all messages in their profiles can be found in the table below.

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
| [FirmwareStatusNotification](#619-firmwarestatusnotificationreq)           |      |          X          |                            |                |             |                |
| [UpdateFirmware](#655-updatefirmwarereq)                               |      |          X          |                            |                |             |                |
| [GetLocalListVersion](#627-getlocallistversionreq)                 |      |                     |             X              |                |             |                |
| [SendLocalList](#641-sendlocallistreq)                                 |      |                     |             X              |                |             |                |
| [CancelReservation](#65-cancelreservationreq)                          |      |                     |                            |       X        |             |                |
| [ReserveNow](#637-reservenowreq)                                       |      |                     |                            |       X        |             |                |
| [ClearChargingProfile](#613-clearchargingprofilereq)                   |      |                     |                            |                |      X      |                |
| [GetCompositeSchedule](#621-getcompositeschedulereq)                   |      |                     |                            |                |      X      |                |
| [SetChargingProfile](#643-setchargingprofilereq)                       |      |                     |                            |                |      X      |                |
| [TriggerMessage](#651-triggermessagereq)                               |      |                     |                            |                |             |       X        |

> **Errata v4.0, item 3.2: Feature Profiles should be normative**
>
> The table with messages per feature profiles the columns have been mixed in edition 2.
>
> | Old text | New text |
> |---|---|
> | REMOTE TRIGGER | RESERVATION |
> | RESERVATION | SMART CHARGING |
> | SMART CHARGING | REMOTE TRIGGER |

The support for the specific feature profiles is reported by the
[SupportedFeatureProfiles](#9129-supportedfeatureprofiles)
configuration key.

### 3.4. General views of operation

This section is informative.

The following figures describe the general views of the operations between Charge Point and Central System for two
cases:

1. a Charge Point requesting authentication of a card and sending charge transaction status,
1. Central System requesting a Charge Point to update its firmware.

The arrow labels in the following figures indicate the PDUs exchanged during the invocations of the operations.

These PDUs are defined in detail in the [Messages](#6-messages) section.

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
    CS->>CP: UpdateFirmware.req(location, retrieveDate, [retries], [retryInterval])
    activate CS
    CP-->>CS: UpdateFirmware.conf()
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

A Charge Point MAY support the (automatic) authorization of any presented identifier when *offline*, to avoid refusal
of charging to bona-fide users that cannot be explicitly authorized by Local Authorization List/Authorization Cache
entries. This functionality is explained in more detail in [Unknown Offline
Authorization](#354-unknown-offline-authorization).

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

> **Errata v4.0, item 3.4: Missing requirement, cache persists reset**
>
> *Old text:* Cache values SHOULD be stored in non-volatile memory, and SHOULD be persisted across reboots and power
> outages.
>
> *New text:* Cache values SHOULD be stored in non-volatile memory, and SHOULD be persisted across reboots , resets and
> power outages.

Operation of the Authorization Cache, when present, is reported (and controlled, where possible) by the
[`AuthorizationCacheEnabled`](#912-authorizationcacheenabled) configuration key.

#### 3.5.2. Local Authorization List

The Local Authorization List is a list of identifiers that can be synchronized with the Central System.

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
possible number of Local Authorization List elements in a Charge Point

The Charge Point indicates whether the Local Authorization List is supported by the presence or absence of the
`LocalAuthListManagement` element in the value of the [SupportedFeatureProfiles](#9129-supportedfeatureprofiles)
configuration key. Whether the Local Authorization List is enabled is reported and controlled by the
[LocalAuthListEnabled](#921-localauthlistenabled) configuration key.

The Central System can synchronize this list by either (1) sending a complete list of identifiers to replace the Local
Authorization List or (2) by sending a list of changes (add, update, delete) to apply to the Local Authorization List.
The operations to support this are [Get Local List Version](#510-get-local-list-version) and
[Send Local List](#515-send-local-list).

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: SendLocalList.req(listVersion: 234, updateType: Full, [localAuthorizationList])
    activate CS
    CP-->>CS: SendLocalList.conf(status: Accepted)
    deactivate CS
```

> *Figure 3. Sequence Diagram: Example of a full local authorization list update*

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: GetLocalListVersion.req()
    activate CS
    CP-->>CS: GetLocalListVersion.conf(listVersion: 234)
    deactivate CS

    CS->>CP: SendLocalList.req(listVersion: 239, updateType: Differential, [AuthorisationData])
    activate CS
    CP-->>CS: SendLocalList.conf(status: Accepted)
    deactivate CS
```

> *Figure 4. Sequence Diagram: Example of a differential local authorization list update*

The Charge Point SHALL NOT modify the contents of the Authorization List by any other means than upon a the receipt of a
SendLocalList PDU from the Central System.

> Conflicts between the local authorization list and the validity reported in, for instance, a
> [StartTransaction.conf](#646-starttransactionconf) message might occur. When this happens the Charge Point SHALL
> inform the Central System by sending a [StatusNotification](#49-status-notification) with ConnectorId set to 0, and
> ErrorCode set to 'LocalListConflict'.

#### 3.5.3. Relation between Authorization Cache and Local Authorization List

The Authorization Cache and Local Authorization List are distinct logical data structures. Identifiers known in the
Local Authorization List SHALL NOT be added to the Authorization Cache.

Where both Authorization Cache and Local Authorization List are supported, a Charge Point SHALL treat Local
Authorization List entries as having priority over Authorization Cache entries for the same identifiers.

#### 3.5.4. Unknown Offline Authorization

When *offline*, a Charge Point MAY allow automatic authorization of any "unknown" identifiers that cannot be explicitly
authorized by Local Authorization List or Authorization Cache entries. Identifiers that are present in a Local
Authorization List that have a status other than "Accepted" (Invalid, Blocked, Expired) MUST be rejected. Identifiers
that were valid but are apparently expired due to passage of time MUST also be rejected.

Operation of the Unknown Offline Authorization capability, when supported, is reported (and controlled, where possible)
by the [`AllowOfflineTxForUnknownId`](#911-allowofflinetxforunknownid) configuration key.

When connection to the Central Server is restored, the Charge Point SHALL send a
[Start Transaction](#48-start-transaction) request for any transaction that was authorized *offline*, as required by
[transaction-related message handling](#37-transaction-related-messages). When the authorization status in the
[StartTransaction.conf](#646-starttransactionconf) is not *Accepted*, and the transaction is still ongoing, the Charge
Point SHOULD:

- When [`StopTransactionOnInvalidId`](#9124-stoptransactiononinvalidid) is set to *true*: stop the transaction normally
  as stated in [Stop Transaction](#410-stop-transaction). The [Reason](#736-reason) field in the
  [Stop Transaction](#410-stop-transaction) request should be set to *DeAuthorized*. If the Charge Point has the
  possibility to lock the Charging Cable, it SHOULD keep the Charging Cable locked until the owner presents his
  identifier.
- When [`StopTransactionOnInvalidId`](#9124-stoptransactiononinvalidid) is set to *false*: only stop energy delivery to
  the vehicle.

> **Errata v4.0, item 3.5: For unlock cable after invalid id in StartTransaction.conf, same identifier should be used.**
>
> *Old text:* it SHOULD keep the Charging Cable locked until the owner presents his identifier.
>
> *New text:* it SHOULD keep the Charging Cable locked until the same identifier (or an identifier with the same
> ParentIdTag) is used to start the transaction (StartTransaction.req) is presented.

<!-- -->

> In the case of an invalid identifier, an operator MAY choose to charge the EV with a minimum amount of energy so the
> EV is able to drive away. This amount is controlled by the optional configuration key:
> [`MaxEnergyOnInvalidId`](#9114-maxenergyoninvalidid).

<!-- -->

> **Errata v4.0, item 3.17: Unclear how to handle: StartTransaction.conf with idTagInfo not Accepted.**
>
> The text from "When the authorization status in the StartTransaction.conf is not Accepted" up to and including the
> note about MaxEnergyOnInvalidId moves from this section to [4.8. Start Transaction](#48-start-transaction). See the
> errata note there.

### 3.6. Transaction in relation to Energy Transfer Period

This section is informative.

The **Energy Transfer Period** is a period of time during wich energy is transferred between the EV and the EVSE. There
MAY be multiple Energy Transfer Periods during a **Transaction**.

Multiple Energy Transfer Periods can be separated by either:

- An EVSE-initiated supense of transfer during which de EVSE does not offer energy transfer
- An EV-initiated suspense of transfer during which the EV remains electrically connected to the EVSE
- An EV-initiated suspense of transfer during which the EV is not electrically connected to the EVSE.

A Central System MAY deduce the start and end of an Energy Transfer Period from: the MeterValues that are sent during
the Transaction, the status notifications: Charging, SuspendedEV and/or SuspendedEVSE. etc. Central System
implementations need to take into account factors such as: Some EVs don't go to state SuspendedEV: they might continue
to trickle charge. Some Charge Point don't even have a electrical meter.

```mermaid
sequenceDiagram
    participant S as Session
    participant T as Transaction
    participant O as Energy Offer
    participant F as Energy Flow

    rect rgba(128, 128, 128, 0.08)
        Note over S: Charging Session
        activate S
        Note right of S: Charging Session is started when first interaction<br/>with user or EV occurs. This can be a<br/>card swipe, remote start of transaction,<br/>connection of cable and/or EV,<br/>parking bay occupancy detector, etc.
        rect rgba(128, 128, 128, 0.08)
            Note over T: Transaction
            activate T
            Note right of T: Transaction starts at the point that all<br/>conditions for charging are met, for<br/>instance, EV is connected to Charge Point<br/>and user has been authorized.
            rect rgba(128, 128, 128, 0.08)
                Note over O: EnergyOfferPeriod
                Note right of O: Energy Offer Period starts when<br/>the EVSE is ready and willing to<br/>supply energy.
                activate O
                rect rgba(128, 128, 128, 0.08)
                    Note over F: EnergyTransferPeriod
                    activate F
                    Note right of F: Energy is transferred.
                    deactivate F
                end
                Note right of O: During an EnergyOfferPeriod there may<br/>be periods the EV is not charging due to<br/>for instance, warm/full battery or EV<br/>internal smart charging.
                rect rgba(128, 128, 128, 0.08)
                    Note over F: EnergyTransferPeriod
                    activate F
                    Note right of F: Energy is transferred.
                    deactivate F
                end
                deactivate O
            end
            rect rgba(128, 128, 128, 0.08)
                Note over O: EnergyOfferSuspendPeriod
                Note right of T: During a transaction, there may be periods<br/>the EnergyOffer to EV is suspended by the<br/>EVSE, for instance due to Smart Charging<br/>or local balancing.
            end
            rect rgba(128, 128, 128, 0.08)
                Note over O: EnergyOfferPeriod
                activate O
                rect rgba(128, 128, 128, 0.08)
                    Note over F: EnergyTransferPeriod
                    activate F
                    Note right of F: Energy is transferred.
                    deactivate F
                end
                deactivate O
            end
            Note right of S: Transaction ends at the point where one of the<br/>preconditions for charging irrevocably becomes<br/>false, for instance when a user swipes to stop<br/>the transaction and the stop is authorized.
            deactivate T
        end
        deactivate S
        Note right of S: Session ends at the point that the station<br/>is available again. No cable plugged,<br/>parking bay free.
    end
```

> *Figure 5. OCPP Charging Session and transaction definition*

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
  ConnectorId 0 is reserved for the Charge Point main controller.

Example: A Charge Point with 3 connectors: All connectors MUST be
numbered with the IDs: 1, 2 and 3. It is advisable to number the
connectors of a Charge Point in a logical way: from left to right, top
to bottom incrementing.

### 3.9. ID Tokens

This section is normative.

In most cases, [IdToken](#728-idtoken) data acquired via local token
reader hardware is usually a (4 or 7 byte) UID value of a physical RFID
card, typically represented as 8/14 hexadecimal digit characters.

However, [IdTokens](#728-idtoken) sent to Charge Points by Central
Systems for remotely initiated charging sessions may commonly be (single
use) virtual transaction authorization codes, or virtual RFID tokens
that deliberately use a non-standard UID format to avoid possible
conflict with real UID values.

Also, [IdToken](#728-idtoken) data used as [ParentIds](#310-parent-idtag)
may often use a shared central account identifier for the ParentId,
instead of a UID of the first/master RFID card of an account.

Therefore, message data elements of the [IdToken](#728-idtoken) class
(including ParentId) MAY contain any data, subject to the constraints of
the data-type (CiString20Type), that is meaningful to a Central System
(e.g. for the purpose of identifying the initiator of charging activity),
and Charge Points MUST NOT make any presumptions as to the format or
content of such data (e.g. by assuming that it is a UID-like value that
must be hex characters only and/or an even number of digits).

> To promote interoperability, based on common practice to date in the case of IdToken data
> representing physical ISO 14443 compatible RFID card UIDs, it is RECOMMENDED that such
> UIDs be represented as hex representations of the UID bytes. According to ISO14443-3, byte 0
> should come first in the hex string.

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
group if their ParentId Tags match.

> Even though the ParentId has the same nominal data type
> ([IdToken](#728-idtoken)) as an idTag, the value of this element may
> not be in the common format of IdTokens and/or may
> not represent an actual valid [IdToken](#728-idtoken) (e.g. it may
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
are combined in a Charging Profile.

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
to TxDefaultProfile.

*If TxDefaultProfile is set to ConnectorId 0, the TxDefaultProfile is
applicable to all Connectors.*

*If ConnectorId is set >0, it only applies to that specific connector.*

*In the event a TxDefaultProfile for connector 0 is installed, and the
Central System sends a new profile with ConnectorId >0, the
TxDefaultProfile SHALL be replaced only for that specific connector.*

> **Errata v4.0, item 3.8: Effect of updating or deleting TxDefaultProfile during a transaction not defined**
>
> It was not clear that a new TxDefaultProfile not only applies to running transactions with a TxDefaultProfile, but
> also to running transactions without a ChargingProfile. Furthermore, removing a TxDefaultProfile will cause running
> transactions to continue without a TxDefaultProfile.
>
> *Additional text:* When an new or updated TxDefaultProfile is received and a transaction is ongoing that is not using
> a ChargingProfile or using the current TxDefaultProfile, the transaction SHALL continue, but switch to using the new
> or updated TxDefaultProfile.
>
> When TxDefaultProfile is removed, then running transactions, that started with that profile, SHALL continue without a
> TxDefaultProfile.

##### TxProfile

If a transaction-specific profile with purpose TxProfile is present, it
SHALL overrule the default charging profile with purpose
[TxDefaultProfile](#txdefaultprofile) for the duration of the current
transaction only. After the transaction is stopped, the profile SHOULD
be deleted. If there is no transaction active on the connector specified
in a charging profile of type TxProfile, then the Charge Point SHALL
discard it and return an error status in
[SetChargingProfile.conf](#644-setchargingprofileconf).

The final schedule constraints that apply to a transaction are determined
by merging the profiles with purposes ChargePointMaxProfile with the
profile TxProfile or the [TxDefaultProfile](#txdefaultprofile) in case
no profile of purpose TxProfile is provided. TxProfile SHALL only be set
at Charge Point ConnectorId >0.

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
profile SHALL be the charging profile with the highest stackLevel among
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

<!-- -->

> If you use Stacking without a duration, on the highest stack level,
> the Charge Point will never fall back to a lower stack level profile.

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

#### 3.13.4. Smart Charging Use Cases

This section is informative.

There may be many different uses for smart charging. The following three typical kinds of smart charging will be used to
illustrate the possible behavior of smart charging:

- [Load balancing](#load-balancing)
- [Central smart charging](#central-smart-charging)
- [Local smart charging](#local-smart-charging)

There are more complex use cases possible in which two or more of the above use cases are combined into one more complex
system.

##### Load Balancing

This section is informative.

The Load Balancing use case is about internal load balancing within the Charge Point, the Charge Point controls the
charging schedule per connector. The Charge Point is configured with a fixed limit, for example the maximum current of
the connection to the grid.

The optional charging schedule field [minChargingRate](#713-chargingschedule) may be used by the Charge Point to
optimize the power distribution between the connectors. The parameter informs the Charge Point that charging below
[minChargingRate](#713-chargingschedule) is inefficient, giving the possibility to select another balancing strategy.

```mermaid
flowchart LR
    note["CS sets known physical<br/>grid connections limits."]
    CS[Central System]
    note -.- CS
    subgraph CP10G["Charge Point: CP10"]
        CP10[Charge Point<br/>CP10]
        C101[Connector<br/>1]
        C102[Connector<br/>2]
    end
    subgraph CP11G["Charge Point: CP11"]
        CP11[Charge Point<br/>CP11]
        C111[Connector<br/>1]
        C112[Connector<br/>2]
    end
    EV1((EV1))
    EV2((EV2))
    CS -- OCPP charging profile --> CP10
    CS -- OCPP charging profile --> CP11
    C101 -. Control Pilot signal .-> EV1
    C102 -. Control Pilot signal .-> EV2
```

> *Figure 6. Load balancing Smart Charging topology*

##### Central Smart Charging

This section is informative.

With Central smart charging the constraints on the charging schedule, per transaction, are determined by the Central
System. The Central System uses these schedules to stay within limits imposed by any external system. The Central System
directly controls the limits on the connectors of the Charge Points.

```mermaid
flowchart LR
    note["CS receives a capacity<br/>forecast from an external<br/>party (e.g. DSO)."]
    CS[Central System]
    note -.- CS
    CP10[Charge Point<br/>CP10]
    CP11[Charge Point<br/>CP11]
    CP12[Charge Point<br/>CP12]
    EV1((EV1))
    EV2((EV2))
    CS --- CP10
    CS -- OCPP charging profile --> CP11
    CS -- OCPP charging profile --> CP12
    CP11 -. Control Pilot signal .-> EV1
    CP12 -. Control Pilot signal .-> EV2
```

> *Figure 7. Central Smart Charging topology*

Central smart charging assumes that charge limits are controlled by the Central System. The Central System receives a
capacity forecast from the grid operator (DSO) or another source in one form or another and calculates charging
schedules for some or all charging transactions, details of which are out of scope of this specification.

The Central System imposes charging limits on connectors. In response to a
[StartTransaction.req](#645-starttransactionreq) PDU The Central System may choose to set charging limits to the
transaction using the TxProfile

Central Smart Charging can be done with a Control Pilot signal, albeit with some limitations, because an EV cannot
communicate its charging via the Control Pilot signal. In analogy to the [Local Smart Charging](#local-smart-charging)
use case, a connector can execute a charging schedule by the Control Pilot signal. This is illustrated in the Figure
below:

```mermaid
sequenceDiagram
    actor User
    participant EV
    participant CP as Charge Point
    participant CS as Central System

    Note over User, CS: RFID or other Authorization
    CP->>EV: set max current(limit)
    CP->>CP: switch power on()
    EV->>CP: start charging()
    CP->>CS: StartTransaction.req(connectorId, idTag, meterStart, timestamp, [reservationId])
    CS-->>CP: StartTransaction.conf(idTagInfo, transactionId)

    loop Change according to charging profile [for each interval period in charging profile]
        CP->>CP: get limit from charging profile():limit
        Note right of CP: Charge Point implements charging<br/>profile via the Control Pilot<br/>signal whenever maximum current<br/>needs changing.
        CP->>EV: set max current(limit)
        opt Change of limits by Central System
            CS->>CP: SetChargingProfile.req(ConnectorId, ChargingProfileId, [transactionId], ChargingProfilePurpose: TxProfile, ChargingProfileType, recurrencyKind, ValidFrom, ValidTo, ChargingSchedule)
            Note right of CS: Central System decides to<br/>change the charging profile.
            CP-->>CS: SetChargingProfile.conf(Accepted)
        end
    end

    Note over User, CS: RFID or other Authorization
    EV->>CP: end charging()
    CP->>CP: switch power off()
    CP->>CS: StopTransaction.req(meterStop, timestamp, transactionId, reason, [idTag], [transactionData])
    CS-->>CP: StopTransaction.conf([idTagInfo])
```

> *Figure 8. Sequence Diagram: Central Smart Charging*

Explanation for the above figure:

- After authorization the connector will set a maximum current to use via the Control Pilot signal. This limit is based
  on a (default) charging profile that the connector had previously received from the Central System. The EV starts
  charging and a [StartTransaction.req](#645-starttransactionreq) is sent to the Central System.
- While charging is in progress the connector will continuously adapt the maximum current or power according to the
  charging profile. Optionally, at any point in time the Central System may send a new charging profile for the
  connector that shall be used as a limit schedule for the EV.

##### Local Smart Charging

The Local Smart Charging use case describes a use case in which smart charging enabled Charge Points have charging
limits controlled locally by a Local Controller, not the Central System. The use case for local smart charging is about
limiting the amount of power that can be used by a group of Charge Points, to a certain maximum. A typical use would be
a number of Charge Points in a parking garage where the rating of the connection to the grid is less than the sum the
ratings of the Charge Points. Another application might be that the Local Controller receives information about the
availability of power from a DSO or a local smart grid node.

```mermaid
flowchart LR
    CS[Central System]
    subgraph LG["Local group"]
        LC[Local Controller<br/>CP00]
        note["Local Controller limits<br/>power usage of total<br/>group to pre-configured<br/>maximum capacity."]
        LC -.- note
        CP03[Charge Point<br/>CP03]
        CP02[Charge Point<br/>CP02]
        CP01[Charge Point<br/>CP01]
    end
    EV2((EV2))
    EV1((EV1))
    CS -- OCPP ChargePointMaxProfile --> LC
    LC -- OCPP charging profile --> CP03
    LC -- OCPP charging profile --> CP02
    LC --- CP01
    CP03 -. Control Pilot signal .-> EV2
    CP02 -. Control Pilot signal .-> EV1
```

> *Figure 9. Local Smart Charging topology*

Local smart charging assumes the existence of a Local Controller to control a group of Charge Points. The Local
Controller is a logical component. It may be implemented either as a separate physical component or as part of a
‘master’ Charge Point controlling a number of other Charge Points. The Local Control implements the OCPP protocol and is
a proxy for the group members' OCPP messages, and may or may not have any connectors of its own.

In the case of local smart charging the Local Controller imposes charging limits on a Charge Point. These limits may be
changed dynamically during the charging process in order to keep the power consumption of the group of Charge Points
within the group limits. The group limits may be pre-configured in the Local Controller or may have been configured by
the Central System.

The optional charging schedule field [minChargingRate](#713-chargingschedule) may be used by the Local Controller to
optimize the power distribution between the connectors. The parameter informs the Local Controller that charging below
[minChargingRate](#713-chargingschedule) is inefficient, giving the possibility to select another balancing strategy.

The following diagram illustrates the sequence of messages to set charging limits on Charge Points in a Local Smart
Charging group. These limits can either be pre-configured in the Local Controller in one way or another, or they can be
set by the Central System. The Local Controller contains the logic to distribute this capacity among the connected
connectors by adjusting their limits as needed.

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant LC as Local Controller
    participant CS as CSO Central System

    opt Set local group limits
        CS->>LC: SetChargingProfile.req(connectorId: 0, chargingprofilePurpose: ChargepointMaxProfile, chargingProfileKind: absolute, validFrom, validTo)
        Note right of LC: Limits for local<br/>controller's group may<br/>be preconfigured in<br/>controller or set<br/>dynamically by CSO
        LC-->>CS: SetChargingProfile.conf(Accepted)
    end
    LC->>CP: SetChargingProfile.req(connectorId: 0, chargingprofilePurpose: ChargepointMaxProfile, chargingProfileKind: absolute, validFrom, validTo)
    Note right of CP: Local Controller assigns<br/>limits to Charge Point
    CP-->>LC: SetChargingProfile.conf(Accepted)
```

> *Figure 10. Presetting Local Group Limits*

The next diagram describe the sequence of messages for a typical case of Local Smart Charging. For simplicity’s sake,
this case only involves one connector.

```mermaid
sequenceDiagram
    actor User
    participant EV
    participant CP as Charge Point
    participant LC as Local Controller
    participant CS as Central System

    Note over User, CS: RFID or other Authorization
    CP->>EV: set max current(limit)
    CP->>CP: switch power on()
    EV->>CP: start charging()
    CP->>LC: StartTransaction.req(connectorId, idTag, meterStart, timestamp, [reservationId])
    LC->>CS: StartTransaction.req(connectorId, idTag, meterStart, timestamp, [reservationId])
    CS-->>LC: StartTransaction.conf(idTagInfo, transactionId)
    LC-->>CP: StartTransaction.conf(idTagInfo, transactionId)

    loop Change according to charging profile [for each interval period in charging profile]
        CP->>CP: get limit from charging profile():limit
        Note right of CP: Charge Point implements charging<br/>profile via the Control Pilot<br/>signal whenever maximum current<br/>needs changing.
        CP->>EV: set max current(limit)
        opt Change of limits by controller
            LC->>CP: SetChargingProfile.req(connectorId, csChargingProfiles)
            Note right of LC: Local Controller decides to<br/>change the charging profile.
            CP-->>LC: SetChargingProfile.conf(Accepted)
        end
    end

    Note over User, CS: RFID or other Authorization
    EV->>CP: end charging()
    CP->>CP: switch power off()
    CP->>LC: StopTransaction.req(meterStop, timestamp, transactionId, reason, [idTag], [transactionData])
    LC->>CS: StopTransaction.req(meterStop, timestamp, transactionId, reason, [idTag], [transactionData])
    CS-->>LC: StopTransaction.conf([idTagInfo])
    LC-->>CP: StopTransaction.conf([idTagInfo])
```

> *Figure 11. Sequence Diagram: Local Smart Charging*

Explanation for the above figure:

- After authorization the connector will set a maximum current to use, via the Control Pilot signal. This limit is based
  on a (default) charging profile that the connector had previously received from the Local Controller. The EV starts
  charging and sends a [StartTransaction.req](#645-starttransactionreq).
- The [StartTransaction.req](#645-starttransactionreq) is sent to the Central System via the Local Controller, so that
  also the Local Controller knows a transaction has started. The Local Controller just passes on the messages between
  Charge Point and Central System, so that the Central System can address all the Local Smart Charging group members
  individually.
- While charging is in progress the connector will continuously adapt the maximum current according to the charging
  profile.

  Optionally, at any point in time the Local Controller may send a new charging profile to the connector that shall be
  used as a limit schedule for the EV.

#### 3.13.5. Discovery of Charge Point Capabilities

This section is normative.

The smart charging options defined can be used in extensive ways. Because of the possible limitations and differences in
capabilities between Charge Points, the Central System needs to be able to discover the Charge Point specific
capabilities. This is ensured by the standardized configuration keys as defined in this chapter. A Smart Charging
enabled Charge Point SHALL implement, and support reporting of, the following configuration keys through the
[GetConfiguration.req](#623-getconfigurationreq) PDU

| Smart Charging configuration keys                                                         |
|-------------------------------------------------------------------------------------------|
| [ChargeProfileMaxStackLevel](#941-chargeprofilemaxstacklevel)                             |
| [ChargingScheduleAllowedChargingRateUnit](#942-chargingscheduleallowedchargingrateunit)   |
| [ChargingScheduleMaxPeriods](#943-chargingschedulemaxperiods)                             |
| [MaxChargingProfilesInstalled](#945-maxchargingprofilesinstalled)                         |

A full list of all standardized configuration keys can be found in chapter [Standard Configuration Key Names &
Values](#9-standard-configuration-key-names--values).

#### 3.13.6. Offline behavior of smart charging

This section is normative.

If a Charge Point goes offline after having received a transaction-specific charging profile with purpose TxProfile,
then it SHALL continue to use this profile for the duration of the transaction.

If a Charge Point goes offline before a transaction is started or before a transaction-specific charging profile with
purpose TxProfile was received, then it SHALL use the charging profiles that are available. Zero or more of the
following charging profile purposes MAY have been previously received from the Central System:

\*ChargePointMaxProfile\
\*TxDefaultProfile

See section [Combining Charging Profile Purposes](#3133-combining-charging-profile-purposes) for a description on how to
combine charging profiles with different purposes.

If a Charge Point goes offline, without having any charging profiles, then it SHALL execute a transaction as if no
constraints apply.

#### 3.13.7. Example data structure for smart charging

This section is informative

The following data structure describes a daily default profile that limits the power to 6 kW between 08:00h and 20:00h.

| ChargingProfile        |                                                 |
|------------------------|-------------------------------------------------|
| chargingProfileId      | 100                                             |
| stackLevel             | 0                                               |
| chargingProfilePurpose | TxDefaultProfile                                |
| chargingProfileKind    | Recurring                                       |
| recurrencyKind         | Daily                                           |
| chargingSchedule       | (List of 1 ChargingSchedule elements)           |

| ChargingSchedule       |                                                 |
|------------------------|-------------------------------------------------|
| duration               | 86400 (= 24 hours)                              |
| startSchedule          | 2013-01-01T00:00Z                               |
| chargingRateUnit       | W                                               |
| chargingSchedulePeriod | (List of 3 ChargingSchedulePeriod elements)     |

| ChargingSchedulePeriod |                                                 |
|------------------------|-------------------------------------------------|
| startPeriod            | 0 (=00:00)                                      |
| limit                  | 11000                                           |
| numberPhases           | 3                                               |
| startPeriod            | 28800 (=08:00)                                  |
| limit                  | 6000                                            |
| numberPhases           | 3                                               |
| startPeriod            | 72000 (=20:00)                                  |
| limit                  | 11000                                           |
| numberPhases           | 3                                               |

> The amount of phases used during charging is limited by the capabilities of: The Charge Point, EV and Cable between CP
> and EV. If any of these 3 is not capable of 3 phase charging, the EV will be charged using 1 phase only.

<!-- -->

> Switching the number of used phases during a schedule or charging session should be done with care. Some EVs may not
> support this and changing the amount of phases may result in physical damage. With the configuration key:
> [ConnectorSwitch3to1PhaseSupported](#944-connectorswitch3to1phasesupported) The Charge Point can tell if it supports
> switching the amount of phases during a transaction.

<!-- -->

> On days on which DST goes into or out of effect, a special profile might be needed (e.g. for relative profiles).

### 3.14. Time zones

This section is informative.

OCPP does not prescribe the use of a specific time zone for time values. However, it is strongly recommended to use UTC
for all time values to improve interoperability between Central Systems and Charge Points.

### 3.15. Time notations

This section is normative.

Implementations MUST use ISO 8601 date time notation. Message receivers must be able to handle fractional seconds and
time zone offsets (another implementation might use them). Message senders MAY save data usage by omitting insignificant
fractions of seconds.

### 3.16. Metering Data

This section is normative.

Extensive metering data relating to charging sessions can be recorded and transmitted in different ways depending on its
intended purpose. There are two obvious use cases (but the use of meter values is not limited to these two):

- [Charging Session Meter Values](#3161-charging-session-meter-values)
- [Clock-Aligned Meter Values](#3162-clock-aligned-meter-values)

Both types of meter readings MAY be reported in standalone [MeterValues.req](#631-metervaluesreq) messages (during a
transaction) and/or as part of the transactionData element of the [StopTransaction.req](#649-stoptransactionreq) PDU.

> **Errata v4.0, item 3.9: Missing advice to send meter register value if available**
>
> The errata sheet names section 3.1.6; the page (29) and the content are those of 3.16 Metering Data.
>
> *Additional text:* If a Charge Point contains a Meter that has a register that can be read (instead of counting pulses
> or some other way of measuring the amount of energy etc.) It is RECOMMENDED to send this register value in every
> MeterValue send instead of starting at 0 for every transaction.

#### 3.16.1. Charging Session Meter Values

Frequent (e.g. 1-5 minute interval) meter readings taken and transmitted (usually in "real time") to the Central System,
to allow it to provide information updates to the EV user (who is usually not at the charge point), via web, app, SMS,
etc., as to the progress of the charging session. In OCPP, this is called "sampled meter data", as the exact frequency
and time of readings is not very significant, as long as it is "frequent enough". "Sampled meter data" can be configured
with the following configuration keys:

- [MeterValuesSampledData](#9117-metervaluessampleddata)
- [MeterValuesSampledDataMaxLength](#9118-metervaluessampleddatamaxlength)
- [MeterValueSampleInterval](#9119-metervaluesampleinterval)
- [StopTxnSampledData](#9127-stoptxnsampleddata)
- [StopTxnSampledDataMaxLength](#9128-stoptxnsampleddatamaxlength)

[MeterValueSampleInterval](#9119-metervaluesampleinterval) is the time (in seconds) between sampling of metering (or
other) data, intended to be transmitted by "MeterValues" PDUs. Samples are acquired and transmitted periodically at this
interval from the start of the charging transaction.

A value of "0" (numeric zero), by convention, is to be interpreted to mean that no sampled data should be transmitted.

[MeterValuesSampledData](#9117-metervaluessampleddata) is a comma separated list that prescribes the set of measurands
to be included in a [MeterValues.req](#631-metervaluesreq) PDU, every
[MeterValueSampleInterval](#9119-metervaluesampleinterval) seconds. The maximum amount of elements in the
[MeterValuesSampledData](#9117-metervaluessampleddata) list can be reported by the Charge Point via:
[MeterValuesSampledDataMaxLength](#9118-metervaluessampleddatamaxlength)

[StopTxnSampledData](#9127-stoptxnsampleddata) is a comma separated list that prescribes the sampled measurands to be
included in the TransactionData element of [StopTransaction.req](#649-stoptransactionreq) PDU, every
[MeterValueSampleInterval](#9119-metervaluesampleinterval) seconds from the start of the Transaction. The maximum amount
of elements in the [StopTxnSampledData](#9127-stoptxnsampleddata) list can be reported by the Charge Point via:
[StopTxnSampledDataMaxLength](#9128-stoptxnsampleddatamaxlength)

#### 3.16.2. Clock-Aligned Meter Values

Grid Operator might require meter readings to be taken from fiscally certified energy meters, at specific Clock aligned
times (usually every quarter hour, or half hour).

"Clock-Aligned Billing Data" can be configured with the following configuration keys:

- [ClockAlignedDataInterval](#915-clockaligneddatainterval)
- [MeterValuesAlignedData](#9115-metervaluesaligneddata)
- [MeterValuesAlignedDataMaxLength](#9116-metervaluesaligneddatamaxlength)
- [StopTxnAlignedData](#9125-stoptxnaligneddata)
- [StopTxnAlignedDataMaxLength](#9126-stoptxnaligneddatamaxlength)

[ClockAlignedDataInterval](#915-clockaligneddatainterval) is the size of the clock-aligned data interval (in seconds).
This defines the set of evenly spaced meter data aggregation intervals per day, starting at 00:00:00 (midnight).

For example, a value of 900 (15 minutes) indicates that every day should be broken into 96 15-minute intervals.

A value of "0" (numeric zero), by convention, is to be interpreted to mean that no clock-aligned data should be
transmitted.

[MeterValuesAlignedData](#9115-metervaluesaligneddata) is a comma separated list that prescribes the set of measurands
to be included in a [MeterValues.req](#631-metervaluesreq) PDU, every
[ClockAlignedDataInterval](#915-clockaligneddatainterval) seconds. The maximum amount of elements in the
[MeterValuesAlignedData](#9115-metervaluesaligneddata) list can be reported by the Charge Point via:
[MeterValuesAlignedDataMaxLength](#9116-metervaluesaligneddatamaxlength)

[StopTxnAlignedData](#9125-stoptxnaligneddata) is a comma separated list that prescribes the set of clock-aligned
periodic measurands to be included in the TransactionData element of [StopTransaction.req](#649-stoptransactionreq) PDU
for every [ClockAlignedDataInterval](#915-clockaligneddatainterval) of the Transaction. The maximum amount of elements
in the [StopTxnAlignedData](#9125-stoptxnaligneddata) list can be reported by the Charge Point via:
[StopTxnAlignedDataMaxLength](#9126-stoptxnaligneddatamaxlength)

#### 3.16.3. Multiple Locations/Phases

When a Charge Point can measure the same measurand on multiple locations or phases, all possible locations and/or phases
SHALL be reported when configured in one of the relevant configuration keys.

For example: A Charge Point capable of measuring Current.Import on Inlet (all 3 phases) (grid connection) and Outlet (3
phases per connector on both its connectors). Current.Import is set in
[MeterValuesSampledData](#9117-metervaluessampleddata). [MeterValueSampleInterval](#9119-metervaluesampleinterval) is
set to 300 (seconds). Then the Charge Point should send:

- a [MeterValues.req](#631-metervaluesreq) with: connectorId = 0; with 3 SampledValue elements, one per phase with
  location = Inlet.
- a [MeterValues.req](#631-metervaluesreq) with: connectorId = 1; with 3 SampledValue elements, one per phase with
  location = Outlet.
- a [MeterValues.req](#631-metervaluesreq) with: connectorId = 2; with 3 SampledValue elements, one per phase with
  location = Outlet.

#### 3.16.4. Unsupported measurands

When a Central System sends a [ChangeConfiguration.req](#69-changeconfigurationreq) to a Charge Point with one of the
following configuration keys:

- [MeterValuesAlignedData](#9115-metervaluesaligneddata)
- [MeterValuesSampledData](#9117-metervaluessampleddata)
- [StopTxnAlignedData](#9125-stoptxnaligneddata)
- [StopTxnSampledData](#9127-stoptxnsampleddata)

If the comma separated list contains one or more measurands that are not supported by this Charge Point, the Charge
Point SHALL respond with: [ChangeConfiguration.conf](#610-changeconfigurationconf) with: status = Rejected. No changes
SHALL be made to the currently configuration.

#### 3.16.5. No metering data in a Stop Transaction

When the configuration keys: [StopTxnAlignedData](#9125-stoptxnaligneddata) and
[StopTxnSampledData](#9127-stoptxnsampleddata) are set to an empty string, the Charge Point SHALL not put meter values
in a [StopTransaction.req](#649-stoptransactionreq) PDU.

> **Errata v4.0, item 3.14: Missing description of Start and Stop MeterValues in StopTransaction.req**
>
> Additional Section should have been added to 3.16:
>
> **3.16.6 Start and Stop MeterValues in StopTransaction.req**
>
> When the Charge Point is configured to provide metering data in the StopTransaction.req, the Charge Point is
> RECOMMENDED to always provide the start (Transaction.Begin) and stop (Transaction.End) values of every measurand
> configured.
>
> If the Charge Point has to drop meter values because it is running out of memory, it is RECOMMENDED not to drop the
> start and stop values.

## 4. Operations Initiated by Charge Point

### 4.1. Authorize

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: Authorize.req(idTag)
    CS-->>CP: Authorize.conf(idTagInfo)
```

> *Figure 12. Sequence Diagram: Authorize*

Before the owner of an electric vehicle can start or stop charging, the Charge Point has to authorize the operation. The
Charge Point SHALL only supply energy after authorization. When stopping a Transaction, the Charge Point SHALL only send
an Authorize.req when the identifier used for stopping the transaction is different from the identifier that started the
transaction.

Authorize.req SHOULD only be used for the authorization of an identifier for charging.

A Charge Point MAY authorize identifier locally without involving the Central System, as described in Local
Authorization List. If an idTag presented by the user is not present in the Local Authorization List or Authorization
Cache, then the Charge Point SHALL send an Authorize.req PDU to the Central System to request authorization. If the
idTag is present in the Local Authorization List or Authorization Cache, then the Charge Point MAY send an Authorize.req
PDU to the Central System.

Upon receipt of an Authorize.req PDU, the Central System SHALL respond with an Authorize.conf PDU. This response PDU
SHALL indicate whether or not the idTag is accepted by the Central System. If the Central System accepts the idTag then
the response PDU MAY include a **parentIdTag** and MUST include an authorization status value indicating acceptance or a
reason for rejection.

If Charge Point has implemented an Authorization Cache, then upon receipt of an Authorize.conf PDU the Charge Point
SHALL update the cache entry, if the idTag is not in the Local Authorization List, with the IdTagInfo value from the
response as described under Authorization Cache.

### 4.2. Boot Notification

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: BootNotification.req(chargePointModel, chargePointVendor, [chargeBoxSerialNumber],[chargePointSerialNumber], [firmwareVersion], [iccid], [imsi], [meterSerialNumber], [meterType])
    CS-->>CP: BootNotification.conf(currentTime, interval, status)
```

> *Figure 13. Sequence Diagram: Boot Notification*

After start-up, a Charge Point SHALL send a request to the Central System with information about its configuration (e.g.
version, vendor, etc.). The Central System SHALL respond to indicate whether it will accept the Charge Point.

The Charge Point SHALL send a BootNotification.req PDU each time it boots or reboots. Between the physical
power-on/reboot and the successful completion of a BootNotification, where Central System returns *Accepted* or
*Pending*, the Charge Point SHALL NOT send any other request to the Central System. This includes cached messages that
are still present in the Charge Point from before.

When the Central System responds with a BootNotification.conf with a status *Accepted*, the Charge Point will adjust the
heartbeat interval in accordance with the interval from the response PDU and it is RECOMMENDED to synchronize its
internal clock with the supplied Central System’s current time. If the Central System returns something other than
*Accepted*, the value of the interval field indicates the minimum wait time before sending a next BootNotification
request. If that interval value is zero, the Charge Point chooses a waiting interval on its own, in a way that avoids
flooding the Central System with requests. A Charge Point SHOULD NOT send a BootNotification.req earlier, unless
requested to do so with a TriggerMessage.req.

If the Central System returns the status *Rejected*, the Charge Point SHALL NOT send any OCPP message to the Central
System until the aforementioned retry interval has expired. During this interval the Charge Point may no longer be
reachable from the Central System. It MAY for instance close its communication channel or shut down its communication
hardware. Also the Central System MAY close the communication channel, for instance to free up system resources. While
*Rejected*, the Charge Point SHALL NOT respond to any Central System initiated message. the Central System SHOULD NOT
initiate any.

The Central System MAY also return a *Pending* registration status to indicate that it wants to retrieve or set certain
information on the Charge Point before the Central System will accept the Charge Point. If the Central System returns
the *Pending* status, the communication channel SHOULD NOT be closed by either the Charge Point or the Central System.
The Central System MAY send request messages to retrieve information from the Charge Point or change its configuration.
The Charge Point SHOULD respond to these messages. The Charge Point SHALL NOT send request messages to the Central
System unless it has been instructed by the Central System to do so with a TriggerMessage.req request.

While in *pending* state, the following Central System initiated messages are not allowed: RemoteStartTransaction.req
and RemoteStopTransaction.req

#### 4.2.1. Transactions before being accepted by a Central System

A Charge Point Operator MAY choose to configure a Charge Point to accept transactions before the Charge Point is
accepted by a Central System. Parties who want to implement this such behavior should realize that it is uncertain if
those transactions can ever be delivered to the Central System.

> **Errata v4.0, item 4.7: Typo in description**
>
> The errata sheet names section 4.21; this is 4.2.1.
>
> *Old text:* Parties who want to implement this such behaviour must realize that it is uncertain if those transactions
> can ever be delivered to the Central System.
>
> *New text:* Parties who want to implement this behaviour must realize that it is uncertain if those transactions can
> ever be delivered to the Central System.

After a restart (for instance due to a remote reset command, power outage, firmware update, software error etc.) the
Charge Point MUST again contact the Central System and SHALL send a BootNotification request. If the Charge Point fails
to receive a BootNotification.conf from the Central System, and has no in-built non-volatile real-time clock hardware
that has been correctly preset, the Charge Point may not have a valid date / time setting, making it impossible to later
determine the date / time of transactions.

It might also be the case (e.g. due to configuration error) that the Central System indicates a status other than
Accepted for an extended period of time, or indefinitely.

It is usually advisable to deny all charging services at a Charge Point if the Charge Point has never before been
Accepted by the Central System (using the current connection settings, URL, etc.) since users cannot be authenticated
and running transactions could conflict with provisioning processes.

### 4.3. Data Transfer

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: DataTransfer.req(vendorId, [messageId], [data])
    CS-->>CP: DataTransfer.conf(status, [data])
```

> *Figure 14. Sequence Diagram: Data Transfer*

If a Charge Point needs to send information to the Central System for a function not supported by OCPP, it SHALL use the
DataTransfer.req PDU.

The vendorId in the request SHOULD be known to the Central System and uniquely identify the vendor-specific
implementation. The VendorId SHOULD be a value from the reversed DNS namespace, where the top tiers of the name, when
reversed, should correspond to the publicly registered primary DNS name of the Vendor organisation.

Optionally, the messageId in the request PDU MAY be used to indicate a specific message or implementation.

The length of data in both the request and response PDU is undefined and should be agreed upon by all parties involved.

If the recipient of the request has no implementation for the specific vendorId it SHALL return a status ‘UnknownVendor’
and the data element SHALL not be present. In case of a messageId mismatch (if used) the recipient SHALL return status
‘UnknownMessageId’. In all other cases the usage of status ‘Accepted’ or ‘Rejected’ and the data element is part of the
vendor-specific agreement between the parties involved.

### 4.4. Diagnostics Status Notification

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: DiagnosticsStatusNotification.req(status)
    CS-->>CP: DiagnosticsStatusNotification.conf()
```

> *Figure 15. Sequence Diagram: Diagnostics Status Notification*

Charge Point sends a notification to inform the Central System about the status of a diagnostics upload. The Charge
Point SHALL send a DiagnosticsStatusNotification.req PDU to inform the Central System that the upload of diagnostics is
busy or has finished successfully or failed. The Charge Point SHALL only send the status Idle after receipt of a
TriggerMessage for a Diagnostics Status Notification, when it is not busy uploading diagnostics.

Upon receipt of a DiagnosticsStatusNotification.req PDU, the Central System SHALL respond with a
DiagnosticsStatusNotification.conf.

### 4.5. Firmware Status Notification

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: FirmwareStatusNotification.req(status)
    CS-->>CP: FirmwareStatusNotification.conf()
```

> *Figure 16. Sequence Diagram: Firmware Status Notification*

A Charge Point sends notifications to inform the Central System about the progress of the firmware update. The Charge
Point SHALL send a FirmwareStatusNotification.req PDU for informing the Central System about the progress of the
downloading and installation of a firmware update. The Charge Point SHALL only send the status Idle after receipt of a
TriggerMessage for a Firmware Status Notification, when it is not busy downloading/installing firmware.

Upon receipt of a FirmwareStatusNotification.req PDU, the Central System SHALL respond with a
FirmwareStatusNotification.conf.

The FirmwareStatusNotification.req PDUs SHALL be sent to keep the Central System updated with the status of the update
process, started by the Central System with a FirmwareUpdate.req PDU.

> **Errata v4.0, item 4.8: Wrong message name for UpdateFirmware**
>
> *Old text:* started by the Central System with a FirmwareUpdate.req PDU
>
> *New text:* started by the Central System with a UpdateFirmware.req PDU

### 4.6. Heartbeat

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: Heartbeat.req()
    CS-->>CP: Heartbeat.conf(currentTime)
```

> *Figure 17. Sequence Diagram: Heartbeat*

To let the Central System know that a Charge Point is still connected, a Charge Point sends a heartbeat after a
configurable time interval.

The Charge Point SHALL send a Heartbeat.req PDU for ensuring that the Central System knows that a Charge Point is still
alive.

Upon receipt of a Heartbeat.req PDU, the Central System SHALL respond with a Heartbeat.conf. The response PDU SHALL
contain the current time of the Central System, which is RECOMMENDED to be used by the Charge Point to synchronize its
internal clock.

The Charge Point MAY skip sending a Heartbeat.req PDU when another PDU has been sent to the Central System within the
configured heartbeat interval. This implies that a Central System SHOULD assume availability of a Charge Point whenever
a PDU has been received, the same way as it would have, when it received a Heartbeat.req PDU.

> With JSON over WebSocket, sending heartbeats is not mandatory. However, for time synchronization it is advised to at
> least send one heartbeat per 24 hour.

### 4.7. Meter Values

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: MeterValues.req(connectorId, meterValue, [transactionId])
    CS-->>CP: MeterValues.conf()
```

> *Figure 18. Sequence Diagram: Meter Values*

A Charge Point MAY sample the electrical meter or other sensor/transducer hardware to provide extra information about
its meter values. It is up to the Charge Point to decide when it will send meter values. This can be configured using
the ChangeConfiguration.req message to data acquisition intervals and specify data to be acquired & reported.

> **Errata v4.0, item 3.15: make it more explicit that MeterValues are required if they are configured**
>
> The keyword "MAY" in this text suggests that it is optional to send MeterValues. However, when the value of the
> configuration variable MeterValueSampleInterval has been set to a value greater than zero, then it is mandatory to
> send MeterValues.
>
> *Additional text (after first section):* When the value of the configuration variable MeterValueSampleInterval and/or
> ClockAlignedDataInterval has been set to a value greater than zero, the Charge Point SHALL send MeterValues at the
> given interval(s).

The Charge Point SHALL send a MeterValues.req PDU for offloading meter values. The request PDU SHALL contain for each
sample:

1. The id of the Connector from which samples were taken. If the connectorId is 0, it is associated with the entire
   Charge Point. If the connectorId is 0 and the Measurand is energy related, the sample SHOULD be taken from the main
   energy meter.
2. The transactionId of the transaction to which these values are related, if applicable. If there is no transaction in
   progress or if the values are taken from the main meter, then transaction id may be omitted.
3. One or more **meterValue** elements, of type MeterValue, each representing a set of one or more data values taken at
   a particular point in time.

> **Errata v4.0, item 3.16: Not 100% clear which transaction ID to use in a MeterValue (multiple transactions during
> interval)**
>
> *Additional text (bullet 2):* The transactionId is always the ID of the Transaction that is ongoing (on that
> connector) at the moment the meter value sample is taken. When the TransactionId is set, only MeterValues related to
> that transaction can be reported. If the values are taken from the main energy meter, it is advised NOT to add a
> transactionId.
>
> When reporting Meter Values for connectorId 0 (the main energy meter) it is RECOMMENDED NOT to add a TransactionId.

Each MeterValue element contains a timestamp and a set of one or more individual sampledvalue elements, all captured at
the same point in time. Each sampledValue element contains a single value datum. The nature of each **sampledValue** is
determined by the optional measurand, context, location, unit, phase, and format fields.

The optional measurand field specifies the type of value being measured/reported.

The optional context field specifies the reason/event triggering the reading.

The optional location field specifies where the measurement is taken (e.g. Inlet, Outlet).

The optional phase field specifies to which phase or phases of the electric installation the value applies. The Charging
Point SHALL report all phase number dependent values from the electrical meter (or grid connection when absent) point of
view.

> The phase field is not applicable to all Measurands.

<!-- -->

> Two measurands (*Current.Offered* and *Power.Offered*) are available that are strictly speaking no measured values.
> They indicate the maximum amount of current/power that is being offered to the EV and are intended for use in smart
> charging applications.

For individual connector phase rotation information, the Central System MAY query the `ConnectorPhaseRotation`
configuration key on the Charging Point via GetConfiguration. The Charge Point SHALL report the phase rotation in
respect to the grid connection. Possible values per connector are: NotApplicable, Unknown, RST, RTS, SRT, STR, TRS and
TSR. see section Standard Configuration Key Names & Values for more information.

The **EXPERIMENTAL** optional format field specifies whether the data is represented in the normal (default) form as a
simple numeric value ("**Raw**"), or as “**SignedData**”, an opaque digitally signed binary data block, represented as
hex data. This experimental field may be deprecated and subsequently removed in later versions, when a more mature
solution alternative is provided.

To retain backward compatibility, the default values of all of the optional fields on a sampledValue element are such
that a **value** without any additional fields will be interpreted, as a register reading of active import energy in Wh
(Watt-hour) units.

Upon receipt of a MeterValues.req PDU, the Central System SHALL respond with a MeterValues.conf.

It is likely that The Central System applies sanity checks to the data contained in a MeterValues.req it received. The
outcome of such sanity checks SHOULD NOT ever cause the Central System to not respond with a MeterValues.conf. Failing
to respond with a MeterValues.conf will only cause the Charge Point to try the same message again as specified in Error
responses to transaction-related messages.

### 4.8. Start Transaction

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: StartTransaction.req(connectorId, idTag, meterStart, timestamp, [reservationId])
    CS-->>CP: StartTransaction.conf(idTagInfo, transactionId)
```

> *Figure 19. Sequence Diagram: Start Transaction*

The Charge Point SHALL send a StartTransaction.req PDU to the Central System to inform about a transaction that has been
started. If this transaction ends a reservation (see Reserve Now operation), then the StartTransaction.req MUST contain
the reservationId.

Upon receipt of a StartTransaction.req PDU, the Central System SHOULD respond with a StartTransaction.conf PDU. This
response PDU MUST include a transaction id and an authorization status value.

The Central System MUST verify validity of the identifier in the StartTransaction.req PDU, because the identifier might
have been authorized locally by the Charge Point using outdated information. The identifier, for instance, may have been
blocked since it was added to the Charge Point’s Authorization Cache.

If Charge Point has implemented an Authorization Cache, then upon receipt of a StartTransaction.conf PDU the Charge
Point SHALL update the cache entry, if the idTag is not in the Local Authorization List, with the IdTagInfo value from
the response as described under Authorization Cache.

It is likely that The Central System applies sanity checks to the data contained in a StartTransaction.req it received.
The outcome of such sanity checks SHOULD NOT ever cause the Central System to not respond with a StartTransaction.conf.
Failing to respond with a StartTransaction.conf will only cause the Charge Point to try the same message again as
specified in Error responses to transaction-related messages.

> **Errata v4.0, item 3.17: Unclear how to handle: StartTransaction.conf with idTagInfo not Accepted.**
>
> It is not (clearly) defined what a Charge Point should do when it receives a StartTransaction.conf with authorization
> status other then Accepted, when it is online. The following text should be moved from section
> [3.5.4](#354-unknown-offline-authorization) to this section:
>
> "When the authorization status in the StartTransaction.conf is not Accepted, and the transaction is still ongoing, the
> Charge Point SHOULD:
>
> - when StopTransactionOnInvalidId is set to true: stop the transaction normally as stated in Stop Transaction. The
>   Reason field in the Stop Transaction request should be set to DeAuthorized. If the Charge Point has the possibility
>   to lock the Charging Cable, it SHOULD keep the Charging Cable locked until the owner presents his identifier.
> - when StopTransactionOnInvalidId is set to false: only stop energy delivery to the vehicle.
>
> Note: In the case of an invalid identifier, an operator MAY choose to charge the EV with a minimum amount of energy so
> the EV is able to drive away. This amount is controlled by the optional configuration key: MaxEnergyOnInvalidId."

<!-- -->

> **Errata v4.0, item 3.18: How to deliver Transaction related messages when no transactionId is known.**
>
> *Additional text (at the end of section 4.8):* If the Charge Point was unable to deliver the StartTransaction.req
> despite repeated attempts, or if the Central System was unable to deliver the StartTransaction.conf response, then the
> Charge Point will not receive a transactionId.
>
> In that case, the Charge Point SHALL send any Transaction related messages for this transaction to the Central System
> with a transactionId = -1. The Central System SHALL respond as if these messages refer to a valid transactionId, so
> that the Charge Point is not blocked by this.

### 4.9. Status Notification

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: StatusNotification.req(connectorId, errorCode, status, [timestamp], [info], [vendorId], [vendorErrorCode])
    CS-->>CP: StatusNotification.conf()
```

> *Figure 20. Sequence Diagram: Status Notification*

A Charge Point sends a notification to the Central System to inform the Central System about a status change or an error
within the Charge Point. The following table depicts changes from a previous status (left column) to a new status (upper
row) upon which a Charge Point MAY send a StatusNotification.req PDU to the Central System.

> **Errata v4.0, item 3.19: Not defined that StatusNotification should always be send.**
>
> *Old text:* a Charge Point MAY send a StatusNotification.req PDU to the Central System.
>
> *New text:* a Charge Point SHALL send a StatusNotification.req PDU to the Central System, taking into account some
> minimum status duration.

<!-- -->

> The *Occupied* state as defined in previous OCPP versions is no longer relevant. The *Occupied* state is split into
> five new statuses: *Preparing, Charging, SuspendedEV, SuspendedEVSE* and *Finishing*.

<!-- -->

> EVSE is used in Status Notification instead of Socket or Charge Point for future compatibility.

The following table describes which status transitions are possible:

| State From \ To: | 1 Available | 2 Prepairing | 3 Charging | 4 SuspendedEV | 5 SuspendedEVSE | 6 Finishing | 7 Reserved | 8 Unavailable | 9 Faulted |
|---|---|---|---|---|---|---|---|---|---|
| **A** Available     |        | **A2** | **A3** | **A4** | **A5** |        | **A7** | **A8** | **A9** |
| **B** Preparing     | **B1** |        | **B3** | **B4** | **B5** | **B6** |        |        | **B9** |
| **C** Charging      | **C1** |        |        | **C4** | **C5** | **C6** |        | **C8** | **C9** |
| **D** SuspendedEV   | **D1** |        | **D3** |        | **D5** | **D6** |        | **D8** | **D9** |
| **E** SuspendedEVSE | **E1** |        | **E3** | **E4** |        | **E6** |        | **E8** | **E9** |
| **F** Finishing     | **F1** | **F2** |        |        |        |        |        | **F8** | **F9** |
| **G** Reserved      | **G1** | **G2** |        |        |        |        |        | **G8** | **G9** |
| **H** Unavailable   | **H1** | **H2** | **H3** | **H4** | **H5** |        |        |        | **H9** |
| **I** Faulted       | **I1** | **I2** | **I3** | **I4** | **I5** | **I6** | **I7** | **I8** |        |

> **Errata v4.0, item 4.9: Typo in table: Preparing**
>
> The title of column 2 contains a typo.
>
> *Old text:* Prepairing
>
> *New text:* Preparing

<!-- -->

> The table above is only applicable to ConnectorId > 0. For ConnectorId 0, only a limited set is applicable, namely:
> Available, Unavailable and Faulted.

The next table describes events that may lead to a status change:

|  | DESCRIPTION |
|---|---|
| **A2** | Usage is initiated (e.g. insert plug, bay occupancy detection, present idTag, push start button, receipt of a RemoteStartTransaction.req) |
| **A3** | Can be possible in a Charge Point without an authorization means |
| **A4** | Similar to `A3` but the EV does not start charging |
| **A5** | Similar to `A3` but the EVSE does not allow charging |
| **A7** | A Reserve Now message is received that reserves the connector |
| **A8** | A Change Availability message is received that sets the connector to *Unavailable* |
| **A9** | A fault is detected that prevents further charging operations |
| **B1** | Intended usage is ended (e.g. plug removed, bay no longer occupied, second presentation of idTag, time out (configured by the configuration key: `ConnectionTimeOut`) on expected user action) |
| **B3** | All prerequisites for charging are met and charging process starts |
| **B4** | All prerequisites for charging are met but EV does not start charging |
| **B5** | All prerequisites for charging are met but EVSE does not allow charging |
| **B6** | Timed out. Usage was initiated (e.g. insert plug, bay occupancy detection), but idTag not presented within timeout. |
| **B9** | A fault is detected that prevents further charging operations |
| **C1** | Charging session ends while no user action is required (e.g. fixed cable was removed on EV side) |
| **C4** | Charging stops upon EV request (e.g. S2 is opened) |
| **C5** | Charging stops upon EVSE request (e.g. smart charging restriction, transaction is invalidated by the AuthorizationStatus in a StartTransaction.conf) |
| **C6** | Transaction is stopped by user or a Remote Stop Transaction message and further user action is required (e.g. remove cable, leave parking bay) |
| **C8** | Charging session ends, no user action is required and the connector is scheduled to become *Unavailable* |
| **C9** | A fault is detected that prevents further charging operations |
| **D1** | Charging session ends while no user action is required |
| **D3** | Charging resumes upon request of the EV (e.g. S2 is closed) |
| **D5** | Charging is suspended by EVSE (e.g. due to a smart charging restriction) |
| **D6** | Transaction is stopped and further user action is required |
| **D8** | Charging session ends, no user action is required and the connector is scheduled to become *Unavailable* |
| **D9** | A fault is detected that prevents further charging operations |
| **E1** | Charging session ends while no user action is required |
| **E3** | Charging resumes because the EVSE restriction is lifted |
| **E4** | The EVSE restriction is lifted but the EV does not start charging |
| **E6** | Transaction is stopped and further user action is required |
| **E8** | Charging session ends, no user action is required and the connector is scheduled to become *Unavailable* |
| **E9** | A fault is detected that prevents further charging operations |
| **F1** | All user actions completed |
| **F2** | User restart charging session (e.g. reconnects cable, presents idTag again), thereby creating a new Transaction |
| **F8** | All user actions completed and the connector is scheduled to become *Unavailable* |
| **F9** | A fault is detected that prevents further charging operations |
| **G1** | Reservation expires or a Cancel Reservation message is received |
| **G2** | Reservation identity is presented |
| **G8** | Reservation expires or a Cancel Reservation message is received and the connector is scheduled to become *Unavailable* |
| **G9** | A fault is detected that prevents further charging operations |
| **H1** | Connector is set *Available* by a Change Availability message |
| **H2** | Connector is set *Available* after a user had interacted with the Charge Point |
| **H3** | Connector is set *Available* and no user action is required to start charging |
| **H4** | Similar to `H3` but the EV does not start charging |
| **H5** | Similar to `H3` but the EVSE does not allow charging |
| **H9** | A fault is detected that prevents further charging operations |
| **I1-I8** | Fault is resolved and status returns to the pre-fault state |

> A Charge Point Connector MAY have any of the 9 statuses as shown in the table above. For ConnectorId 0, only a limited
> set is applicable, namely: Available, Unavailable and Faulted. The status of ConnectorId 0 has no direct connection to
> the status of the individual Connectors (>0).

<!-- -->

> If charging is suspended both by the EV and the EVSE, status *SuspendedEVSE* SHALL have precedence over status
> *SuspendedEV*.

<!-- -->

> When a Charge Point or a Connector is set to status *Unavailable* by a Change Availability command, the 'Unavailable'
> status MUST be persistent across reboots. The Charge Point MAY use the *Unavailable* status internally for other
> purposes (e.g. while updating firmware or waiting for an initial *Accepted* RegistrationStatus).

As the status *Occupied* has been split into five new statuses (*Preparing, Charging, SuspendedEV, SuspendedEVSE* and
*Finishing*), more StatusNotification.req PDUs will be sent from Charge Point to the Central System. For instance, when
a transaction is started, the Connector status would successively change from *Preparing* to *Charging* with a short
*SuspendedEV* and/or *SuspendedEVSE* inbetween, possibly within a couple of seconds.

To limit the number of transitions, the Charge Point MAY omit sending a StatusNotification.req if it was active for less
time than defined in the optional configuration key `MinimumStatusDuration`. This way, a Charge Point MAY choose not to
send certain StatusNotification.req PDUs.

> A Charge Point manufacturer MAY have implemented a minimal status duration for certain status transitions separate of
> the `MinimumStatusDuration` setting. The time set in `MinimumStatusDuration` will be added to this default delay.
> Setting `MinimumStatusDuration` to zero SHALL NOT override the default manufacturer’s minimal status duration.

<!-- -->

> Setting a high `MinimumStatusDuration` time may result in the delayed sending of all StatusNotifications, since the
> Charge Point will only send the StatusNotification.req once the `MinimumStatusDuration` time is passed.

The Charge Point MAY send a StatusNotification.req PDU to inform the Central System of fault conditions. When the
'status' field is not *Faulted*, the condition should be considered a warning since charging operations are still
possible.

> ChargePointErrorCode *EVCommunicationError* SHALL only be used with status Preparing, SuspendedEV, SuspendedEVSE and
> Finishing and be treated as warning.

When a Charge Point is configured with `StopTransactionOnEVSideDisconnect` set to *false*, a transaction is running and
the EV becomes disconnected on EV side, then a StatusNotification.req with the state: *SuspendedEV* SHOULD be send to
the Central System, with the 'errorCode' field set to: 'NoError'. The Charge Point SHOULD add additional information in
the 'info' field, Notifying the Central System with the reason of suspension: 'EV side disconnected'. The current
transaction is not stopped.

When a Charge Point is configured with `StopTransactionOnEVSideDisconnect` set to *true*, a transaction is running and
the EV becomes disconnected on EV side, then a StatusNotification.req with the state: 'Finishing' SHOULD be send to the
Central System, with the 'errorCode' field set to: 'NoError'. The Charge Point SHOULD add additional information in the
'info' field, Notifying the Central System with the reason of stopping: 'EV side disconnected'. The current transaction
is stopped.

When a Charge Point connects to a Central System after having been offline, it updates the Central System about its
status according to the following rules:

1. The Charge Point SHOULD send a StatusNotification.req PDU with its current status if the status changed while the
   Charge Point was *offline*.
2. The Charge Point MAY send a StatusNotification.req PDU to report an error that occurred while the Charge Point was
   *offline*.
3. The Charge Point SHOULD NOT send StatusNotification.req PDUs for historical status change events that happened while
   the Charge Point was offline and that do not inform the Central System of Charge Point errors or the Charge Point’s
   current status.
4. The StatusNotification.req messages MUST be sent in the order in which the events that they describe occurred.

Upon receipt of a StatusNotification.req PDU, the Central System SHALL respond with a StatusNotification.conf PDU.

> **Errata v4.0, item 3.22: Not defined that StatusNotification should always be send after BootNotification accepted.**
>
> *Additional text:* After the Central System accept a Charge Point by sending a BootNotification.conf with a status
> Accepted, the Charge Point SHALL send a StatusNotification.req PDU for connectorId 0 and all connectors with the
> current status.

### 4.10. Stop Transaction

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CP->>CS: StopTransaction.req(meterStop, timestamp, transactionId, reason, [idTag], [transactionData])
    CS-->>CP: StopTransaction.conf([idTagInfo])
```

> *Figure 21. Sequence Diagram: Stop Transaction*

When a transaction is stopped, the Charge Point SHALL send a StopTransaction.req PDU, notifying to the Central System
that the transaction has stopped.

A StopTransaction.req PDU MAY contain an optional TransactionData element to provide more details about transaction
usage. The optional TransactionData element is a container for any number of MeterValues, using the same data structure
as the **meterValue** elements of the MeterValues.req PDU (See section MeterValues)

Upon receipt of a StopTransaction.req PDU, the Central System SHALL respond with a StopTransaction.conf PDU.

> The Central System cannot prevent a transaction from stopping. It MAY only inform the Charge Point it has received the
> StopTransaction.req and MAY send information about the idTag used to stop the transaction. This information SHOULD be
> used to update the Authorization Cache, if implemented.

The idTag in the request PDU MAY be omitted when the Charge Point itself needs to stop the transaction. For instance,
when the Charge Point is requested to reset.

If a transaction is ended in a normal way (e.g. EV-driver presented his identification to stop the transaction), the
Reason element MAY be omitted and the Reason SHOULD be assumed 'Local'. If the transaction is not ended normally, the
Reason SHOULD be set to a correct value. As part of the normal transaction termination, the Charge Point SHALL unlock
the cable (if not permanently attached).

The Charge Point MAY unlock the cable (if not permanently attached) when the cable is disconnected at the EV. If
supported, this functionality is reported and controlled by the configuration key `UnlockConnectorOnEVSideDisconnect`.

The Charge Point MAY stop a running transaction when the cable is disconnected at the EV. If supported, this
functionality is reported and controlled by the configuration key `StopTransactionOnEVSideDisconnect`.

If `StopTransactionOnEVSideDisconnect` is set to *false*, the transaction SHALL not be stopped when the cable is
disconnected from the EV. If the EV is reconnected, energy transfer is allowed again. In this case there is no mechanism
to prevent other EVs from charging and disconnecting during that same ongoing transaction. With
`UnlockConnectorOnEVSideDisconnect` set to *false*, the Connector SHALL remain locked at the Charge Point until the user
presents the identifier.

By setting `StopTransactionOnEVSideDisconnect` to *true*, the transaction SHALL be stopped when the cable is
disconnected from the EV. If the EV is reconnected, energy transfer is not allowed until the transaction is stopped and
a new transaction is started. If `UnlockConnectorOnEVSideDisconnect` is set to *true*, also the Connector on the Charge
Point will be unlocked.

> If `StopTransactionOnEVSideDisconnect` is set to *false*, this SHALL have priority over
> `UnlockConnectorOnEVSideDisconnect`. In other words: cables always remain locked when the cable is disconnected at EV
> side when `StopTransactionOnEVSideDisconnect` is *false*.

<!-- -->

> Setting `StopTransactionOnEVSideDisconnect` to *true* will prevent sabotage acts to stop the energy flow by unplugging
> not locked cables on EV side.

It is likely that The Central System applies sanity checks to the data contained in a StopTransaction.req it received.
The outcome of such sanity checks SHOULD NOT ever cause the Central System to not respond with a StopTransaction.conf.
Failing to respond with a StopTransaction.conf will only cause the Charge Point to try the same message again as
specified in Error responses to transaction-related messages.

If Charge Point has implemented an Authorization Cache, then upon receipt of a StopTransaction.conf PDU the Charge Point
SHALL update the cache entry, if the idTag is not in the Local Authorization List, with the IdTagInfo value from the
response as described under Authorization Cache.

## 5. Operations Initiated by Central System

### 5.1. Cancel Reservation

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: CancelReservation.req(reservationId)
    CP-->>CS: CancelReservation.conf(status)
```

> *Figure 22. Sequence Diagram: Cancel Reservation*

To cancel a reservation the Central System SHALL send an CancelReservation.req PDU to the Charge Point.

If the Charge Point has a reservation matching the reservationId in the request PDU, it SHALL return status ‘Accepted’.
Otherwise it SHALL return ‘Rejected’.

### 5.2. Change Availability

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: ChangeAvailability.req(connectorId, type)
    CP-->>CS: ChangeAvailability.conf(status)
```

> *Figure 23. Sequence Diagram: Change Availability*

Central System can request a Charge Point to change its availability. A Charge Point is considered available
(“operative”) when it is charging or ready for charging. A Charge Point is considered unavailable when it does not allow
any charging. The Central System SHALL send a ChangeAvailability.req PDU for requesting a Charge Point to change its
availability. The Central System can change the availability to available or unavailable.

Upon receipt of a ChangeAvailability.req PDU, the Charge Point SHALL respond with a ChangeAvailability.conf PDU. The
response PDU SHALL indicate whether the Charge Point is able to change to the requested availability or not. When a
transaction is in progress Charge Point SHALL respond with availability status 'Scheduled' to indicate that it is
scheduled to occur after the transaction has finished.

In the event that Central System requests Charge Point to change to a status it is already in, Charge Point SHALL
respond with availability status ‘Accepted’.

When an availability change requested with a ChangeAvailability.req PDU has happened, the Charge Point SHALL inform
Central System of its new availability status with a StatusNotification.req as described there.

> In the case the ChangeAvailability.req contains ConnectorId = 0, the status change applies to the Charge Point and all
> Connectors.

<!-- -->

> Persistent states: for example: Connector set to Unavailable shall persist a reboot.

### 5.3. Change Configuration

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: ChangeConfiguration.req(key, value)
    CP-->>CS: ChangeConfiguration.conf(status)
```

> *Figure 24. Sequence Diagram: Change Configuration*

Central System can request a Charge Point to change configuration parameters. To achieve this, Central System SHALL send
a ChangeConfiguration.req. This request contains a key-value pair, where "key" is the name of the configuration setting
to change and "value" contains the new setting for the configuration setting.

Upon receipt of a ChangeConfiguration.req Charge Point SHALL reply with a ChangeConfiguration.conf indicating whether it
was able to apply the change to its configuration. Content of "key" and "value" is not prescribed. The Charge Point
SHALL set the status field in the ChangeConfiguration.conf according to the following rules:

- If the change was applied successfully, and the change if effective immediately, the Charge Point SHALL respond with a
  status 'Accepted'.
- If the change was applied successfully, but a reboot is needed to make it effective, the Charge Point SHALL respond
  with status 'RebootRequired'.
- If "key" does not correspond to a configuration setting supported by Charge Point, it SHALL respond with a status
  'NotSupported'.
- If the Charge Point did not set the configuration, and none of the previous statuses applies, the Charge Point SHALL
  respond with status 'Rejected'.

> Examples of Change Configuration requests to which a Charge Point responds with a ChangeConfiguration.conf with a
> status of 'Rejected' are requests with out-of-range values and requests with values that do not conform to an expected
> format.

If a key value is defined as a CSL, it MAY be accompanied with a `[KeyName]MaxLength` key, indicating the max length of
the CSL in items. If this key is not set, a safe value of 1 (one) item SHOULD be assumed.

### 5.4. Clear Cache

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: ClearCache.req()
    CP-->>CS: ClearCache.conf(status)
```

> *Figure 25. Sequence Diagram: Clear Cache*

Central System can request a Charge Point to clear its Authorization Cache. The Central System SHALL send a
ClearCache.req PDU for clearing the Charge Point’s Authorization Cache.

Upon receipt of a ClearCache.req PDU, the Charge Point SHALL respond with a ClearCache.conf PDU. The response PDU SHALL
indicate whether the Charge Point was able to clear its Authorization Cache.

> **Errata v4.0, item 3.23: Clear Cache when Cache is not implemented not defined.**
>
> *Additional text:* When the Authorization Cache is not implemented and the Charge Point receives a ClearCache.req
> message. The Charge Point SHALL response with ClearCache.conf with the status: Rejected.

### 5.5. Clear Charging Profile

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: ClearChargingProfile.req([id], [connectorId], [chargingProfilePurpose], [stackLevel])
    CP-->>CS: ClearChargingProfile.conf(status)
```

> *Figure 26. Sequence Diagram: Clear Charging Profile*

If the Central System wishes to clear some or all of the charging profiles that were previously sent the Charge Point,
it SHALL use the ClearChargingProfile.req PDU.

The Charge Point SHALL respond with a ClearChargingProfile.conf PDU specifying whether it was able to process the
request.

> **Errata v4.0, item 3.25: Unclear how to match fields in a ClearChargingProfile request**
>
> *Note to add at the end of this section:* If no fields are specified in the ClearChargingProfile.req message, then
> Charge Point SHALL clear all ChargingProfiles. If one or more fields are specified in the ClearChargingProfile.req
> message, then Charge Point SHALL clear all ChargingProfiles that match (logical AND) all of the provided fields.

### 5.6. Data Transfer

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: DataTransfer.req(vendorId, [messageId], [data])
    CP-->>CS: DataTransfer.conf(status, [data])
```

> *Figure 27. Sequence Diagram: Data Transfer*

If the Central System needs to send information to a Charge Point for a function not supported by OCPP, it SHALL use the
DataTransfer.req PDU.

Behaviour of this operation is identical to the Data Transfer operation initiated by the Charge Point. See Data Transfer
for details.

### 5.7. Get Composite Schedule

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: GetCompositeSchedule.req(connectorId, duration, [schedulingUnit])
    CP-->>CS: GetCompositeSchedule.req(status, [connectorId], [scheduleStart], [chargingSchedule])
```

> *Figure 28. Sequence Diagram: Get Composite Schedule*

The Central System MAY request the Charge Point to report the Composite Charging Schedule by sending a
GetCompositeSchedule.req PDU. The reported schedule, in the GetCompositeSchedule.conf PDU, is the result of the
calculation of all active schedules and possible local limits present in the Charge Point. Local Limits might be taken
into account.

Upon receipt of a GetCompositeSchedule.req, the Charge Point SHALL calculate the Composite Charging Schedule intervals,
from the moment the request PDU is received: Time X, up to X + Duration, and send them in the GetCompositeSchedule.conf
PDU to the Central System.

> **Errata v4.0, item 3.29: Get Composite Schedule: First sentences is not clear**
>
> *Old text:* Upon receipt of a GetCompositeSchedule.req, the Charge Point SHALL calculate the Composite Charging
> Schedule intervals, from the moment the request PDU is received: Time X, up to X + Duration, and send them in the
> GetCompositeSchedule.conf PDU to the central system.
>
> *New text:* Upon receipt of a GetCompositeSchedule.req, the Charge Point SHALL calculate the scheduled time intervals
> from the moment of message receipt up to the Duration (in seconds) and send them to the central system.

If the ConnectorId in the request is set to '0', the Charge Point SHALL report the total expected power or current the
Charge Point expects to consume from the grid during the requested time period.

> Please note that the charging schedule sent by the charge point is only indicative for that point in time. this
> schedule might change over time due to external causes (for instance, local balancing based on grid connection
> capacity is active and one Connector becomes available).

If the Charge Point is not able to report the requested schedule, for instance if the connectorId is unknown, it SHALL
respond with a status Rejected.

> **Errata v4.0, item 3.24: Missing requirement about chargingRateUnit in GetCompositeSchedule**
>
> The errata sheet names section 5.8; the item is about Get Composite Schedule, which is 5.7 in this document.
>
> *Note to add at the end of this section:* If an invalid value is used for chargingRateUnit in
> GetCompositeSchedule.req, e.g. when using a value for chargingRateUnit that is not 'A' or 'W', then Charge Point SHALL
> respond with RPC Framework CALLERROR: PropertyConstraintViolation (JSON) or SOAP Fault: Sender, ProtocolError (SOAP).

### 5.8. Get Configuration

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: GetConfiguration.req([key])
    CP-->>CS: GetConfiguration.conf(configurationKey, [unknownKey])
```

> *Figure 29. Sequence Diagram: Get Configuration*

To retrieve the value of configuration settings, the Central System SHALL send a GetConfiguration.req PDU to the Charge
Point.

If the list of keys in the request PDU is empty or missing (it is optional), the Charge Point SHALL return a list of all
configuration settings in GetConfiguration.conf. Otherwise Charge Point SHALL return a list of recognized keys and their
corresponding values and read-only state. Unrecognized keys SHALL be placed in the response PDU as part of the optional
unknown key list element of GetConfiguration.conf.

The number of configuration keys requested in a single PDU MAY be limited by the Charge Point. This maximum can be
retrieved by reading the configuration key `GetConfigurationMaxKeys`.

### 5.9. Get Diagnostics

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: GetDiagnostics.req(location, [retries]. [retryInterval], [startTime], [stopTime])
    CP-->>CS: GetDiagnostics.conf([fileName])

    Note left of CP: Uploading diagnostics file...
    CP->>CS: DiagnosticsStatusNotification.req(status: Uploading)
    CS-->>CP: DiagnosticsStatusNotification.conf()

    Note left of CP: Uploaded diagnostics file...
    CP->>CS: DiagnosticsStatusNotification.req(status: Uploaded)
    CS-->>CP: DiagnosticsStatusNotification.conf()
```

> *Figure 30. Sequence Diagram: Get Diagnostics*

Central System can request a Charge Point for diagnostic information. The Central System SHALL send a GetDiagnostics.req
PDU for getting diagnostic information of a Charge Point with a location where the Charge Point MUST upload its
diagnostic data to and optionally a begin and end time for the requested diagnostic information.

Upon receipt of a GetDiagnostics.req PDU, and if diagnostics information is available then Charge Point SHALL respond
with a GetDiagnostics.conf PDU stating the name of the file containing the diagnostic information that will be uploaded.
Charge Point SHALL upload a single file. Format of the diagnostics file is not prescribed. If no diagnostics file is
available, then GetDiagnostics.conf SHALL NOT contain a file name.

During uploading of a diagnostics file, the Charge Point MUST send DiagnosticsStatusNotification.req PDUs to keep the
Central System updated with the status of the upload process.

### 5.10. Get Local List Version

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: GetLocalListVersion.req()
    CP-->>CS: GetLocalListVersion.conf(listVersion)
```

> *Figure 31. Sequence Diagram: Get Local List Version*

In order to support synchronisation of the Local Authorization List, Central System can request a Charge Point for the
version number of the Local Authorization List. The Central System SHALL send a GetLocalListVersion.req PDU to request
this value.

Upon receipt of a GetLocalListVersion.req PDU Charge Point SHALL respond with a GetLocalListVersion.conf PDU containing
the version number of its Local Authorization List. A version number of 0 (zero) SHALL be used to indicate that the
local authorization list is empty, and a version number of -1 SHALL be used to indicate that the Charge Point does not
support Local Authorization Lists.

### 5.11. Remote Start Transaction

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: RemoteStartTransaction.req(idTag, [connectorId], [chargingProfile])
    CP-->>CS: RemoteStartTransaction.conf(status)
```

> *Figure 32. Sequence Diagram: Remote Start Transaction*

Central System can request a Charge Point to start a transaction by sending a RemoteStartTransaction.req. Upon receipt,
the Charge Point SHALL reply with RemoteStartTransaction.conf and a status indicating whether it has accepted the
request and will attempt to start a transaction.

The effect of the RemoteStartTransaction.req message depends on the value of the `AuthorizeRemoteTxRequests`
configuration key in the Charge Point.

- If the value of `AuthorizeRemoteTxRequests` is *true*, the Charge Point SHALL behave as if in response to a local
  action at the Charge Point to start a transaction with the idTag given in the RemoteStartTransaction.req message. This
  means that the Charge Point will first try to authorize the idTag, using the Local Authorization List, Authorization
  Cache and/or an Authorize.req request. A transaction will only be started after authorization was obtained.
- If the value of `AuthorizeRemoteTxRequests` is *false*, the Charge Point SHALL immediately try to start a transaction
  for the idTag given in the RemoteStartTransaction.req message. Note that after the transaction has been started, the
  Charge Point will send a StartTransaction request to the Central System, and the Central System will check the
  authorization status of the idTag when processing this StartTransaction request.

The following typical use cases are the reason for Remote Start Transaction:

- Enable a CPO operator to help an EV driver that has problems starting a transaction.
- Enable mobile apps to control charging transactions via the Central System.
- Enable the use of SMS to control charging transactions via the Central System.

The RemoteStartTransaction.req SHALL contain an identifier (idTag), which Charge Point SHALL use, if it is able to start
a transaction, to send a StartTransaction.req to Central System. The transaction is started in the same way as described
in StartTransaction. The RemoteStartTransaction.req MAY contain a connector id if the transaction is to be started on a
specific connector. When no connector id is provided, the Charge Point is in control of the connector selection. A
Charge Point MAY reject a RemoteStartTransaction.req without a connector id.

The Central System MAY include a ChargingProfile in the RemoteStartTransaction request. The purpose of this
ChargingProfile SHALL be set to TxProfile. If accepted, the Charge Point SHALL use this ChargingProfile for the
transaction.

> If a Charge Point without support for Smart Charging receives a RemoteStartTransaction.req with a Charging Profile,
> this parameter SHOULD be ignored.

### 5.12. Remote Stop Transaction

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: RemoteStopTransaction.req(transactionId)
    CP-->>CS: RemoteStopTransaction.conf(status)
```

> *Figure 33. Sequence Diagram: Remote Stop Transaction*

Central System can request a Charge Point to stop a transaction by sending a RemoteStopTransaction.req to Charge Point
with the identifier of the transaction. Charge Point SHALL reply with RemoteStopTransaction.conf and a status indicating
whether it has accepted the request and a transaction with the given transactionId is ongoing and will be stopped.

This remote request to stop a transaction is equal to a local action to stop a transaction. Therefore, the transaction
SHALL be stopped, The Charge Point SHALL send a StopTransaction.req and, if applicable, unlock the connector.

The following two main use cases are the reason for Remote Stop Transaction:

- Enable a CPO operator to help an EV driver that has problems stopping a transaction.
- Enable mobile apps to control charging transactions via the Central System.

### 5.13. Reserve Now

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: ReserveNow.req(connectorId, expiryDate, idTag, reservationId, [parentIdTag])
    CP-->>CS: ReserveNow.conf(status)
```

> *Figure 34. Sequence Diagram: Reserve Now*

A Central System can issue a ReserveNow.req to a Charge Point to reserve a connector for use by a specific idTag.

To request a reservation the Central System SHALL send a ReserveNow.req PDU to a Charge Point. The Central System MAY
specify a connector to be reserved. Upon receipt of a ReserveNow.req PDU, the Charge Point SHALL respond with a
ReserveNow.conf PDU.

If the reservationId in the request matches a reservation in the Charge Point, then the Charge Point SHALL replace that
reservation with the new reservation in the request.

If the reservationId does not match any reservation in the Charge Point, then the Charge Point SHALL return the status
value ‘Accepted’ if it succeeds in reserving a connector. The Charge Point SHALL return ‘Occupied’ if the Charge Point
or the specified connector are occupied. The Charge Point SHALL also return ‘Occupied’ when the Charge Point or
connector has been reserved for the same or another idTag. The Charge Point SHALL return ‘Faulted’ if the Charge Point
or the connector are in the Faulted state. The Charge Point SHALL return ‘Unavailable’ if the Charge Point or connector
are in the Unavailable state. The Charge Point SHALL return ‘Rejected’ if it is configured not to accept reservations.

If the Charge Point accepts the reservation request, then it SHALL refuse charging for all incoming idTags on the
reserved connector, except when the incoming idTag or the parent idTag match the idTag or parent idTag of the
reservation.

When the configuration key: `ReserveConnectorZeroSupported` is set to *true* the Charge Point supports reservations on
connector 0. If the connectorId in the reservation request is 0, then the Charge Point SHALL NOT reserve a specific
connector, but SHALL make sure that at any time during the validity of the reservation, one connector remains available
for the reserved idTag. If the configuration key: `ReserveConnectorZeroSupported` is not set or set to *false*, the
Charge Point SHALL return ‘Rejected’

If the parent idTag in the reservation has a value (it is optional), then in order to determine the parent idTag that is
associated with an incoming idTag, the Charge Point MAY look it up in its Local Authorization List or Authorization
Cache. If it is not found in the Local Authorization List or Authorization Cache, then the Charge Point SHALL send an
Authorize.req for the incoming idTag to the Central System. The Authorize.conf response MAY contain the parent-id.

A reservation SHALL be terminated on the Charge Point when either (1) a transaction is started for the reserved idTag or
parent idTag and on the reserved connector or any connector when the reserved connectorId is 0, or (2) when the time
specified in expiryDate is reached, or (3) when the Charge Point or connector are set to Faulted or Unavailable. If a
transaction for the reserved idTag is started, then Charge Point SHALL send the reservationId in the
StartTransaction.req PDU (see Start Transaction) to notify the Central System that the reservation is terminated.

When a reservation expires, the Charge Point SHALL terminate the reservation and make the connector available. The
Charge Point SHALL send a status notification to notify the Central System that the reserved connector is now available.

If Charge Point has implemented an Authorization Cache, then upon receipt of a ReserveNow.conf PDU the Charge Point
SHALL update the cache entry, if the idTag is not in the Local Authorization List, with the IdTagInfo value from the
response as described under Authorization Cache.

> It is RECOMMENDED to validate the Identifier with an authorize.req after reception of a ReserveNow.req and before the
> start of the transaction.

### 5.14. Reset

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: Reset.req(type)
    CP-->>CS: Reset.conf(status)
```

> *Figure 35. Sequence Diagram: Reset*

The Central System SHALL send a Reset.req PDU for requesting a Charge Point to reset itself. The Central System can
request a hard or a soft reset. Upon receipt of a Reset.req PDU, the Charge Point SHALL respond with a Reset.conf PDU.
The response PDU SHALL include whether the Charge Point will attempt to reset itself.

After receipt of a Reset.req, The Charge Point SHALL send a StopTransaction.req for any ongoing transaction before
performing the reset. If the Charge Point fails to receive a StopTransaction.conf form the Central System, it shall
queue the StopTransaction.req.

At receipt of a soft reset, the Charge Point SHALL stop ongoing transactions gracefully and send StopTransaction.req for
every ongoing transaction. It should then restart the application software (if possible, otherwise restart the
processor/controller).

At receipt of a hard reset the Charge Point SHALL restart (all) the hardware, it is not required to gracefully stop
ongoing transaction. If possible the Charge Point sends a StopTransaction.req for previously ongoing transactions after
having restarted and having been accepted by the Central System via a BootNotification.conf. This is a last resort
solution for a not correctly functioning Charge Points, by sending a "hard" reset, (queued) information might get lost.

> Persistent states: for example: Connector set to Unavailable shall persist.

### 5.15. Send Local List

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: SendLocalList.req(listVersion, updateType, [localAuthorisationList])
    CP-->>CS: SendLocalList.conf(status)
```

> *Figure 36. Sequence Diagram: Send Local List*

Central System can send a Local Authorization List that a Charge Point can use for authorization of idTags. The list MAY
be either a full list to replace the current list in the Charge Point or it MAY be a differential list with updates to
be applied to the current list in the Charge Point.

The Central System SHALL send a SendLocalList.req PDU to send the list to a Charge Point. The SendLocalList.req PDU
SHALL contain the type of update (full or differential) and the version number that the Charge Point MUST associate with
the local authorization list after it has been updated.

Upon receipt of a SendLocalList.req PDU, the Charge Point SHALL respond with a SendLocalList.conf PDU. The response PDU
SHALL indicate whether the Charge Point has accepted the update of the local authorization list. If the status is Failed
or VersionMismatch and the updateType was Differential, then Central System SHOULD retry sending the full local
authorization list with updateType Full.

### 5.16. Set Charging Profile

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    alt at start of transaction
        CP->>CS: StartTransaction.req(connectorId, idTag, meterStart, timestamp [reservationId])
        CS-->>CP: StartTransaction.conf(idTagInfo, transactionId)
        CS->>CP: SetChargingProfile.req(ConnectorId, csChargingProfiles)
        CP-->>CS: SetChargingProfile.conf(status)
    else otherwise
        CS->>CP: SetChargingProfile.req(ConnectorId, csChargingProfiles)
        CP-->>CS: SetChargingProfile.conf(status)
    end
```

> *Figure 37. Sequence Diagram: Set Charging Profile*

A Central System can send a SetChargingProfile.req to a Charge Point, to set a charging profile, in the following
situations:

- At the start of a transaction to set the charging profile for the transaction;
- In a RemoteStartTransaction.req sent to a Charge Point
- During a transaction to change the active profile for the transaction;
- Outside the context of a transaction as a separate message to set a charging profile to a local controller, Charge
  Point, or a default charging profile to a connector.

> To prevent mismatch between transactions and a TxProfile, The Central System SHALL include the transactionId in a
> SetChargingProfile.req if the profile applies to a specific transaction.

These situations are described below.

#### 5.16.1. Setting a charging profile at start of transaction

If the Central System receives a StartTransaction.req the Central System SHALL respond with a StartTransaction.conf. If
there is a need for a charging profile, The Central System MAY choose to send a SetChargingProfile.req to the Charge
Point.

It is RECOMMENDED to check the timestamp in the StartTransaction.req PDU prior to sending a charging profile to check if
the transaction is likely to be still ongoing. The StartTransaction.req might have been cached during an *offline*
period.

#### 5.16.2. Setting a charge profile in a RemoteStartTransaction request

The Central System MAY include a charging profile in a RemoteStartTransaction request.

If the Central System includes a ChargingProfile, the ChargingProfilePurpose MUST be set to TxProfile and the
transactionId SHALL NOT be set.

> The Charge Point SHALL apply the given profile to the newly started transaction. This transaction will get a
> transactionId assigned by Central System via a StartTransaction.conf. When the Charge Point receives a
> SetChargingProfile.req, with the *transactionId* for this transaction, with the same StackLevel as the profile given
> in the RemoteStartTransaction.req, the Charge Point SHALL replace the existing charging profile, otherwise it SHALL
> install/stack the profile next to the already existing profile(s).

#### 5.16.3. Setting a charging profile during a transaction.

The Central System MAY send a charging profile to a Charge Point to update the charging profile for that transaction.
The Central System SHALL use the SetChargingProfile.req PDU for that purpose. If a charging profile with the same
chargingProfileId, or the same combination of stackLevel / ChargingProfilePurpose, exists on the Charge Point, the new
charging profile SHALL replace the existing charging profile, otherwise it SHALL be added. The Charge Point SHALL then
re-evaluate its collection of charge profiles to determine which charging profile will become active. In order to ensure
that the updated charging profile applies only to the current transaction, the chargingProfilePurpose of the
ChargingProfile MUST be set to TxProfile. (See section: Charging Profile Purposes)

> **Errata v4.0, item 3.8: Effect of updating or deleting TxDefaultProfile during a transaction not defined**
>
> *Additional text:* When the ongoing transaction is not using a ChargingProfile or using the TxDefaultProfile, and a
> new or updated TxDefaultProfile is received, the transaction SHALL continue, but switch to using the new or updated
> TxDefaultProfile.

#### 5.16.4. Setting a charging profile outside of a transaction

The Central System MAY send charging profiles to a Charge Point that are to be used as default charging profiles. The
Central System SHALL use the SetChargingProfile.req PDU for that purpose. Such charging profiles MAY be sent at any
time. If a charging profile with the same chargingProfileId, or the same combination of stackLevel /
ChargingProfilePurpose, exists on the Charge Point, the new charging profile SHALL replace the existing charging
profile, otherwise it SHALL be added. The Charge Point SHALL then re-evaluate its collection of charge profiles to
determine which charging profile will become active.

> It is not possible to set a ChargingProfile with purpose set to TxProfile without presence of an active transaction,
> or in advance of a transaction.

<!-- -->

> When a ChargingProfile is refreshed during execution, it is advised to put the startSchedule of the new
> ChargingProfile in the past, so there is no period of default charging behaviour inbetween the ChargingProfiles. The
> Charge Point SHALL continue to execute the existing ChargingProfile until the new ChargingProfile is installed.

<!-- -->

> If the chargingSchedulePeriod is longer than *duration*, the remainder periods SHALL not be executed. If duration is
> longer than the chargingSchedulePeriod, the Charge Point SHALL keep the value of the last chargingSchedulePeriod until
> *duration* has ended.

<!-- -->

> When recurrencyKind is used in combination with a chargingSchedulePeriod and/or duration that is longer then the
> recurrence period duration, the remainder periods SHALL not be executed.

<!-- -->

> The StartSchedule of the first chargingSchedulePeriod in a chargingSchedule SHALL always be 0.

<!-- -->

> **Errata v4.0, item 4.13: Typo in note about first chargingSchedulePeriod**
>
> *Old text:* The StartSchedule of the first chargingSchedulePeriod in a chargingSchedule SHALL always be 0.
>
> *New text:* The startPeriod of the first chargingSchedulePeriod in a chargingSchedule SHALL always be 0.

<!-- -->

> When recurrencyKind is used in combination with a chargingSchedule *duration* shorter than the recurrencyKind period,
> the Charge Point SHALL fall back to default behaviour after the chargingSchedule *duration* ends. This fall back means
> that the Charge Point SHALL use a ChargingProfile with a lower stackLevel if available. If no other ChargingProfile is
> available, the Charge Point SHALL allow charging as if no ChargingProfile is installed. If the chargingSchedulePeriod
> and/or duration is longer then the recurrence period duration, the remainder periods SHALL not be executed.

<!-- -->

> **Errata v4.0, item 3.34: Not defined how a Charge Point should process a Charging Profile with more phases then being
> used.**
>
> *Additional Text:* When the Charge Point receives a Charging Profile with 'numberPhases' higher then the currently
> used amount of phases or maximum amount of phases this Charge Point can use, The Charge Point SHALL use the 'limit' as
> is given, for the amount of phases that are/can be used for charging. The Charge Point SHALL NOT calculate a new
> 'limit' based on the amount of phases possible and given in the 'numberPhases' field.

<!-- -->

> **Errata v4.0, item 3.37: Unclear ChargingProfiles should persist reboots**
>
> *Additional text:* ChargingProfiles set via SetChargingProfile.req SHALL be persistent across reboots/power cycles.

<!-- -->

> **Errata v4.0, item 3.38: Missing requirement about ChargingSchedule's ChargingRateUnit**
>
> *Note to add at the end of this section:* If an invalid value is used for an enumeration in ChargingProfile or
> ChargingSchedule, e.g. when using a value for chargingRateUnit that is not 'A' or 'W', then Charge Point SHALL respond
> with RPC Framework CALLERROR: PropertyConstraintViolation (JSON) or SOAP Fault: Sender, ProtocolError (SOAP).

<!-- -->

> **Errata v4.0, item 3.39: SetChargingProfile may be rejected**
>
> *Notes to add at the end of this section:* If an invalid value for connectorId is used in SetChargingProfile.req, then
> the Charge Point SHALL respond with RPC Framework CALLERROR: PropertyConstraintViolation (JSON) or SOAP Fault: Sender,
> ProtocolError (SOAP).
>
> If the Charge Point does not support smart charging, then it SHALL respond with RPC Framework CALLERROR: NotSupported
> (JSON) or SOAP Fault: Receiver, NotSupported (SOAP).

### 5.17. Trigger Message

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: TriggerMessage.req(requestedMessage, [connectorId])
    CP-->>CS: TriggerMessage.conf(status)
```

> *Figure 38. Sequence Diagram: Trigger Message*

During normal operation, the Charge Point informs the Central System of its state and any relevant occurrences. If there
is nothing to report the Charge Point will send at least a heartBeat at a predefined interval. Under normal
circumstances this is just fine, but what if the Central System has (whatever) reason to doubt the last known state?
What can a Central System do if a firmware update is in progress and the last status notification it received about it
was much longer ago than could reasonably be expected? The same can be asked for the progress of a diagnostics request.
The problem in these situations is not that the information needed isn’t covered by existing messages, the problem is
strictly a timing issue. The Charge Point has the information, but has no way of knowing that the Central System would
like an update.

The TriggerMessage.req makes it possible for the Central System, to request the Charge Point, to send Charge
Point-initiated messages. In the request the Central System indicates which message it wishes to receive. For every such
requested message the Central System MAY optionally indicate to which connector this request applies. The requested
message is leading: if the specified connectorId is not relevant to the message, it should be ignored. In such cases the
requested message should still be sent.

Inversely, if the connectorId is relevant but absent, this should be interpreted as “for all allowed connectorId
values”. For example, a request for a statusNotification for connectorId 0 is a request for the status of the Charge
Point. A request for a statusNotification without connectorId is a request for multiple statusNotifications: the
notification for the Charge Point itself and a notification for each of its connectors.

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: TriggerMessage.req(RequestedMessage: StatusNotification, ConnectorId: 1)
    CP-->>CS: TriggerMessage.conf(Status: Accepted)
    CP->>CS: StatusNotification.req(ConnectorId: 1, errorCode: NoError, Status: Charging)
    CS-->>CP: StatusNotification.conf()
```

> *Figure 39. Sequence Diagram: Trigger Message StatusNotification Example*

The Charge Point SHALL first send the TriggerMessage response, before sending the requested message. In the
TriggerMessage.conf the Charge Point SHALL indicate whether it will send it or not, by returning ACCEPTED or REJECTED.
It is up to the Charge Point if it accepts or rejects the request to send. If the requested message is unknown or not
implemented the Charge Point SHALL return NOT_IMPLEMENTED.

Messages that the Charge Point marks as accepted SHOULD be sent. The situation could occur that, between accepting the
request and actually sending the requested message, that same message gets sent because of normal operations. In such
cases the message just sent MAY be considered as complying with the request.

The TriggerMessage mechanism is not intended to retrieve historic data. The messages it triggers should only give
current information. A MeterValues.req message triggered in this way for instance SHALL return the most recent
measurements for all measurands configured in configuration key `MeterValuesSampledData`. StartTransaction and
StopTransaction have been left out of this mechanism because they are not state related, but by their nature describe a
transition.

> **Errata v4.0, item 3.35: TriggerMessage(BootNotification) after being accepted may be rejected**
>
> *Additional text:* After the Charge Point has received a BootNotification.conf(Accepted), until the next
> reset/reboot/reconnect, the Charge Point is RECOMMENDED to Reject a TriggerMessage request for BootNotification.

<!-- -->

> **Errata v4.0, item 3.40: TriggerMessage(BootNotification) not allowed after BootNotificationResponse(Accepted)**
>
> The errata sheet names section 5.18; the item is about Trigger Message, which is 5.17 in this document.
>
> *Note to add at the end of this section:* Once a CSMS has sent a BootNotification.conf message with status
> registrationStatus = Accepted to the Charge Point, then CSMS SHALL not send a TriggerMessage to request for a new
> BootNotification until the Charge Point sends a BootNotification.req message.

### 5.18. Unlock Connector

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: UnlockConnector.req(connectorId)
    CP-->>CS: UnlockConnector.conf(status)
```

> *Figure 40. Sequence Diagram: Unlock Connector*

Central System can request a Charge Point to unlock a connector. To do so, the Central System SHALL send an
UnlockConnector.req PDU.

The purpose of this message: Help EV drivers that have problems unplugging their cable from the Charge Point in case of
malfunction of the Connector cable retention. When a EV driver calls the CPO help-desk, an operator could manually
trigger the sending of an UnlockConnector.req to the Charge Point, forcing a new attempt to unlock the connector.
Hopefully this time the connector unlocks and the EV driver can unplug the cable and drive away. The UnlockConnector.req
SHOULD NOT be used to remotely stop a running transaction, use the Remote Stop Transaction instead.

Upon receipt of an UnlockConnector.req PDU, the Charge Point SHALL respond with a UnlockConnector.conf PDU. The response
PDU SHALL indicate whether the Charge Point was able to unlock its connector.

If there was a transaction in progress on the specific connector, then Charge Point SHALL finish the transaction first
as described in Stop Transaction.

> UnlockConnector.req is intented only for unlocking the cable retention lock on the Connector, not for unlocking a
> connector access door.

### 5.19. Update Firmware

```mermaid
sequenceDiagram
    participant CP as Charge Point
    participant CS as Central System

    CS->>CP: UpdateFirmware.req(location, retrieveDate, [retries], [retryInterval])
    CP-->>CS: UpdateFirmware.conf()

    Note left of CP: Waiting for retrieveDate...
    CP->>CS: FirmwareStatusNotification.req(status: Downloading)
    CS-->>CP: FirmwareStatusNotification.conf()

    Note left of CP: Downloading...
    CP->>CS: FirmwareStatusNotification.req(status: Downloaded)
    CS-->>CP: FirmwareStatusNotification.conf()

    Note left of CP: Waiting for transactions to finish...
    CP->>CS: FirmwareStatusNotification.req(status: Installing)
    CS-->>CP: FirmwareStatusNotification.conf()

    Note left of CP: Installing...
    alt automatic reboot after firmware update
        Note left of CP: Reboot
        CP->>CS: BootNotification.req(chargePointModel, chargePointVendor, [chargeBoxSerialNumber], [chargePointSerialNumber], [firmwareVersion], [iccid], [imsi], [meterSerialNumber], [meterType])
        CS-->>CP: BootNotification.conf(currentTime, heartbeatInterval, status)
        CP->>CS: FirmwareStatusNotification.req(status: Installed)
        CS-->>CP: FirmwareStatusNotification.conf()
    else manual reboot after firmware update
        CP->>CS: FirmwareStatusNotification.req(status: Installed)
        CS-->>CP: FirmwareStatusNotification.conf()
        CS->>CP: Reset.req(Hard)
        CP-->>CS: Reset.conf()
        Note left of CP: Reboot
        CP->>CS: BootNotification.req(chargePointModel, chargePointVendor, [chargeBoxSerialNumber], [chargePointSerialNumber], [firmwareVersion], [iccid], [imsi], [meterSerialNumber], [meterType])
        CS-->>CP: BootNotification.conf(currentTime, heartbeatInterval, status)
    end
```

> *Figure 41. Sequence Diagram: Update Firmware*

Central System can notify a Charge Point that it needs to update its firmware. The Central System SHALL send an
UpdateFirmware.req PDU to instruct the Charge Point to install new firmware. The PDU SHALL contain a date and time after
which the Charge Point is allowed to retrieve the new firmware and the location from which the firmware can be
downloaded.

Upon receipt of an UpdateFirmware.req PDU, the Charge Point SHALL respond with a UpdateFirmware.conf PDU. The Charge
Point SHOULD start retrieving the firmware as soon as possible after retrieve-date. During downloading and installation
of the firmware, the Charge Point MUST send FirmwareStatusNotification.req PDUs to keep the Central System updated with
the status of the update process.

The Charge Point SHALL, if the new firmware image is "valid", install the new firmware as soon as it is able to.

If it is not possible to continue charging during installation of firmware, it is RECOMMENDED to wait until Charging
Session has ended (Charge Point idle) before commencing installation. It is RECOMMENDED to set connectors that are not
in use to UNAVAILABLE while the Charge Point waits for the Session to end.

> The sequence diagram above is an example. It is good practice to first reboot the Charge Point to check the new
> firmware is booting and able to connect to the Central System, before sending the status: *Installed*. This is not a
> requirement.

## 6. Messages

### 6.1. Authorize.req

This contains the field definition of the Authorize.req PDU sent by the Charge Point to the Central System. See also
Authorize

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **idTag** | [IdToken](#728-idtoken) | 1..1 | Required. This contains the identifier that needs to be authorized. |

### 6.2. Authorize.conf

This contains the field definition of the Authorize.conf PDU sent by the Central System to the Charge Point in response
to a Authorize.req PDU. See also Authorize

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **idTagInfo** | [IdTagInfo](#727-idtaginfo) | 1..1 | Required. This contains information about authorization status, expiry and parent id. |

### 6.3. BootNotification.req

This contains the field definition of the BootNotification.req PDU sent by the Charge Point to the Central System. See
also Boot Notification

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **chargeBoxSerialNumber** | [CiString25Type](#716-cistring25type) | 0..1 | Optional. This contains a value that identifies the serial number of the Charge Box inside the Charge Point. Deprecated, will be removed in future version |
| **chargePointModel** | [CiString20Type](#715-cistring20type) | 1..1 | Required. This contains a value that identifies the model of the ChargePoint. |
| **chargePointSerialNumber** | [CiString25Type](#716-cistring25type) | 0..1 | Optional. This contains a value that identifies the serial number of the Charge Point. |
| **chargePointVendor** | [CiString20Type](#715-cistring20type) | 1..1 | Required. This contains a value that identifies the vendor of the ChargePoint. |
| **firmwareVersion** | [CiString50Type](#717-cistring50type) | 0..1 | Optional. This contains the firmware version of the Charge Point. |
| **iccid** | [CiString20Type](#715-cistring20type) | 0..1 | Optional. This contains the ICCID of the modem’s SIM card. |
| **imsi** | [CiString20Type](#715-cistring20type) | 0..1 | Optional. This contains the IMSI of the modem’s SIM card. |
| **meterSerialNumber** | [CiString25Type](#716-cistring25type) | 0..1 | Optional. This contains the serial number of the main electrical meter of the Charge Point. |
| **meterType** | [CiString25Type](#716-cistring25type) | 0..1 | Optional. This contains the type of the main electrical meter of the Charge Point. |

### 6.4. BootNotification.conf

This contains the field definition of the BootNotification.conf PDU sent by the Central System to the Charge Point in
response to a BootNotification.req PDU. See also Boot Notification

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **currentTime** | dateTime | 1..1 | Required. This contains the Central System’s current time. |
| **interval** | integer | 1..1 | Required. When RegistrationStatus is *Accepted*, this contains the heartbeat interval in seconds. If the Central System returns something other than Accepted, the value of the interval field indicates the minimum wait time before sending a next BootNotification request. |
| **status** | [RegistrationStatus](#738-registrationstatus) | 1..1 | Required. This contains whether the Charge Point has been registered within the System Central. |

### 6.5. CancelReservation.req

This contains the field definition of the CancelReservation.req PDU sent by the Central System to the Charge Point. See
also Cancel Reservation

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **reservationId** | integer | 1..1 | Required. Id of the reservation to cancel. |

### 6.6. CancelReservation.conf

This contains the field definition of the CancelReservation.conf PDU sent by the Charge Point to the Central System in
response to a CancelReservation.req PDU. See also Cancel Reservation

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [CancelReservationStatus](#75-cancelreservationstatus) | 1..1 | Required. This indicates the success or failure of the cancelling of a reservation by Central System. |

### 6.7. ChangeAvailability.req

This contains the field definition of the ChangeAvailability.req PDU sent by the Central System to the Charge Point. See
also Change Availability

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer connectorId >= 0 | 1..1 | Required. The id of the connector for which availability needs to change. Id '0' (zero) is used if the availability of the Charge Point and all its connectors needs to change. |
| **type** | [AvailabilityType](#74-availabilitytype) | 1..1 | Required. This contains the type of availability change that the Charge Point should perform. |

### 6.8. ChangeAvailability.conf

This contains the field definition of the ChangeAvailability.conf PDU return by Charge Point to Central System. See also
Change Availability

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [AvailabilityStatus](#73-availabilitystatus) | 1..1 | Required. This indicates whether the Charge Point is able to perform the availability change. |

### 6.9. ChangeConfiguration.req

This contains the field definition of the ChangeConfiguration.req PDU sent by Central System to Charge Point. It is
RECOMMENDED that the content and meaning of the 'key' and 'value' fields is agreed upon between Charge Point and Central
System. See also Change Configuration

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **key** | [CiString50Type](#717-cistring50type) | 1..1 | Required. The name of the configuration setting to change. See for standard configuration key names and associated values |
| **value** | [CiString500Type](#719-cistring500type) | 1..1 | Required. The new value as string for the setting. See for standard configuration key names and associated values |

### 6.10. ChangeConfiguration.conf

This contains the field definition of the ChangeConfiguration.conf PDU returned from Charge Point to Central System. See
also Change Configuration

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [ConfigurationStatus](#722-configurationstatus) | 1..1 | Required. Returns whether configuration change has been accepted. |

### 6.11. ClearCache.req

This contains the field definition of the ClearCache.req PDU sent by the Central System to the Charge Point. See also
Clear Cache

No fields are defined.

### 6.12. ClearCache.conf

This contains the field definition of the ClearCache.conf PDU sent by the Charge Point to the Central System in response
to a ClearCache.req PDU. See also Clear Cache

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [ClearCacheStatus](#720-clearcachestatus) | 1..1 | Required. Accepted if the Charge Point has executed the request, otherwise rejected. |

### 6.13. ClearChargingProfile.req

This contains the field definition of the ClearChargingProfile.req PDU sent by the Central System to the Charge Point.

The Central System can use this message to clear (remove) either a specific charging profile (denoted by id) or a
selection of charging profiles that match with the values of the optional connectorId, stackLevel and
chargingProfilePurpose fields. See also Clear Charging Profile

> **Errata v4.0, item 3.26: Unclear how to match fields in a ClearChargingProfile request**
>
> *Old text:* The Central System can use this message to clear (remove) either a specific charging profile (denoted by
> id) or a selection of charging profiles that match with the values of the optional connectorId, stackLevel and
> chargingProfilePurpose fields.
>
> *New text:* The Central System can use this message to clear (remove) either a specific charging profile (denoted by
> id) or a selection of charging profiles that match (logical AND) with the values of the optional connectorId,
> stackLevel and chargingProfilePurpose fields.
>
> If no fields are provided, then all charging profiles will be cleared.
>
> If id is specified, then all other fields are ignored.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **id** | integer | 0..1 | Optional. The ID of the charging profile to clear. |
| **connectorId** | integer | 0..1 | Optional. Specifies the ID of the connector for which to clear charging profiles. A connectorId of zero (0) specifies the charging profile for the overall Charge Point. Absence of this parameter means the clearing applies to all charging profiles that match the other criteria in the request. |
| **chargingProfilePurpose** | [ChargingProfilePurposeType](#710-chargingprofilepurposetype) | 0..1 | Optional. Specifies to purpose of the charging profiles that will be cleared, if they meet the other criteria in the request. |
| **stackLevel** | integer | 0..1 | Optional. specifies the stackLevel for which charging profiles will be cleared, if they meet the other criteria in the request |

### 6.14. ClearChargingProfile.conf

This contains the field definition of the ClearChargingProfile.conf PDU sent by the Charge Point to the Central System
in response to a ClearChargingProfile.req PDU. See also Clear Charging Profile

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [ClearChargingProfileStatus](#721-clearchargingprofilestatus) | 1..1 | Required. Indicates if the Charge Point was able to execute the request. |

### 6.15. DataTransfer.req

This contains the field definition of the DataTransfer.req PDU sent either by the Central System to the Charge Point or
vice versa. See also Data Transfer

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **vendorId** | [CiString255Type](#718-cistring255type) | 1..1 | Required. This identifies the Vendor specific implementation |
| **messageId** | [CiString50Type](#717-cistring50type) | 0..1 | Optional. Additional identification field |
| **data** | Text Length undefined | 0..1 | Optional. Data without specified length or format. |

### 6.16. DataTransfer.conf

This contains the field definition of the DataTransfer.conf PDU sent by the Charge Point to the Central System or vice
versa in response to a DataTransfer.req PDU. See also Data Transfer

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [DataTransferStatus](#723-datatransferstatus) | 1..1 | Required. This indicates the success or failure of the data transfer. |
| **data** | Text Length undefined | 0..1 | Optional. Data in response to request. |

### 6.17. DiagnosticsStatusNotification.req

This contains the field definition of the DiagnosticsStatusNotification.req PDU sent by the Charge Point to the Central
System. See also Diagnostics Status Notification

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [DiagnosticsStatus](#724-diagnosticsstatus) | 1..1 | Required. This contains the status of the diagnostics upload. |

### 6.18. DiagnosticsStatusNotification.conf

This contains the field definition of the DiagnosticsStatusNotification.conf PDU sent by the Central System to the
Charge Point in response to a DiagnosticsStatusNotification.req PDU. See also Diagnostics Status Notification

No fields are defined.

### 6.19. FirmwareStatusNotification.req

This contains the field definition of the FirmwareStatusNotifitacion.req PDU sent by the Charge Point to the Central
System. See also Firmware Status Notification

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [FirmwareStatus](#725-firmwarestatus) | 1..1 | Required. This contains the progress status of the firmware installation. |

### 6.20. FirmwareStatusNotification.conf

This contains the field definition of the FirmwareStatusNotification.conf PDU sent by the Central System to the Charge
Point in response to a FirmwareStatusNotification.req PDU. See also Firmware Status Notification

No fields are defined.

### 6.21. GetCompositeSchedule.req

This contains the field definition of the GetCompositeSchedule.req PDU sent by the Central System to the Charge Point.
See also Get Composite Schedule

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer | 1..1 | Required. The ID of the Connector for which the schedule is requested. When ConnectorId=0, the Charge Point will calculate the expected consumption for the grid connection. |
| **duration** | integer | 1..1 | Required. Time in seconds. length of requested schedule |
| **chargingRateUnit** | [ChargingRateUnitType](#712-chargingrateunittype) | 0..1 | Optional. Can be used to force a power or current profile |

### 6.22. GetCompositeSchedule.conf

This contains the field definition of the GetCompositeSchedule.conf PDU sent by the Charge Point to the Central System
in response to a GetCompositeSchedule.req PDU. See also Get Composite Schedule

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [GetCompositeScheduleStatus](#726-getcompositeschedulestatus) | 1..1 | Required. Status of the request. The Charge Point will indicate if it was able to process the request |
| **connectorId** | integer | 0..1 | Optional. The charging schedule contained in this notification applies to a Connector. |
| **scheduleStart** | dateTime | 0..1 | Optional. Time. Periods contained in the charging profile are relative to this point in time. If status is "Rejected", this field may be absent. |
| **chargingSchedule** | [ChargingSchedule](#713-chargingschedule) | 0..1 | Optional. Planned Composite Charging Schedule, the energy consumption over time. Always relative to ScheduleStart. If status is "Rejected", this field may be absent. |

### 6.23. GetConfiguration.req

This contains the field definition of the GetConfiguration.req PDU sent by the Central System to the Charge Point. See
also Get Configuration

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **key** | [CiString50Type](#717-cistring50type) | 0..* | Optional. List of keys for which the configuration value is requested. |

### 6.24. GetConfiguration.conf

This contains the field definition of the GetConfiguration.conf PDU sent by Charge Point the to the Central System in
response to a GetConfiguration.req. See also Get Configuration

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **configurationKey** | [KeyValue](#729-keyvalue) | 0..* | Optional. List of requested or known keys |
| **unknownKey** | [CiString50Type](#717-cistring50type) | 0..* | Optional. Requested keys that are unknown |

### 6.25. GetDiagnostics.req

This contains the field definition of the GetDiagnostics.req PDU sent by the Central System to the Charge Point. See
also Get Diagnostics

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **location** | anyURI | 1..1 | Required. This contains the location (directory) where the diagnostics file shall be uploaded to. |
| **retries** | integer | 0..1 | Optional. This specifies how many times Charge Point must try to upload the diagnostics before giving up. If this field is not present, it is left to Charge Point to decide how many times it wants to retry. |
| **retryInterval** | integer | 0..1 | Optional. The interval in seconds after which a retry may be attempted. If this field is not present, it is left to Charge Point to decide how long to wait between attempts. |
| **startTime** | dateTime | 0..1 | Optional. This contains the date and time of the oldest logging information to include in the diagnostics. |
| **stopTime** | dateTime | 0..1 | Optional. This contains the date and time of the latest logging information to include in the diagnostics. |

> **Errata v4.0, item 3.50: Description of retries incorrect**
>
> In the description of the field retries the word "try" should be "retry".
>
> *Old text:* Optional. This specifies how many times Charge Point must try to upload the diagnostics before giving up.
> If this field is not present, it is left to Charge Point to decide how many times it wants to retry.
>
> *New text:* Optional. This specifies how many times Charge Point must retry to upload the diagnostics before giving
> up. If this field is not present, it is left to Charge Point to decide how many times it wants to retry.

### 6.26. GetDiagnostics.conf

This contains the field definition of the GetDiagnostics.conf PDU sent by the Charge Point to the Central System in
response to a GetDiagnostics.req PDU. See also Get Diagnostics

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **fileName** | [CiString255Type](#718-cistring255type) | 0..1 | Optional. This contains the name of the file with diagnostic information that will be uploaded. This field is not present when no diagnostic information is available. |

### 6.27. GetLocalListVersion.req

This contains the field definition of the GetLocalListVersion.req PDU sent by the Central System to the Charge Point.
See also Get Local List Version

No fields are defined.

### 6.28. GetLocalListVersion.conf

This contains the field definition of the GetLocalListVersion.conf PDU sent by the Charge Point to Central System in
response to a GetLocalListVersion.req PDU. See also Get Local List Version

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **listVersion** | integer | 1..1 | Required. This contains the current version number of the local authorization list in the Charge Point. |

### 6.29. Heartbeat.req

This contains the field definition of the Heartbeat.req PDU sent by the Charge Point to the Central System. See also
Heartbeat

No fields are defined.

### 6.30. Heartbeat.conf

This contains the field definition of the Heartbeat.conf PDU sent by the Central System to the Charge Point in response
to a Heartbeat.req PDU. See also Heartbeat

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **currentTime** | dateTime | 1..1 | Required. This contains the current time of the Central System. |

### 6.31. MeterValues.req

This contains the field definition of the MeterValues.req PDU sent by the Charge Point to the Central System. See also
Meter Values

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer connectorId >= 0 | 1..1 | Required. This contains a number (>0) designating a connector of the Charge Point.‘0’ (zero) is used to designate the main powermeter. |
| **transactionId** | integer | 0..1 | Optional. The transaction to which these meter samples are related. |
| **meterValue** | [MeterValue](#733-metervalue) | 1..* | Required. The sampled meter values with timestamps. |

### 6.32. MeterValues.conf

This contains the field definition of the MeterValues.conf PDU sent by the Central System to the Charge Point in
response to a MeterValues.req PDU. See also Meter Values

No fields are defined.

### 6.33. RemoteStartTransaction.req

This contains the field definitions of the RemoteStartTransaction.req PDU sent to Charge Point by Central System. See
also Remote Start Transaction

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer | 0..1 | Optional. Number of the connector on which to start the transaction. connectorId SHALL be > 0 |
| **idTag** | [IdToken](#728-idtoken) | 1..1 | Required. The identifier that Charge Point must use to start a transaction. |
| **chargingProfile** | [ChargingProfile](#78-chargingprofile) | 0..1 | Optional. Charging Profile to be used by the Charge Point for the requested transaction. ChargingProfilePurpose MUST be set to TxProfile |

### 6.34. RemoteStartTransaction.conf

This contains the field definitions of the RemoteStartTransaction.conf PDU sent from Charge Point to Central System. See
also Remote Start Transaction

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [RemoteStartStopStatus](#739-remotestartstopstatus) | 1..1 | Required. Status indicating whether Charge Point accepts the request to start a transaction. |

### 6.35. RemoteStopTransaction.req

This contains the field definitions of the RemoteStopTransaction.req PDU sent to Charge Point by Central System. See
also Remote Stop Transaction

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **transactionId** | integer | 1..1 | Required. The identifier of the transaction which Charge Point is requested to stop. |

### 6.36. RemoteStopTransaction.conf

This contains the field definitions of the RemoteStopTransaction.conf PDU sent from Charge Point to Central System. See
also Remote Stop Transaction

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [RemoteStartStopStatus](#739-remotestartstopstatus) | 1..1 | Required. Status indicating whether Charge Point accepts the request to stop a transaction. |

### 6.37. ReserveNow.req

This contains the field definition of the ReserveNow.req PDU sent by the Central System to the Charge Point. See also
Reserve Now

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer connectorId >= 0 | 1..1 | Required. This contains the id of the connector to be reserved. A value of 0 means that the reservation is not for a specific connector. |
| **expiryDate** | dateTime | 1..1 | Required. This contains the date and time when the reservation ends. |
| **idTag** | [IdToken](#728-idtoken) | 1..1 | Required. The identifier for which the Charge Point has to reserve a connector. |
| **parentIdTag** | [IdToken](#728-idtoken) | 0..1 | Optional. The parent idTag. |
| **reservationId** | integer | 1..1 | Required. Unique id for this reservation. |

### 6.38. ReserveNow.conf

This contains the field definition of the ReserveNow.conf PDU sent by the Charge Point to the Central System in response
to a ReserveNow.req PDU. See also Reserve Now

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [ReservationStatus](#740-reservationstatus) | 1..1 | Required. This indicates the success or failure of the reservation. |

### 6.39. Reset.req

This contains the field definition of the Reset.req PDU sent by the Central System to the Charge Point. See also Reset

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **type** | [ResetType](#742-resettype) | 1..1 | Required. This contains the type of reset that the Charge Point should perform. |

### 6.40. Reset.conf

This contains the field definition of the Reset.conf PDU sent by the Charge Point to the Central System in response to a
Reset.req PDU. See also Reset

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [ResetStatus](#741-resetstatus) | 1..1 | Required. This indicates whether the Charge Point is able to perform the reset. |

### 6.41. SendLocalList.req

This contains the field definition of the SendLocalList.req PDU sent by the Central System to the Charge Point.

If no (empty) localAuthorizationList is given and the updateType is Full, all identifications are removed from the list.
Requesting a Differential update without (empty) localAuthorizationList will have no effect on the list. All idTags in
the localAuthorizationList MUST be unique, no duplicate values are allowed. See also Send Local List

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **listVersion** | integer | 1..1 | Required. In case of a full update this is the version number of the full list. In case of a differential update it is the version number of the list after the update has been applied. |
| **localAuthorizationList** | [AuthorizationData](#71-authorizationdata) | 0..* | Optional. In case of a full update this contains the list of values that form the new local authorization list. In case of a differential update it contains the changes to be applied to the local authorization list in the Charge Point. Maximum number of AuthorizationData elements is available in the configuration key: `SendLocalListMaxLength` |
| **updateType** | [UpdateType](#748-updatetype) | 1..1 | Required. This contains the type of update (full or differential) of this request. |

> **Errata v4.0, item 3.52: SendLocalList list version should never be 0**
>
> In GetLocalListVersion.conf listVersion = 0 and -1 have a special meaning, so they should not be used in
> SetLocalList.req.
>
> *Old text:* Required. In case of a full update this is the version number of the full list. In case of a differential
> update it is the version number of the list after the update has been applied.
>
> *New text:* Required. In case of a full update this is the version number of the full list. In case of a differential
> update it is the version number of the list after the update has been applied. SHALL NOT be -1 or 0 as these have a
> special meaning in GetLocalListVersion.conf

### 6.42. SendLocalList.conf

This contains the field definition of the SendLocalList.conf PDU sent by the Charge Point to the Central System in
response to a SendLocalList.req PDU. See also Send Local List

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [UpdateStatus](#747-updatestatus) | 1..1 | Required. This indicates whether the Charge Point has successfully received and applied the update of the local authorization list. |

### 6.43. SetChargingProfile.req

This contains the field definition of the SetChargingProfile.req PDU sent by the Central System to the Charge Point.

The Central System uses this message to send charging profiles to a Charge Point. See also Set Charging Profile

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer | 1..1 | Required. The connector to which the charging profile applies. If connectorId = 0, the message contains an overall limit for the Charge Point. |
| **csChargingProfiles** | [ChargingProfile](#78-chargingprofile) | 1..1 | Required. The charging profile to be set at the Charge Point. |

> **Errata v4.0, item 3.53: Description connectorId = 0 in SetChargingProfile.req causes confusion**
>
> *Old text:* If connectorId = 0, the message contains an overall limit for the Charge Point.
>
> *New text:* If connectorId = 0, and the message contains a ChargePointMaxProfile it contains an overall limit for the
> Charge Point. If connectorId = 0, and the message contains a TxDefaultProfile it contains limits that are to be used
> for any new transaction on any connector of that Charge Point.

### 6.44. SetChargingProfile.conf

This contains the field definition of the SetChargingProfile.conf PDU sent by the Charge Point to the Central System in
response to a SetChargingProfile.req PDU. See also Set Charging Profile

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [ChargingProfileStatus](#711-chargingprofilestatus) | 1..1 | Required. Returns whether the Charge Point has been able to process the message successfully. This does not guarantee the schedule will be followed to the letter. There might be other constraints the Charge Point may need to take into account. |

### 6.45. StartTransaction.req

This section contains the field definition of the StartTransaction.req PDU sent by the Charge Point to the Central
System. See also Start Transaction

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer connectorId > 0 | 1..1 | Required. This identifies which connector of the Charge Point is used. |
| **idTag** | [IdToken](#728-idtoken) | 1..1 | Required. This contains the identifier for which a transaction has to be started. |
| **meterStart** | integer | 1..1 | Required. This contains the meter value in Wh for the connector at start of the transaction. |
| **reservationId** | integer | 0..1 | Optional. This contains the id of the reservation that terminates as a result of this transaction. |
| **timestamp** | dateTime | 1..1 | Required. This contains the date and time on which the transaction is started. |

### 6.46. StartTransaction.conf

This contains the field definition of the StartTransaction.conf PDU sent by the Central System to the Charge Point in
response to a StartTransaction.req PDU. See also Start Transaction

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **idTagInfo** | [IdTagInfo](#727-idtaginfo) | 1..1 | Required. This contains information about authorization status, expiry and parent id. |
| **transactionId** | integer | 1..1 | Required. This contains the transaction id supplied by the Central System. |

> **Errata v4.0, item 3.54: Useful values for Transaction ID not clear**
>
> *Old description:* Required. This contains the transaction id supplied by the Central System.
>
> *New description:* Required. This contains the transaction id supplied by the Central System. It is RECOMMENDED to use
> unique positive numbers for transactionIds. Negative numbers and zero (0) are possible, but don't have any special
> meaning to the Charge Point (they don't mean the transaction is rejected or something like that.) Note that the Charge
> Point might use transactionId = -1 in transaction related message when the Charge Point was not able to successfully
> deliver the StartTransaction.req.

### 6.47. StatusNotification.req

This contains the field definition of the StatusNotification.req PDU sent by the Charge Point to the Central System. See
also Status Notification

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer connectorId >= 0 | 1..1 | Required. The id of the connector for which the status is reported. Id '0' (zero) is used if the status is for the Charge Point main controller. |
| **errorCode** | [ChargePointErrorCode](#76-chargepointerrorcode) | 1..1 | Required. This contains the error code reported by the Charge Point. |
| **info** | [CiString50Type](#717-cistring50type) | 0..1 | Optional. Additional free format information related to the error. |
| **status** | [ChargePointStatus](#77-chargepointstatus) | 1..1 | Required. This contains the current status of the Charge Point. |
| **timestamp** | dateTime | 0..1 | Optional. The time for which the status is reported. If absent time of receipt of the message will be assumed. |
| **vendorId** | [CiString255Type](#718-cistring255type) | 0..1 | Optional. This identifies the vendor-specific implementation. |
| **vendorErrorCode** | [CiString50Type](#717-cistring50type) | 0..1 | Optional. This contains the vendor-specific error code. |

### 6.48. StatusNotification.conf

This contains the field definition of the StatusNotification.conf PDU sent by the Central System to the Charge Point in
response to an StatusNotification.req PDU. See also Status Notification

No fields are defined.

### 6.49. StopTransaction.req

This contains the field definition of the StopTransaction.req PDU sent by the Charge Point to the Central System. See
also Stop Transaction

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **idTag** | [IdToken](#728-idtoken) | 0..1 | Optional. This contains the identifier which requested to stop the charging. It is optional because a Charge Point may terminate charging without the presence of an idTag, e.g. in case of a reset. A Charge Point SHALL send the idTag if known. |
| **meterStop** | integer | 1..1 | Required. This contains the meter value in Wh for the connector at end of the transaction. |
| **timestamp** | dateTime | 1..1 | Required. This contains the date and time on which the transaction is stopped. |
| **transactionId** | integer | 1..1 | Required. This contains the transaction-id as received by the StartTransaction.conf. |
| **reason** | [Reason](#736-reason) | 0..1 | Optional. This contains the reason why the transaction was stopped. MAY only be omitted when the Reason is "Local". |
| **transactionData** | [MeterValue](#733-metervalue) | 0..* | Optional. This contains transaction usage details relevant for billing purposes. |

### 6.50. StopTransaction.conf

This contains the field definition of the StopTransaction.conf PDU sent by the Central System to the Charge Point in
response to a StopTransaction.req PDU. See also Stop Transaction

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **idTagInfo** | [IdTagInfo](#727-idtaginfo) | 0..1 | Optional. This contains information about authorization status, expiry and parent id. It is optional, because a transaction may have been stopped without an identifier. |

### 6.51. TriggerMessage.req

This contains the field definition of the TriggerMessage.req PDU sent by the Central System to the Charge Point. See
also Trigger Message

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **requestedMessage** | [MessageTrigger](#732-messagetrigger) | 1..1 | Required. |
| **connectorId** | integer connectorId > 0 | 0..1 | Optional. Only filled in when request applies to a specific connector. |

### 6.52. TriggerMessage.conf

This contains the field definition of the TriggerMessage.conf PDU sent by the Charge Point to the Central System in
response to a TriggerMessage.req PDU. See also Trigger Message

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [TriggerMessageStatus](#744-triggermessagestatus) | 1..1 | Required. Indicates whether the Charge Point will send the requested notification or not. |

### 6.53. UnlockConnector.req

This contains the field definition of the UnlockConnector.req PDU sent by the Central System to the Charge Point. See
also Unlock Connector

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **connectorId** | integer connectorId > 0 | 1..1 | Required. This contains the identifier of the connector to be unlocked. |

### 6.54. UnlockConnector.conf

This contains the field definition of the UnlockConnector.conf PDU sent by the Charge Point to the Central System in
response to an UnlockConnector.req PDU. See also Unlock Connector

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **status** | [UnlockStatus](#746-unlockstatus) | 1..1 | Required. This indicates whether the Charge Point has unlocked the connector. |

### 6.55. UpdateFirmware.req

This contains the field definition of the UpdateFirmware.req PDU sent by the Central System to the Charge Point. See
also Update Firmware

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **location** | anyURI | 1..1 | Required. This contains a string containing a URI pointing to a location from which to retrieve the firmware. |
| **retries** | integer | 0..1 | Optional. This specifies how many times Charge Point must try to download the firmware before giving up. If this field is not present, it is left to Charge Point to decide how many times it wants to retry. |
| **retrieveDate** | dateTime | 1..1 | Required. This contains the date and time after which the Charge Point is allowed to retrieve the (new) firmware. |
| **retryInterval** | integer | 0..1 | Optional. The interval in seconds after which a retry may be attempted. If this field is not present, it is left to Charge Point to decide how long to wait between attempts. |

### 6.56. UpdateFirmware.conf

This contains the field definition of the UpdateFirmware.conf PDU sent by the Charge Point to the Central System in
response to a UpdateFirmware.req PDU. See also Update Firmware

No fields are defined.

## 7. Types

### 7.1. AuthorizationData

Class

Elements that constitute an entry of a Local Authorization List update.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **idTag** | [IdToken](#728-idtoken) | 1..1 | Required. The identifier to which this authorization applies. |
| **idTagInfo** | [IdTagInfo](#727-idtaginfo) | 0..1 | Optional. (Required when UpdateType is Full) This contains information about authorization status, expiry and parent id. For a Differential update the following applies: If this element is present, then this entry SHALL be added or updated in the Local Authorization List. If this element is absent, than the entry for this idtag in the Local Authorization List SHALL be deleted. |

### 7.2. AuthorizationStatus

Enumeration

Status in a response to an Authorize.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Identifier is allowed for charging. |
| **Blocked** | Identifier has been blocked. Not allowed for charging. |
| **Expired** | Identifier has expired. Not allowed for charging. |
| **Invalid** | Identifier is unknown. Not allowed for charging. |
| **ConcurrentTx** | Identifier is already involved in another transaction and multiple transactions are not allowed. (Only relevant for a StartTransaction.req.) |

### 7.3. AvailabilityStatus

Enumeration

Status returned in response to ChangeAvailability.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Request has been accepted and will be executed. |
| **Rejected** | Request has not been accepted and will not be executed. |
| **Scheduled** | Request has been accepted and will be executed when transaction(s) in progress have finished. |

### 7.4. AvailabilityType

Enumeration

Requested availability change in ChangeAvailability.req.

| VALUE | DESCRIPTION |
|---|---|
| **Inoperative** | Charge point is not available for charging. |
| **Operative** | Charge point is available for charging. |

### 7.5. CancelReservationStatus

Enumeration

Status in CancelReservation.conf.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Reservation for the identifier has been cancelled. |
| **Rejected** | Reservation could not be cancelled, because there is no reservation active for the identifier. |

### 7.6. ChargePointErrorCode

Enumeration

Charge Point status reported in StatusNotification.req.

| VALUE | DESCRIPTION |
|---|---|
| **ConnectorLockFailure** | Failure to lock or unlock connector. |
| **EVCommunicationError** | Communication failure with the vehicle, might be Mode 3 or other communication protocol problem. This is not a real error in the sense that the Charge Point doesn’t need to go to the faulted state. Instead, it should go to the SuspendedEVSE state. |
| **GroundFailure** | Ground fault circuit interrupter has been activated. |
| **HighTemperature** | Temperature inside Charge Point is too high. |
| **InternalError** | Error in internal hard- or software component. |
| **LocalListConflict** | The authorization information received from the Central System is in conflict with the LocalAuthorizationList. |
| **NoError** | No error to report. |
| **OtherError** | Other type of error. More information in vendorErrorCode. |
| **OverCurrentFailure** | Over current protection device has tripped. |
| **OverVoltage** | Voltage has risen above an acceptable level. |
| **PowerMeterFailure** | Failure to read electrical/energy/power meter. |
| **PowerSwitchFailure** | Failure to control power switch. |
| **ReaderFailure** | Failure with idTag reader. |
| **ResetFailure** | Unable to perform a reset. |
| **UnderVoltage** | Voltage has dropped below an acceptable level. |
| **WeakSignal** | Wireless communication device reports a weak signal. |

### 7.7. ChargePointStatus

Enumeration

Status reported in StatusNotification.req. A status can be reported for the Charge Point main controller (connectorId =
0) or for a specific connector. Status for the Charge Point main controller is a subset of the enumeration: *Available*,
*Unavailable* or *Faulted*.

States considered Operative are: *Available*, *Preparing*, *Charging*, *SuspendedEVSE*, *SuspendedEV*, *Finishing*,
*Reserved*. States considered Inoperative are: *Unavailable*, *Faulted*.

| STATUS | CONDITION |
|---|---|
| **Available** | When a Connector becomes available for a new user (Operative) |
| **Preparing** | When a Connector becomes no longer available for a new user but there is no ongoing Transaction (yet). Typically a Connector is in preparing state when a user presents a tag, inserts a cable or a vehicle occupies the parking bay (Operative) |
| **Charging** | When the contactor of a Connector closes, allowing the vehicle to charge (Operative) |
| **SuspendedEVSE** | When the EV is connected to the EVSE but the EVSE is not offering energy to the EV, e.g. due to a smart charging restriction, local supply power constraints, or as the result of StartTransaction.conf indicating that charging is not allowed etc. (Operative) |
| **SuspendedEV** | When the EV is connected to the EVSE and the EVSE is offering energy but the EV is not taking any energy. (Operative) |
| **Finishing** | When a Transaction has stopped at a Connector, but the Connector is not yet available for a new user, e.g. the cable has not been removed or the vehicle has not left the parking bay (Operative) |
| **Reserved** | When a Connector becomes reserved as a result of a Reserve Now command (Operative) |
| **Unavailable** | When a Connector becomes unavailable as the result of a Change Availability command or an event upon which the Charge Point transitions to unavailable at its discretion. Upon receipt of a Change Availability command, the status MAY change immediately or the change MAY be scheduled. When scheduled, the Status Notification shall be send when the availability change becomes effective (Inoperative) |
| **Faulted** | When a Charge Point or connector has reported an error and is not available for energy delivery . (Inoperative). |

> **Errata v4.0, item 3.55: Definition of SuspendedEV is too confusing**
>
> The new text for SuspendedEV is too confusing. The way it is written now implies that, even if the EVSE is in charging
> state (C2 with contactor closed) and the EV is not consuming any power that the state should be SuspendedEV.
>
> *SuspendedEV, old text:* When the EV is connected to the EVSE and the EVSE is offering energy but the EV is not taking
> any energy. (Operative)
>
> *SuspendedEV, new text:* When the EV is connected to the EVSE and the EVSE is willing and ready to offer energy, but
> EV is not asking or taking energy. For example: A Charge Point using mode 3: if the EV is in B2 this also means
> SuspendedEV. (Operative)

### 7.8. ChargingProfile

Class

A ChargingProfile consists of a ChargingSchedule, describing the amount of power or current that can be delivered per
time interval.

```mermaid
classDiagram
    class ChargingProfile {
        chargingProfileId: int [1..1]
        transactionId: int [0..1]
        stackLevel: int [1..1]
        chargingProfilePurpose: ChargingProfilePurposeType 1..1
        chargingProfileKind: ChargingProfileKindType [1..1]
        recurrencyKind: RecurrencyKindType [0..1]
        validFrom: DateTime [0..1]
        validTo: DateTime [0..1]
        chargingSchedule: ChargingSchedule [1..1]
    }
    class ChargingSchedule {
        duration: int [0..1]
        startSchedule: DateTime [0..1]
        schedulingUnit: SchedulingUnitType [1..1]
        chargingSchedulePeriod: ChargingSchedulepPeriod [1..*]
        minChargingRate: decimal [0..1]
    }
    class ChargingSchedulePeriod {
        startPeriod: int [1..1]
        limit: int [1..1]
        numberPhases: int [0..1]
    }
    class ChargingProfilePurposeType {
        <<enumeration>>
        ChargePointMaxProfile
        TxDefaultProfile
        TxProfile
    }
    class ChargingProfileKindType {
        <<enumeration>>
        Absolute
        Recurring
        Relative
    }
    class RecurrencyKindType {
        <<enumeration>>
        Daily
        Weekly
    }
    ChargingProfile "1" -- "1" ChargingSchedule
    ChargingSchedule "1" *-- "*" ChargingSchedulePeriod
```

> *Figure 42. Class Diagram: ChargingProfile*

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **chargingProfileId** | integer | 1..1 | Required. Unique identifier for this profile. |
| **transactionId** | integer | 0..1 | Optional. Only valid if ChargingProfilePurpose is set to TxProfile, the transactionId MAY be used to match the profile to a specific transaction. |
| **stackLevel** | integer >=0 | 1..1 | Required. Value determining level in hierarchy stack of profiles. Higher values have precedence over lower values. Lowest level is 0. |
| **chargingProfilePurpose** | [ChargingProfilePurposeType](#710-chargingprofilepurposetype) | 1..1 | Required. Defines the purpose of the schedule transferred by this message. |
| **chargingProfileKind** | [ChargingProfileKindType](#79-chargingprofilekindtype) | 1..1 | Required. Indicates the kind of schedule. |
| **recurrencyKind** | [RecurrencyKindType](#737-recurrencykindtype) | 0..1 | Optional. Indicates the start point of a recurrence. |
| **validFrom** | dateTime | 0..1 | Optional. Point in time at which the profile starts to be valid. If absent, the profile is valid as soon as it is received by the Charge Point. |
| **validTo** | dateTime | 0..1 | Optional. Point in time at which the profile stops to be valid. If absent, the profile is valid until it is replaced by another profile. |
| **chargingSchedule** | [ChargingSchedule](#713-chargingschedule) | 1..1 | Required. Contains limits for the available power or current over time. |

> **Errata v4.0, item 3.56: recurrencyKind only to be used with chargingProfileKind: Recurring**
>
> There is no description/explanation that the field "recurrencyKind" should only be used when "chargingProfileKind" is
> "Recurring"
>
> *Old description:* Optional. Indicates the start point of a recurrence.
>
> *New description:* Optional. Indicates the start point of a recurrence. SHALL only be used when the field:
> recurrencyKind is set to: Recurring.
>
> Editor's note: the new description is copied as printed in the errata sheet. From the title and the explanation of the
> item, the field it means is chargingProfileKind, not recurrencyKind.

### 7.9. ChargingProfileKindType

Enumeration

Kind of charging profile, as used in: ChargingProfile.

| VALUE | DESCRIPTION |
|---|---|
| **Absolute** | Schedule periods are relative to a fixed point in time defined in the schedule. |
| **Recurring** | The schedule restarts periodically at the first schedule period. |
| **Relative** | Schedule periods are relative to a situation-specific start point (such as the start of a Transaction) that is determined by the charge point. |

### 7.10. ChargingProfilePurposeType

Enumeration

Purpose of the charging profile, as used in: ChargingProfile.

| VALUE | DESCRIPTION |
|---|---|
| **ChargePointMaxProfile** | Configuration for the maximum power or current available for an entire Charge Point. |
| **TxDefaultProfile** | Default profile *that can be configured in the Charge Point. When a new transaction is started, this profile SHALL be used, unless it was a transaction that was started by a RemoteStartTransaction.req with a ChargeProfile that is accepted by the Charge Point. |
| **TxProfile** | Profile with constraints to be imposed by the Charge Point on the current transaction, or on a new transaction when this is started via a RemoteStartTransaction.req with a ChargeProfile. A profile with this purpose SHALL cease to be valid when the transaction terminates. |

### 7.11. ChargingProfileStatus

Enumeration

Status returned in response to SetChargingProfile.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Request has been accepted and will be executed. |
| **Rejected** | Request has not been accepted and will not be executed. |
| **NotSupported** | Charge Point indicates that the request is not supported. |

### 7.12. ChargingRateUnitType

Enumeration

Unit in which a charging schedule is defined, as used in: GetCompositeSchedule.req and ChargingSchedule

| VALUE | DESCRIPTION |
|---|---|
| **W** | Watts (power). This is the TOTAL allowed charging power. If used for AC Charging, the phase current should be calculated via: Current per phase = Power / (Line Voltage * Number of Phases). The "Line Voltage" used in the calculation is not the measured voltage, but the set voltage for the area (hence, 230 of 110 volt). The "Number of Phases" is the numberPhases from the ChargingSchedulePeriod. It is usually more convenient to use this for DC charging. Note that if numberPhases in a ChargingSchedulePeriod is absent, 3 SHALL be assumed. |
| **A** | Amperes (current). The amount of Ampere per phase, not the sum of all phases. It is usually more convenient to use this for AC charging. |

### 7.13. ChargingSchedule

Class

Charging schedule structure defines a list of charging periods, as used in: GetCompositeSchedule.conf and
ChargingProfile.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **duration** | integer | 0..1 | Optional. Duration of the charging schedule in seconds. If the duration is left empty, the last period will continue indefinitely or until end of the transaction in case startSchedule is absent. |
| **startSchedule** | dateTime | 0..1 | Optional. Starting point of an absolute schedule. If absent the schedule will be relative to start of charging. |
| **chargingRateUnit** | [ChargingRateUnitType](#712-chargingrateunittype) | 1..1 | Required. The unit of measure Limit is expressed in. |
| **chargingSchedulePeriod** | [ChargingSchedulePeriod](#714-chargingscheduleperiod) | 1..* | Required. List of ChargingSchedulePeriod elements defining maximum power or current usage over time. The startSchedule of the first ChargingSchedulePeriod SHALL always be 0. |
| **minChargingRate** | decimal | 0..1 | Optional. Minimum charging rate supported by the electric vehicle. The unit of measure is defined by the chargingRateUnit. This parameter is intended to be used by a local smart charging algorithm to optimize the power allocation for in the case a charging process is inefficient at lower charging rates. Accepts at most one digit fraction (e.g. 8.1) |

> **Errata v4.0, item 3.57: GetCompositeScheduleResponse unclear how/when to use which start field**
>
> The description of the field startSchedule must be replaced by the following.
>
> *Old text:* Optional. Starting point of an absolute schedule. If absent the schedule will be relative to start of
> charging.
>
> *New text:* Optional. Starting point of an absolute schedule. If absent the schedule will be relative to start of
> charging.
>
> When ChargingSchedule is used as part of a GetCompositeSchedule.conf message, then this field must be omitted.

<!-- -->

> **Errata v4.0, item 4.17: Typo in ChargingSchedule chargingSchedulePeriod description**
>
> There is a typo in the description of chargingSchedulePeriod.
>
> *Old text:* The startSchedule of the first ChargingSchedulePeriod SHALL always be 0.
>
> *New text:* The startPeriod of the first ChargingSchedulePeriod SHALL always be 0.

### 7.14. ChargingSchedulePeriod

Class

Charging schedule period structure defines a time period in a charging schedule, as used in: ChargingSchedule.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **startPeriod** | integer | 1..1 | Required. Start of the period, in seconds from the start of schedule. The value of StartPeriod also defines the stop time of the previous period. |
| **limit** | decimal | 1..1 | Required. Charging rate limit during the schedule period, in the applicable chargingRateUnit, for example in Amperes or Watts. Accepts at most one digit fraction (e.g. 8.1). |
| **numberPhases** | integer | 0..1 | Optional. The number of phases that can be used for charging. If a number of phases is needed, numberPhases=3 will be assumed unless another number is given. |

### 7.15. CiString20Type

Type

Generic used case insensitive string of 20 characters.

> **Errata v4.0, item 3.58: Improved definition of string types: CiString20Type.**
>
> Description of: CiString20Type can now be read as: "A String that has to be exactly 20 characters long." This is a
> maximum length, not a required length.
>
> *Old text:* Generic used case insensitive string of 20 characters.
>
> *New text:* A case insensitive string with a maximum length of 20 characters.

| FIELD TYPE | DESCRIPTION |
|---|---|
| CiString[20] | String is case insensitive. |

### 7.16. CiString25Type

*Type* Generic used case insensitive string of 25 characters.

> **Errata v4.0, item 3.59: Improved definition of string types: CiString25Type.**
>
> Description of: CiString25Type can now be read as: "A String that has to be exactly 25 characters long." This is a
> maximum length, not a required length.
>
> *Old text:* Generic used case insensitive string of 25 characters.
>
> *New text:* A case insensitive string with a maximum length of 25 characters.

| FIELD TYPE | DESCRIPTION |
|---|---|
| CiString[25] | String is case insensitive. |

### 7.17. CiString50Type

Type

Generic used case insensitive string of 50 characters.

> **Errata v4.0, item 3.60: Improved definition of string types: CiString50Type.**
>
> Description of: CiString50Type can now be read as: "A String that has to be exactly 50 characters long." This is a
> maximum length, not a required length.
>
> *Old text:* Generic used case insensitive string of 50 characters.
>
> *New text:* A case insensitive string with a maximum length of 50 characters.

| FIELD TYPE | DESCRIPTION |
|---|---|
| CiString[50] | String is case insensitive. |

### 7.18. CiString255Type

Type

Generic used case insensitive string of 255 characters.

> **Errata v4.0, item 3.61: Improved definition of string types: CiString255Type.**
>
> Description of: CiString255Type can now be read as: "A String that has to be exactly 255 characters long." This is a
> maximum length, not a required length.
>
> *Old text:* Generic used case insensitive string of 255 characters.
>
> *New text:* A case insensitive string with a maximum length of 255 characters.

| FIELD TYPE | DESCRIPTION |
|---|---|
| CiString[255] | String is case insensitive. |

### 7.19. CiString500Type

Type

Generic used case insensitive string of 500 characters.

> **Errata v4.0, item 3.62: Improved definition of string types: CiString500Type.**
>
> Description of: CiString500Type can now be read as: "A String that has to be exactly 500 characters long." This is a
> maximum length, not a required length.
>
> *Old text:* Generic used case insensitive string of 500 characters.
>
> *New text:* A case insensitive string with a maximum length of 500 characters.

| FIELD TYPE | DESCRIPTION |
|---|---|
| CiString[500] | String is case insensitive. |

### 7.20. ClearCacheStatus

Enumeration

Status returned in response to ClearCache.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Command has been executed. |
| **Rejected** | Command has not been executed. |

### 7.21. ClearChargingProfileStatus

Enumeration

Status returned in response to ClearChargingProfile.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Request has been accepted and will be executed. |
| **Unknown** | No Charging Profile(s) were found matching the request. |

### 7.22. ConfigurationStatus

Enumeration

Status in ChangeConfiguration.conf.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Configuration key is supported and setting has been changed. |
| **Rejected** | Configuration key is supported, but setting could not be changed. |
| **RebootRequired** | Configuration key is supported and setting has been changed, but change will be available after reboot (Charge Point will not reboot itself) |
| **NotSupported** | Configuration key is not supported. |

### 7.23. DataTransferStatus

Enumeration

Status in DataTransfer.conf.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Message has been accepted and the contained request is accepted. |
| **Rejected** | Message has been accepted but the contained request is rejected. |
| **UnknownMessageId** | Message could not be interpreted due to unknown messageId string. |
| **UnknownVendorId** | Message could not be interpreted due to unknown vendorId string. |

### 7.24. DiagnosticsStatus

Enumeration

Status in DiagnosticsStatusNotification.req.

| VALUE | DESCRIPTION |
|---|---|
| **Idle** | Charge Point is not performing diagnostics related tasks. Status Idle SHALL only be used as in a DiagnosticsStatusNotification.req that was triggered by a TriggerMessage.req |
| **Uploaded** | Diagnostics information has been uploaded. |
| **UploadFailed** | Uploading of diagnostics failed. |
| **Uploading** | File is being uploaded. |

### 7.25. FirmwareStatus

Enumeration

Status of a firmware download as reported in FirmwareStatusNotification.req.

| VALUE | DESCRIPTION |
|---|---|
| **Downloaded** | New firmware has been downloaded by Charge Point. |
| **DownloadFailed** | Charge point failed to download firmware. |
| **Downloading** | Firmware is being downloaded. |
| **Idle** | Charge Point is not performing firmware update related tasks. Status Idle SHALL only be used as in a FirmwareStatusNotification.req that was triggered by a TriggerMessage.req |
| **InstallationFailed** | Installation of new firmware has failed. |
| **Installing** | Firmware is being installed. |
| **Installed** | New firmware has successfully been installed in charge point. |

### 7.26. GetCompositeScheduleStatus

*Enumeration* Status returned in response to GetCompositeSchedule.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Request has been accepted and will be executed. |
| **Rejected** | Request has not been accepted and will not be executed. |

### 7.27. IdTagInfo

Class

Contains status information about an identifier. It is returned in Authorize, Start Transaction and Stop Transaction
responses.

If expiryDate is not given, the status has no end date.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **expiryDate** | dateTime | 0..1 | Optional. This contains the date at which idTag should be removed from the Authorization Cache. |
| **parentIdTag** | [IdToken](#728-idtoken) | 0..1 | Optional. This contains the parent-identifier. |
| **status** | [AuthorizationStatus](#72-authorizationstatus) | 1..1 | Required. This contains whether the idTag has been accepted or not by the Central System. |

### 7.28. IdToken

Type

Contains the identifier to use for authorization. It is a case insensitive string. In future releases this may become a
complex type to support multiple forms of identifiers.

| FIELD TYPE | DESCRIPTION |
|---|---|
| [CiString20Type](#715-cistring20type) | IdToken is case insensitive. |

### 7.29. KeyValue

Class

Contains information about a specific configuration key. It is returned in GetConfiguration.conf.

| NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **key** | [CiString50Type](#717-cistring50type) | 1..1 | Required. |
| **readonly** | boolean | 1..1 | Required. False if the value can be set with the ChangeConfiguration message. |
| **value** | [CiString500Type](#719-cistring500type) | 0..1 | Optional. If key is known but not set, this field may be absent. |

### 7.30. Location

Enumeration

Allowable values of the optional "location" field of a value element in SampledValue.

| VALUE | DESCRIPTION |
|---|---|
| **Body** | Measurement inside body of Charge Point (e.g. Temperature) |
| **Cable** | Measurement taken from cable between EV and Charge Point |
| **EV** | Measurement taken by EV |
| **Inlet** | Measurement at network (“grid”) inlet connection |
| **Outlet** | Measurement at a Connector. Default value |

### 7.31. Measurand

Enumeration

Allowable values of the optional "measurand" field of a Value element, as used in MeterValues.req and
StopTransaction.req messages. Default value of "measurand" is always "Energy.Active.Import.Register"

> Import is energy flow from the Grid to the Charge Point, EV or other load. Export is energy flow from the EV to the
> Charge Point and/or from the Charge Point to the Grid.

| VALUE | DESCRIPTION |
|---|---|
| **Current.Export** | Instantaneous current flow from EV |
| **Current.Import** | Instantaneous current flow to EV |
| **Current.Offered** | Maximum current offered to EV |
| **Energy.Active.Export.Register** | Numerical value read from the "active electrical energy" (Wh or kWh) register of the (most authoritative) electrical meter measuring energy exported (to the grid). |
| **Energy.Active.Import.Register** | Numerical value read from the "active electrical energy" (Wh or kWh) register of the (most authoritative) electrical meter measuring energy imported (from the grid supply). |
| **Energy.Reactive.Export.Register** | Numerical value read from the "reactive electrical energy" (VARh or kVARh) register of the (most authoritative) electrical meter measuring energy exported (to the grid). |
| **Energy.Reactive.Import.Register** | Numerical value read from the "reactive electrical energy" (VARh or kVARh) register of the (most authoritative) electrical meter measuring energy imported (from the grid supply). |
| **Energy.Active.Export.Interval** | Absolute amount of "active electrical energy" (Wh or kWh) exported (to the grid) during an associated time "interval", specified by a Metervalues ReadingContext, and applicable interval duration configuration values (in seconds) for "ClockAlignedDataInterval" and "MeterValueSampleInterval". |
| **Energy.Active.Import.Interval** | Absolute amount of "active electrical energy" (Wh or kWh) imported (from the grid supply) during an associated time "interval", specified by a Metervalues ReadingContext, and applicable interval duration configuration values (in seconds) for "ClockAlignedDataInterval" and "MeterValueSampleInterval". |
| **Energy.Reactive.Export.Interval** | Absolute amount of "reactive electrical energy" (VARh or kVARh) exported (to the grid) during an associated time "interval", specified by a Metervalues ReadingContext, and applicable interval duration configuration values (in seconds) for "ClockAlignedDataInterval" and "MeterValueSampleInterval". |
| **Energy.Reactive.Import.Interval** | Absolute amount of "reactive electrical energy" (VARh or kVARh) imported (from the grid supply) during an associated time "interval", specified by a Metervalues ReadingContext, and applicable interval duration configuration values (in seconds) for "ClockAlignedDataInterval" and "MeterValueSampleInterval". |
| **Frequency** | Instantaneous reading of powerline frequency. NOTE: OCPP 1.6 does not have a UnitOfMeasure for frequency, the UnitOfMeasure for any SampledValue with measurand: Frequency is Hertz. |
| **Power.Active.Export** | Instantaneous active power exported by EV. (W or kW) |
| **Power.Active.Import** | Instantaneous active power imported by EV. (W or kW) |
| **Power.Factor** | Instantaneous power factor of total energy flow |
| **Power.Offered** | Maximum power offered to EV |
| **Power.Reactive.Export** | Instantaneous reactive power exported by EV. (var or kvar) |
| **Power.Reactive.Import** | Instantaneous reactive power imported by EV. (var or kvar) |
| **RPM** | Fan speed in RPM |
| **SoC** | State of charge of charging vehicle in percentage |
| **Temperature** | Temperature reading inside Charge Point. |
| **Voltage** | Instantaneous AC RMS supply voltage |

All "Register" values relating to a single charging transaction, or a non-transactional consumer (e.g. charge point
internal power supply, overall supply) MUST be monotonically increasing in time.

> The actual quantity of energy corresponding to a reported ".Register" value is computed as the register value in
> question minus the register value recorded/reported at the start of the transaction or other relevant starting
> reference point in time. For improved auditability, ".Register" values SHOULD reported exactly as they are directly
> read from a non-volatile register in the electrical metering hardware, and SHOULD NOT be re-based to zero at the start
> of transactions. This allows any "missing energy" between sequential transactions, due to

hardware fault, mis-wiring, fraud, etc. to be identified, by allowing the Central System to confirm that the starting
register value of any transaction is identical to the finishing register value of the preceding transaction on the same
connector.

### 7.32. MessageTrigger

Enumeration

Type of request to be triggered in a TriggerMessage.req.

| VALUE | DESCRIPTION |
|---|---|
| **BootNotification** | To trigger a BootNotification request |
| **DiagnosticsStatusNotification** | To trigger a DiagnosticsStatusNotification request |
| **FirmwareStatusNotification** | To trigger a FirmwareStatusNotification request |
| **Heartbeat** | To trigger a Heartbeat request |
| **MeterValues** | To trigger a MeterValues request |
| **StatusNotification** | To trigger a StatusNotification request |

### 7.33. MeterValue

Class

Collection of one or more sampled values in MeterValues.req and StopTransaction.req. All sampled values in a MeterValue
are sampled at the same point in time.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **timestamp** | dateTime | 1..1 | Required. Timestamp for measured value(s). |
| **sampledValue** | [SampledValue](#743-sampledvalue) | 1..* | Required. One or more measured values |

### 7.34. Phase

Enumeration

Phase as used in SampledValue. Phase specifies how a measured value is to be interpreted. Please note that not all
values of Phase are applicable to all Measurands.

| VALUE | DESCRIPTION |
|---|---|
| **L1** | Measured on L1 |
| **L2** | Measured on L2 |
| **L3** | Measured on L3 |
| **N** | Measured on Neutral |
| **L1-N** | Measured on L1 with respect to Neutral conductor |
| **L2-N** | Measured on L2 with respect to Neutral conductor |
| **L3-N** | Measured on L3 with respect to Neutral conductor |
| **L1-L2** | Measured between L1 and L2 |
| **L2-L3** | Measured between L2 and L3 |
| **L3-L1** | Measured between L3 and L1 |

### 7.35. ReadingContext

Enumeration

Values of the context field of a value in SampledValue.

| VALUE | DESCRIPTION |
|---|---|
| **Interruption.Begin** | Value taken at start of interruption. |
| **Interruption.End** | Value taken when resuming after interruption. |
| **Other** | Value for any other situations. |
| **Sample.Clock** | Value taken at clock aligned interval. |
| **Sample.Periodic** | Value taken as periodic sample relative to start time of transaction. |
| **Transaction.Begin** | Value taken at start of transaction. |
| **Transaction.End** | Value taken at end of transaction. |
| **Trigger** | Value taken in response to a TriggerMessage.req |

### 7.36. Reason

Enumeration

Reason for stopping a transaction in StopTransaction.req.

| VALUE | DESCRIPTION |
|---|---|
| **DeAuthorized** | The transaction was stopped because of the authorization status in a StartTransaction.conf |
| **EmergencyStop** | Emergency stop button was used. |
| **EVDisconnected** | disconnecting of cable, vehicle moved away from inductive charge unit. |
| **HardReset** | A hard reset command was received. |
| **Local** | Stopped locally on request of the user at the Charge Point. This is a regular termination of a transaction. Examples: presenting an RFID tag, pressing a button to stop. |
| **Other** | Any other reason. |
| **PowerLoss** | Complete loss of power. |
| **Reboot** | A locally initiated reset/reboot occurred. (for instance watchdog kicked in) |
| **Remote** | Stopped remotely on request of the user. This is a regular termination of a transaction. Examples: termination using a smartphone app, exceeding a (non local) prepaid credit. |
| **SoftReset** | A soft reset command was received. |
| **UnlockCommand** | Central System sent an Unlock Connector command. |

### 7.37. RecurrencyKindType

Enumeration

Type of recurrence of a charging profile, as used in ChargingProfile.

| VALUE | DESCRIPTION |
|---|---|
| **Daily** | The schedule restarts every 24 hours, at the same time as in the startSchedule. |
| **Weekly** | The schedule restarts every 7 days, at the same time and day-of-the-week as in the startSchedule. |

### 7.38. RegistrationStatus

Enumeration

Result of registration in response to BootNotification.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Charge point is accepted by Central System. |
| **Pending** | Central System is not yet ready to accept the Charge Point. Central System may send messages to retrieve information or prepare the Charge Point. |
| **Rejected** | Charge point is not accepted by Central System. This may happen when the Charge Point id is not known by Central System. |

### 7.39. RemoteStartStopStatus

Enumeration

The result of a RemoteStartTransaction.req or RemoteStopTransaction.req request.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Command will be executed. |
| **Rejected** | Command will not be executed. |

### 7.40. ReservationStatus

Enumeration

Status in ReserveNow.conf.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Reservation has been made. |
| **Faulted** | Reservation has not been made, because connectors or specified connector are in a faulted state. |
| **Occupied** | Reservation has not been made. All connectors or the specified connector are occupied. |
| **Rejected** | Reservation has not been made. Charge Point is not configured to accept reservations. |
| **Unavailable** | Reservation has not been made, because connectors or specified connector are in an unavailable state. |

### 7.41. ResetStatus

Enumeration

Result of Reset.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Command will be executed. |
| **Rejected** | Command will not be executed. |

### 7.42. ResetType

Enumeration

Type of reset requested by Reset.req.

| VALUE | DESCRIPTION |
|---|---|
| **Hard** | Restart (all) the hardware, the Charge Point is not required to gracefully stop ongoing transaction. If possible the Charge Point sends a StopTransaction.req for previously ongoing transactions after having restarted and having been accepted by the Central System via a BootNotification.conf. This is a last resort solution for a not correctly functioning Charge Point, by sending a "hard" reset, (queued) information might get lost. |
| **Soft** | Stop ongoing transactions gracefully and sending StopTransaction.req for every ongoing transaction. It should then restart the application software (if possible, otherwise restart the processor/controller). |

### 7.43. SampledValue

Class

Single sampled value in MeterValues. Each value can be accompanied by optional fields.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| **value** | String | 1..1 | Required. Value as a “Raw” (decimal) number or “SignedData”. Field Type is “string” to allow for digitally signed data readings. Decimal numeric values are also acceptable to allow fractional values for measurands such as Temperature and Current. |
| **context** | [ReadingContext](#735-readingcontext) | 0..1 | Optional. Type of detail value: start, end or sample. Default = “Sample.Periodic” |
| **format** | [ValueFormat](#749-valueformat) | 0..1 | Optional. Raw or signed data. Default = “Raw” |
| **measurand** | [Measurand](#731-measurand) | 0..1 | Optional. Type of measurement. Default = “Energy.Active.Import.Register” |
| **phase** | [Phase](#734-phase) | 0..1 | Optional. indicates how the measured value is to be interpreted. For instance between L1 and neutral (L1-N) Please note that not all values of phase are applicable to all Measurands. When phase is absent, the measured value is interpreted as an overall value. |
| **location** | [Location](#730-location) | 0..1 | Optional. Location of measurement. Default=”Outlet” |
| **unit** | [UnitOfMeasure](#745-unitofmeasure) | 0..1 | Optional. Unit of the value. Default = “Wh” if the (default) measurand is an “Energy” type. |

### 7.44. TriggerMessageStatus

Enumeration

Status in TriggerMessage.conf.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Requested notification will be sent. |
| **Rejected** | Requested notification will not be sent. |
| **NotImplemented** | Requested notification cannot be sent because it is either not implemented or unknown. |

### 7.45. UnitOfMeasure

Enumeration

Allowable values of the optional "unit" field of a Value element, as used in SampledValue. Default value of "unit" is
always "Wh".

| VALUE | DESCRIPTION |
|---|---|
| **Wh** | Watt-hours (energy). Default. |
| **kWh** | kiloWatt-hours (energy). |
| **varh** | Var-hours (reactive energy). |
| **kvarh** | kilovar-hours (reactive energy). |
| **W** | Watts (power). |
| **kW** | kilowatts (power). |
| **VA** | VoltAmpere (apparent power). |
| **kVA** | kiloVolt Ampere (apparent power). |
| **var** | Vars (reactive power). |
| **kvar** | kilovars (reactive power). |
| **A** | Amperes (current). |
| **V** | Voltage (r.m.s. AC). |
| **Celsius** | Degrees (temperature). |
| **Fahrenheit** | Degrees (temperature). |
| **K** | Degrees Kelvin (temperature). |
| **Percent** | Percentage. |

### 7.46. UnlockStatus

Enumeration

Status in response to UnlockConnector.req.

| VALUE | DESCRIPTION |
|---|---|
| **Unlocked** | Connector has successfully been unlocked. |
| **UnlockFailed** | Failed to unlock the connector: The Charge Point has tried to unlock the connector and has detected that the connector is still locked or the unlock mechanism failed. |
| **NotSupported** | Charge Point has no connector lock, or ConnectorId is unknown. |

### 7.47. UpdateStatus

Enumeration

Type of update for a SendLocalList.req.

| VALUE | DESCRIPTION |
|---|---|
| **Accepted** | Local Authorization List successfully updated. |
| **Failed** | Failed to update the Local Authorization List. |
| **NotSupported** | Update of Local Authorization List is not supported by Charge Point. |
| **VersionMismatch** | Version number in the request for a differential update is less or equal then version number of current list. |

### 7.48. UpdateType

Enumeration

Type of update for a SendLocalList.req.

| VALUE | DESCRIPTION |
|---|---|
| **Differential** | Indicates that the current Local Authorization List must be updated with the values in this message. |
| **Full** | Indicates that the current Local Authorization List must be replaced by the values in this message. |

### 7.49. ValueFormat

Enumeration

Format that specifies how the value element in SampledValue is to be interpreted.

| VALUE | DESCRIPTION |
|---|---|
| **Raw** | Data is to be interpreted as integer/decimal numeric data. |
| **SignedData** | Data is represented as a signed binary data block, encoded as hex data. |

## 8. Firmware and Diagnostics File Transfer

This section is normative.

The supported transfer protocols are controlled by the configuration key *SupportedFileTransferProtocols*. FTP, FTPS,
HTTP, HTTPS (CSL)

### 8.1. Download Firmware

When a Charge Point is notified about new firmware, it needs to be able to download this firmware. The Central System
supplies in the request an URL where the firmware can be downloaded. The URL also contains the protocol which must be
used to download the firmware.

It is recommended that the firmware is downloaded via FTP or FTPS. FTP(S) is better optimized for large binary data than
HTTP. Also FTP(S) has the ability to resume downloads. In case a download is interrupted, the Charge Point can resume
downloading after the part it already has downloaded. The FTP URL is of format: *ftp://user:password@host:port/path* in
which the parts *user:password@*, *:password* or *:port* may be excluded.

To ensure that the correct firmware is downloaded, it is RECOMMENDED that the firmware is also digitally signed.

### 8.2. Upload Diagnostics

When a Charge Point is requested to upload a diagnostics file, the Central System supplies in the request an URL where
the Charge Point should upload the file. The URL also contains the protocol which must be used to upload the file.

It is recommended that the diagnostics file is downloaded via FTP or FTPS. FTP(S) is better optimized for large binary
data than HTTP. Also FTP(S) has the ability to resume uploads. In case an upload is interrupted, the Charge Point can
resume uploading after the part it already has uploaded. The FTP URL is of format: *ftp://user:password@host:port/path*
in which the parts *user:password@*, *:password* or *:port* may be excluded.

## 9. Standard Configuration Key Names & Values

Below follows a list of all configuration keys with a role standardized in this specification. The list is separated by
Feature Profiles. A required configuration key mentioned under a particular profile only has to be supported by the
Charge Point if it supports that profile.

For optional Configuration Keys with a boolean type, the following rules apply for the configuration key in the response
to a GetConfiguration.req without a list of keys:

- If the key is present, the Charge Point provides the functionality that is configured by the key, and it can be
  enabled or disabled by setting the value for the key.
- If the key is not present, the Charge Point does not provide the functionality that can be configured by the key.

The "Accessibility" property shows if the value for a certain configuration key is read-only ("R") or read-write ("RW").
In case the key is read-only, the Central System can read the value for the key using GetConfiguration, but not write
it. In case the accessibility is read-write, the Central System can also write the value for the key using
ChangeConfiguration.

### 9.1. Core Profile

#### 9.1.1. AllowOfflineTxForUnknownId

| Required/optional | optional |
|---|---|
| **Accessibility** | RW |
| **Type** | boolean |
| **Description** | If this key exists, the Charge Point supports Unknown Offline Authorization. If this key reports a value of *true*, Unknown Offline Authorization is enabled. |

#### 9.1.2. AuthorizationCacheEnabled

| Required/optional | optional |
|---|---|
| **Accessibility** | RW |
| **Type** | boolean |
| **Description** | If this key exists, the Charge Point supports an Authorization Cache. If this key reports a value of *true*, the Authorization Cache is enabled. |

#### 9.1.3. AuthorizeRemoteTxRequests

| Required/optional | required |
|---|---|

| Accessibility | R or RW. Choice is up to Charge Point implementation. |
|---|---|
| **Type** | boolean |
| **Description** | Whether a remote request to start a transaction in the form of a RemoteStartTransaction.req message should be authorized beforehand like a local action to start a transaction. |

#### 9.1.4. BlinkRepeat

| Required/optional | optional |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | times |
| **Description** | Number of times to blink Charge Point lighting when signalling |

#### 9.1.5. ClockAlignedDataInterval

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | seconds |
| **Description** | Size (in seconds) of the clock-aligned data interval. This is the size (in seconds) of the set of evenly spaced aggregation intervals per day, starting at 00:00:00 (midnight). For example, a value of 900 (15 minutes) indicates that every day should be broken into 96 15-minute intervals. When clock aligned data is being transmitted, the interval in question is identified by the start time and (optional) duration interval value, represented according to the ISO8601 standard. All "per-period" data (e.g. energy readings) should be accumulated (for "flow" type measurands such as energy), or averaged (for other values) across the entire interval (or partial interval, at the beginning or end of a Transaction), and transmitted (if so enabled) at the end of each interval, bearing the interval start time timestamp. A value of "0" (numeric zero), by convention, is to be interpreted to mean that no clock-aligned data should be transmitted. |

> **Errata v4.0, item 3.75: Incorrect text about duration in MeterValue**
>
> There is some text in the description of the configuration key: ClockAlignedDataInterval, talking about MeterValue
> duration. There is no duration of a MeterValue. This is old text from OCPP 1.5, which was already incorrect in OCPP
> 1.5. This text should have been removed.
>
> *Ignore incorrect text:* " and (optional) duration interval value, represented according to the ISO8601 standard"

#### 9.1.6. ConnectionTimeOut

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | seconds |

| Description | Interval *from beginning of status: 'Preparing' until incipient Transaction is automatically canceled, due to failure of EV driver to (correctly) insert the charging cable connector(s) into the appropriate socket(s). The Charge Point SHALL go back to the original state, probably: 'Available'. |
|---|---|

> **Errata v4.0, item 3.76: Improved description configuration key: "ConnectionTimeOut"**
>
> *Old text:* Interval from beginning of status: 'Preparing' until incipient session is automatically canceled, due to
> failure of EV driver to (correctly) insert the charging cable connector(s) into the appropriate socket(s). The Charge
> Point SHALL go back to the original state, probably: 'Available'
>
> *New text:* Interval from beginning of status: 'Preparing' until incipient session is automatically canceled, due to
> failure of EV driver to (correctly) insert the charging cable connector(s) into the appropriate socket(s). The Charge
> Point SHALL go back to the original state, typically: 'Available'
>
> Editor's note: the Edition 2 text above says "incipient Transaction" where the errata old text says "incipient
> session".

#### 9.1.7. ConnectorPhaseRotation

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | CSL |
| **Description** | The phase rotation per connector in respect to the connector’s electrical meter (or if absent, the grid connection). Possible values per connector are: `NotApplicable` (for Single phase or DC Charge Points) `Unknown` (not (yet) known) `RST` (Standard Reference Phasing) `RTS` (Reversed Reference Phasing) `SRT` (Reversed 240 degree rotation) `STR` (Standard 120 degree rotation) `TRS` (Standard 240 degree rotation) `TSR` (Reversed 120 degree rotation) R can be identified as phase 1 (L1), S as phase 2 (L2), T as phase 3 (L3). If known, the Charge Point MAY also report the phase rotation between the grid connection and the main energymeter by using index number Zero (0). Values are reported in CSL, formatted: 0.RST, 1.RST, 2.RTS |

#### 9.1.8. ConnectorPhaseRotationMaxLength

| Required/optional | optional |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of items in a `ConnectorPhaseRotation` Configuration Key. |

#### 9.1.9. GetConfigurationMaxKeys

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of requested configuration keys in a GetConfiguration.req PDU. |

#### 9.1.10. HeartbeatInterval

| Required/optional | required |
|---|---|

| Accessibility | RW |
|---|---|
| **Type** | integer |
| **Unit** | seconds |
| **Description** | Interval of inactivity (no OCPP exchanges) with central system after which the Charge Point should send a Heartbeat.req PDU |

#### 9.1.11. LightIntensity

| Required/optional | optional |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | % |
| **Description** | Percentage of maximum intensity at which to illuminate Charge Point lighting |

#### 9.1.12. LocalAuthorizeOffline

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | boolean |
| **Description** | whether the Charge Point, when *offline*, will start a transaction for locally-authorized identifiers. |

#### 9.1.13. LocalPreAuthorize

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | boolean |
| **Description** | whether the Charge Point, when online, will start a transaction for locally-authorized identifiers without waiting for or requesting an Authorize.conf from the Central System |

#### 9.1.14. MaxEnergyOnInvalidId

| Required/optional | optional |
|---|---|

| Accessibility | RW |
|---|---|
| **Type** | integer |
| **Unit** | Wh |
| **Description** | Maximum energy in Wh delivered when an identifier is invalidated by the Central System after start of a transaction. |

> **Errata v4.0, item 3.82: Missing standard Configuration Key for Message Timeout**
>
> OCPP does not define what the required message timeout is. As OCPP is used for a lot of different transport layers,
> from 3G to fiber, timing can be very different. A CPO needs to be able to configure this, based on the network used.
> But OCPP did not define a standard configuration key for this.
>
> New definition (the errata sheet numbers it 9.1.15; this document keeps the Edition 2 numbering):
>
> **MessageTimeout**
>
> | Required/optional | optional |
> |---|---|
> | **Accessibility** | RW |
> | **Type** | integer |
> | **Description** | Defines the OCPP Message timeout in seconds. If the Charge Point has not received a response to a request within this timeout, the Charge Point SHALL consider the request timed out. |

#### 9.1.15. MeterValuesAlignedData

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | CSL |
| **Description** | Clock-aligned measurand(s) to be included in a MeterValues.req PDU, every `ClockAlignedDataInterval` seconds |

#### 9.1.16. MeterValuesAlignedDataMaxLength

| Required/optional | optional |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of items in a `MeterValuesAlignedData` Configuration Key. |

#### 9.1.17. MeterValuesSampledData

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | CSL |
| **Description** | Sampled measurands to be included in a MeterValues.req PDU, every `MeterValueSampleInterval` seconds. Where applicable, the Measurand is combined with the optional phase; for instance: Voltage.L1 Default: "Energy.Active.Import.Register" |

#### 9.1.18. MeterValuesSampledDataMaxLength

| Required/optional | optional |
|---|---|
| **Accessibility** | R |

| Type | integer |
|---|---|
| **Description** | Maximum number of items in a `MeterValuesSampledData` Configuration Key. |

#### 9.1.19. MeterValueSampleInterval

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | seconds |
| **Description** | Interval between sampling of metering (or other) data, intended to be transmitted by "MeterValues" PDUs. For charging session data (ConnectorId>0), samples are acquired and transmitted periodically at this interval from the start of the charging transaction. A value of "0" (numeric zero), by convention, is to be interpreted to mean that no sampled data should be transmitted. |

#### 9.1.20. MinimumStatusDuration

| Required/optional | optional |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | seconds |
| **Description** | The minimum duration that a Charge Point or Connector status is stable before a StatusNotification.req PDU is sent to the Central System. |

#### 9.1.21. NumberOfConnectors

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | The number of physical charging connectors of this Charge Point. |

#### 9.1.22. ResetRetries

| Required/optional | required |
|---|---|

| Accessibility | RW |
|---|---|
| **Type** | integer |
| **Unit** | times |
| **Description** | Number of times to retry an unsuccessful reset of the Charge Point. |

> **Errata v4.0, item 3.89: Central System needs to known maximum amount of meter values in StopTransaction**
>
> When a Charge Point is configured to provide meter values in the StopTransaction via: StopTxnSampledData and/or
> StopTxnAlignedData, and the Transaction takes really long (think: EV parked for days at an airport) or the interval in
> configured to a low value in: ClockAlignedDataInterval or MeterValueSampleInterval, the Charge Point might collect
> more meter values than it can store or send in a StopTransaction. In this case the Charge Point needs to drop
> intermediate values to prevent crashes etc. But the Central System needs to known at what point this happens.
>
> New definition (the errata sheet numbers it 9.1.23; this document keeps the Edition 2 numbering):
>
> **StopTransactionMaxMeterValues**
>
> | Required/optional | optional |
> |---|---|
> | **Accessibility** | R |
> | **Type** | integer |
> | **Description** | The maximum amount of meter values that this Charge Point can report in the transactionData field of a StopTransaction.req. When the amount of meter values collected for a transaction exceeds: StopTransactionMaxMeterValues, the Charge Point MAY drop intermediate meter values, to prevent running out of memory, or being unable to send the StopTransaction.req (overrunning the transmit buffer size). The Start and Stop meter values SHALL never be dropped. When the Charge Point needs to store more intermediate values than: StopTransactionMaxMeterValues, it is RECOMMENDED not to start dropping messages from the start, or stop storing new values. It is better to drop intermediate messages first (1st message, 3th message, 5th message etc.), or uses a smart algorithm, for example remove duplicate values first. etc. |

#### 9.1.23. StopTransactionOnEVSideDisconnect

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | boolean |
| **Description** | When set to *true*, the Charge Point SHALL administratively stop the transaction when the cable is unplugged from the EV. |

> **Errata v4.0, item 3.79: Configuration key: "StopTransactionOnEVSideDisconnect" should not be required**
>
> It was added to OCPP to support EVs without lock at the car side. But this is now never the case, it was only the case
> with the first version of the Mitsubishi Outlander PHEV. The German eichrect does not allow this configuration key to
> be implemented.
>
> |  | Old value | New value |
> |---|---|---|
> | Required/optional | required | optional |
> | Accessibility | RW | R or RW. Choice is up to Charge Point implementation. |

#### 9.1.24. StopTransactionOnInvalidId

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | boolean |
| **Description** | whether the Charge Point will stop an ongoing transaction when it receives a non- *Accepted* authorization status in a StartTransaction.conf for this transaction |

#### 9.1.25. StopTxnAlignedData

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | CSL |
| **Description** | Clock-aligned periodic measurand(s) to be included in the TransactionData element of StopTransaction.req MeterValues.req PDU for every `ClockAlignedDataInterval` of the Transaction |

#### 9.1.26. StopTxnAlignedDataMaxLength

| Required/optional | optional |
|---|---|
| **Accessibility** | R |

| Type | integer |
|---|---|
| **Description** | Maximum number of items in a `StopTxnAlignedData` Configuration Key. |

#### 9.1.27. StopTxnSampledData

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | CSL |
| **Description** | Sampled measurands to be included in the TransactionData element of StopTransaction.req PDU, every `MeterValueSampleInterval` seconds from the start of the charging session |

#### 9.1.28. StopTxnSampledDataMaxLength

| Required/optional | optional |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of items in a `StopTxnSampledData` Configuration Key. |

#### 9.1.29. SupportedFeatureProfiles

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | CSL |
| **Description** | A list of supported Feature Profiles. Possible profile identifiers: Core, FirmwareManagement, LocalAuthListManagement, Reservation, SmartCharging and RemoteTrigger. |

#### 9.1.30. SupportedFeatureProfilesMaxLength

> **Errata v4.0, item 3.80: Unneeded configuration key: "SupportedFeatureProfilesMaxLength"**
>
> The description of the configuration key: SupportedFeatureProfilesMaxLength has no use. SupportedFeatureProfiles is a
> readonly configuration key.
>
> *Additional text (before the table):* NOTE: This configuration key does not have to be implemented. It should not have
> been part of OCPP 1.6, "SupportedFeatureProfiles" is a readonly configuration key.

| Required/optional | optional |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of items in a `SupportedFeatureProfiles` Configuration Key. |

#### 9.1.31. TransactionMessageAttempts

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | times |
| **Description** | How often the Charge Point should try to submit a transaction-related message when the Central System fails to process it. |

#### 9.1.32. TransactionMessageRetryInterval

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | seconds |
| **Description** | How long the Charge Point should wait before resubmitting a transaction-related message that the Central System failed to process. |

#### 9.1.33. UnlockConnectorOnEVSideDisconnect

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | boolean |
| **Description** | When set to *true*, the Charge Point SHALL unlock the cable on Charge Point side when the cable is unplugged at the EV. |

> **Errata v4.0, item 3.83: Unclear how to implement UnlockConnectorOnEVSideDisconnect with a Charge Point with a fixed
> cable**
>
> In the table describing the variable UnlockConnectorOnEVSideDisconnect change the text of the following rows:
>
> | **Accessibility** | RW (RO in case of fixed cable) |
> |---|---|
> | **Description** | When set to true, the Charge Point SHALL unlock the cable on Charge Point side when the cable is unplugged at the EV. A Charge Point with a fixed cable SHALL always report this value as false and SHALL not allow this value to be changed. |

#### 9.1.34. WebSocketPingInterval

| Required/optional | optional |
|---|---|
| **Accessibility** | RW |
| **Type** | integer |
| **Unit** | seconds |

| Description | Only relevant for websocket implementations. 0 disables client side websocket Ping/Pong. In this case there is either no ping/pong or the server initiates the ping and client responds with Pong. Positive values are interpreted as number of seconds between pings. Negative values are not allowed. ChangeConfiguration is expected to return a REJECTED result. |
|---|---|

### 9.2. Local Auth List Management Profile

#### 9.2.1. LocalAuthListEnabled

| Required/optional | required |
|---|---|
| **Accessibility** | RW |
| **Type** | boolean |
| **Description** | whether the Local Authorization List is enabled |

#### 9.2.2. LocalAuthListMaxLength

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of identifications that can be stored in the Local Authorization List |

#### 9.2.3. SendLocalListMaxLength

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of identifications that can be send in a single SendLocalList.req |

### 9.3. Reservation Profile

#### 9.3.1. ReserveConnectorZeroSupported

| Required/optional | optional |
|---|---|
| **Accessibility** | R |
| **Type** | boolean |

| Description | If this configuration key is present and set to *true*: Charge Point support reservations on connector 0. |
|---|---|

### 9.4. Smart Charging Profile

#### 9.4.1. ChargeProfileMaxStackLevel

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Max StackLevel of a ChargingProfile. The number defined also indicates the max allowed number of installed charging schedules per Charging Profile Purposes. |

#### 9.4.2. ChargingScheduleAllowedChargingRateUnit

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | CSL |
| **Description** | A list of supported quantities for use in a ChargingSchedule. Allowed values: 'Current' and 'Power' |

> **Errata v4.0, item 3.86: Configuration key: "ChargingScheduleAllowedChargingRateUnit" values confusing**
>
> The configuration key: ChargingScheduleAllowedChargingRateUnit has two allowed values: 'Current' and 'Power'. While
> ChargingRateUnitType ([7.12](#712-chargingrateunittype)) has the possible values: 'A' and 'W'. This is confusing. For
> OCPP 1.6 an extra explanation is added.
>
> *Additional description:* 'Current' means only ChargingSchedules with ChargingRateUnit: 'A' allowed
>
> 'Power' means only ChargingSchedules with ChargingRateUnit: 'W' allowed

#### 9.4.3. ChargingScheduleMaxPeriods

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of periods that may be defined per ChargingSchedule. |

#### 9.4.4. ConnectorSwitch3to1PhaseSupported

| Required/optional | optional |
|---|---|
| **Accessibility** | R |
| **Type** | boolean |
| **Description** | If defined and true, this Charge Point support switching from 3 to 1 phase during a Transaction. |

#### 9.4.5. MaxChargingProfilesInstalled

| Required/optional | required |
|---|---|
| **Accessibility** | R |
| **Type** | integer |
| **Description** | Maximum number of Charging profiles installed at a time |

> **Errata v4.0, item 3.88: Missing definition for SupportedFileTransferProtocols**
>
> In [chapter 8](#8-firmware-and-diagnostics-file-transfer) there is a reference to a configuration key:
> SupportedFileTransferProtocols. This configuration key is not defined in chapter 9.
>
> New definition:
>
> **9.5 Firmware Management**
>
> **9.5.1 SupportedFileTransferProtocols**
>
> | Required/optional | optional |
> |---|---|
> | **Accessibility** | R |
> | **Type** | CSL |
> | **Description** | This configuration key tells the Central System which file transfer protocols are supported by the Charge Point. Allowed values: 'FTP', 'FTPS', 'HTTP' and 'HTTPS'. |

## Appendix A: New in OCPP 1.6

The following changes are made in OCPP 1.6 compared to OCPP 1.5 [OCPP1.5]:

- Smart Charging is added
- A binding to JSON over WebSocket as a transport protocol is added, reducing data usage and enabling OCPP communication
  through NAT routers, see: OCPP JSON Specification
- Extra statuses are added to the ChargePointStatus enumeration, giving the CPO and ultimately end-users more
  information about the current status of a Charge Point
- Structure of MeterValues.req is changed to eliminate use of XML Attributes, this is needed for support of JSON (no
  attribute support in JSON).
- Extra values are added to the Measurand enumeration, giving Charge Point manufacturers the possibility to send new
  information to a Central System, such as the State of Charge of an EV
- The TriggerMessage message is added, giving the Central System the possibility to request information from the Charge
  Point
- A new *Pending* member is added to the RegistrationStatus enumeration used in BootNotification.conf
- More and clearer configuration keys are added, making it clearer to the CPO how to configure the different business
  cases in a Charge Point
- The messages and configuration keys are split into profiles, making it easier to implement OCPP gradually or only in
  part
- Known ambiguities are removed (e.g. when to use UnlockConnector.req, how to respond to RemoteStart /Stop, Connector
  numbering)

### A.1. Updated/New Messages:

- BootNotification.req
  - Change IccId and Imsi to CiString[] to enforce maximum lengths.
- BootNotification.conf
  - heartbeatInterval to interval, interval now also used for other purposes than heartbeat, need to fix in spec
  - Added status Pending
- ChargePointErrorCode
  - Added enumvalues: `InternalError`, `LocalListConfict` and `UnderVoltage`
  - Renamed enum value `Mode3Error` to `EVCommunicationError`
- ChargePointStatus
  - Replaced enum value `Occupied` with the more detailed values: `Preparing`, `Charging`, `SuspendedEVSE`,
    `SuspendedEV` and `Finishing`
- ChargingRateUnitType
  - New
- ConfigurationStatus
  - Added enum `RebootRequired`
- ClearChargingProfile.req
  - New
- ClearChargingProfile.conf
  - New
- DiagnosticsStatus
  - Added enum `Uploading` and `Idle`
- FirmwareStatus
  - Added enum `Downloading`, `Installing` and `Idle`
- GetCompositeSchedule.req
  - New
- GetCompositeSchedule.conf
  - New
- Location
  - Added enum `Cable` and `EV`
- Measurand
  - Added enum `Current.Offered`, `Frequency`, `Power.Factor`, `Power.Offered`, `RPM` and `SoC`
- MeterValues.req
  - overhaul of complex data structures
  - Added 'phase' field
- ReadingContext
  - Added enum `Trigger` and `Other`
- RemoteStartTransaction.req
  - Added ChargingProfile optional
- SendLocalList.req
  - removed hash
- SendLocalList.conf
  - removed hash
- SetChargingProfile.req
  - New
- SetChargingProfile.conf
  - New
- StatusNotification.req
  - Overhaul of states
  - New error codes
  - Connector id 0 can only have status: Available, Unavailable and Faulted.
- StopTransaction.req
  - added explicit and required stop reason
- TriggerMessage.req
  - New
- TriggerMessage.conf
  - New
- UnlockConnector.conf
  - overhaul of UnlockStatus enum
- UnitOfMeasure
  - Added Fahrenheit, K, Percent, VA, kVA
  - Rename Volt to V, Amp to A

---

<!-- markdownlint-disable-next-line MD025 -->
# Open Charge Point Protocol JSON 1.6, OCPP-J 1.6 Specification

| Document Version      | 1.6        |
|-----------------------|------------|
| Document Status       | FINAL      |
| Document Release Date | 2015-10-08 |

Copyright © 2010 – 2015 Open Charge Alliance. All rights reserved.

This document is made available under the *Creative Commons Attribution-NoDerivatives 4.0 International Public License*
(<https://creativecommons.org/licenses/by-nd/4.0/legalcode>).

> **About this part and its errata notes.** This part is a Markdown copy of the *OCPP-J 1.6 Specification*
> (2015-10-08, `spec.d/ocpp-j-1.6-specification.pdf`). The OCPP-J 1.6 text is not changed. The corrections in the
> *OCPP 1.6-J Errata sheet v1.0 Release* (2019-12-04, `spec.d/ocpp-j-1.6-errata-sheet.pdf`) are shown as notes next
> to the text they correct. Each note starts with "OCPP-J Errata v1.0, item" and the item number in the errata sheet.
> Where a note applies, the errata text replaces or adds to the OCPP-J 1.6 text. Page numbers in the notes are the
> page numbers of the OCPP-J 1.6 PDF.
>
> The errata sheet also corrects the OCPP 1.6 JSON Schema files. With errata sheet v1.0, new JSON Schema files are
> released. Version information has been added to all the files: ID field. For this version they are marked with:
> `"urn:OCPP:1.6:2019:12"`. The schema notes are in [4.2.3. CallError](#423-callerror), after the note for item 3.6.
> The files in `spec.d/schemas/json` are the corrected files and carry this ID.

## Version History

| Version | Date       | Author                                                   | Description                                                                                                                    |
|---------|------------|----------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------|
| 1.6     | 2015-10-08 | Patrick Rademakers, Reinier Lamers, Robert de Leeuw      | Updated to 1.6 Asciidoc formatting, remove JSON schema for 1.5 Some clarification Added 1.5 json schema                         |

## 1. Introduction

### 1.1. Purpose of this document

The purpose of this document is to give the reader the information required to create a correct interoperable OCPP
[JSON](#16-references) implementation (OCPP-J). We will try to explain what is mandatory, what is considered good
practice and what one should not do, based on our own experience. Undoubtedly misunderstandings or ambiguities will
remain but by means of this document we aim to prevent them as much as possible.

### 1.2. Intended audience

This document is intended for developers looking to understand and/or implement OCPP JSON in a correct and
interoperable way. Rudimentary knowledge of implementing web services on a server or embedded device is assumed.

### 1.3. OCPP-S and OCPP-J

With the introduction of OCPP 1.6, there are two different flavours of OCPP; next to the SOAP based implementations,
there is the possibility to use the much more compact JSON alternative. To avoid confusion in communication on the type
of implementation we recommend using the distinct suffixes -J and -S to indicate JSON or SOAP. In generic terms this
would be OCPP-J for JSON and OCPP-S for SOAP. Version specific terminology would be OCPP1.6J or OCPP1.2S. If no suffix
is specified for OCPP 1.2 or 1.5 then a SOAP implementation must be assumed. As of release 1.6 this can no longer be
implicit and should always be made clear. If a system supports both the JSON and SOAP variant it is considered good
practice to label this OCPP1.6JS instead of just OCPP1.6.

This document describes OCPP-J, for OCPP-S see: [[OCPP_IMP_S]](#16-references)

### 1.4. Conventions

The key words “MUST”, “MUST NOT”, “REQUIRED”, “SHALL”, “SHALL NOT”, “SHOULD”, “SHOULD NOT”, “RECOMMENDED”, “MAY”, and
“OPTIONAL” in this document are to be interpreted as described in [[RFC2119]](#16-references).

### 1.5. Definitions & Abbreviations

| **IANA**   | **Internet Assigned Numbers Authority ([www.iana.org](http://www.iana.org)).**                                                                                                            |
|------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **OCPP-J** | OCPP communication over WebSocket using JSON. Specific OCPP versions should be indicated with the J extension. OCPP1.5J means we are talking about a JSON/WebSocket implementation of 1.5. |
| **OCPP-S** | OCPP communication over SOAP and HTTP(S). As of version 1.6 this should explicitly mentioned. Older versions are assumed to be S unless clearly specified otherwise, e.g. OCPP1.5 is the same as OCPP1.5S |
| **RPC**    | Remote procedure call                                                                                                                                                                       |
| **WAMP**   | WAMP is an open WebSocket subprotocol that provides messaging patterns to handle asynchronous data.                                                                                         |

### 1.6. References

| **[JSON]**        | **<http://www.json.org/>**                                                                                       |
|-------------------|------------------------------------------------------------------------------------------------------------------|
| **[OCPP_IMP_S]**  | OCPP SOAP implementation specification                                                                           |
| **[RFC2119]**     | “Key words for use in RFCs to Indicate Requirement Levels”. S. Bradner. March 1997. *<http://www.ietf.org/rfc/rfc2119.txt>* |
| **[RFC2616]**     | “Hypertext Transfer Protocol — HTTP/1.1”. <http://tools.ietf.org/html/rfc2616>                                   |
| **[RFC2617]**     | “HTTP Authentication: Basic and Digest Access Authentication”. <http://tools.ietf.org/html/rfc2617>              |
| **[RFC3629]**     | “UTF-8, a transformation format of ISO 10646”. <http://tools.ietf.org/html/rfc3629>                              |
| **[RFC3986]**     | “Uniform Resource Identifier (URI): Generic Syntax”. <http://tools.ietf.org/html/rfc3986>                        |
| **[RFC5246]**     | “The Transport Layer Security (TLS) Protocol; Version 1.2”. <http://tools.ietf.org/html/rfc5246>                 |
| **[RFC6455]**     | “The WebSocket Protocol”. <http://tools.ietf.org/html/rfc6455>                                                   |
| **[WAMP]**        | <http://wamp.ws/>                                                                                                |
| **[WIKIWS]**      | <http://en.wikipedia.org/wiki/WebSocket>                                                                         |
| **[WS]**          | <http://www.websocket.org/>                                                                                      |

> **OCPP-J Errata v1.0, item 3.6: Page 11, par 4.2: No reference to the JSON Schemas**
>
> The OCPP-J Spec has no reference to the JSON Schemas and schema version.
>
> Additional reference in 1.6 references on page 3:
>
> | **[JSON_SCHEMA]** | <http://json-schema.org/> |
> |---|---|
>
> The additional text for this item is in [4.2.3. CallError](#423-callerror).

## 2. Benefits & Issues

The WebSocket protocol is defined in [[RFC6455]](#16-references). Working implementations of earlier draft WebSocket
specifications exist, but OCPP-J implementations SHOULD use the protocol described in [[RFC6455]](#16-references).

Be aware that WebSocket defines its own message structure on top of TCP. Data sent over a websocket, on a TCP level, is
wrapped in a WebSocket frame with a header. When using a framework this is completely transparent. When working for an
embedded system however, WebSocket libraries may not be available and then one has to frame messages correctly
according to [[RFC6455]](#16-references) him/herself.

## 3. Connection

For the connection between a Charge Point and a Central System using OCPP-J, the Central System acts as a WebSocket
server and the Charge Point acts as a WebSocket client.

### 3.1. Client request

To set up a connection, the Charge Point initiates a WebSocket connection as described in
[[RFC6455]](#16-references) section 4, "Opening Handshake".

OCPP-J imposes extra constraints on the URL and the WebSocket subprotocol, detailed in the following two sections 4.1.1
and 4.1.2.

#### 3.1.1. The connection URL

To initiate a WebSocket connection, the Charge Point needs a URL ([[RFC3986]](#16-references)) to connect to. This URL
is henceforth called the "connection URL". This connection URL is specific to a charge point. The charge point’s
connection URL contains the charge point identity so that the Central System knows which charge point a WebSocket
connection belongs to.

A Central System supporting OCPP-J MUST provide at least one OCPP-J endpoint URL, from which the Charge Point SHOULD
derive its connection URL. This OCPP-J endpoint URL can be any URL with a "ws" or "wss" scheme. How the Charge Point
obtains an OCPP-J endpoint URL is outside of the scope of this document.

To derive its connection URL, the Charge Point modifies the OCPP-J endpoint URL by appending to the path first a '/'
(U+002F SOLIDUS) and then a string uniquely identifying the Charge Point. This uniquely identifying string has to be
percent-encoded as necessary as described in [[RFC3986]](#16-references).

Example 1: for a charge point with identity “CP001” connecting to a Central System with OCPP-J endpoint URL
"ws://centralsystem.example.com/ocpp" this would give the following connection URL:

*ws://centralsystem.example.com/ocpp/CP001*

Example 2: for a charge point with identity “RDAM 123” connecting to a Central System with OCPP-J endpoint URL
"wss://centralsystem.example.com/ocppj" this would give the following URL:

*wss://centralsystem.example.com/ocppj/RDAM%20123*

#### 3.1.2. OCPP version

The exact OCPP version MUST be specified in the Sec-Websocket-Protocol field. This SHOULD be one of the following
values:

Table 1: OCPP Versions

| OCPP version | WebSocket subprotocol name |
|--------------|----------------------------|
| **1.2**      | ocpp1.2                    |
| **1.5**      | ocpp1.5                    |
| **1.6**      | ocpp1.6                    |
| **2.0**      | ocpp2.0                    |

The ones for OCPP 1.2, 1.5 and 2.0 are official WebSocket subprotocol name values. They are registered as such with
IANA.

Note that OCPP 1.2 and 1.5 are in the list. Since the JSON over WebSocket solution is independent of the actual message
content the solution can be used for older OCPP versions as well. Please keep in mind that in these cases the
implementation should preferably also maintain support for the SOAP based solution to be interoperable.

It is considered good practice to include the OCPP version as part of the OCPP-J endpoint URL string. If you run a web
service that can handle multiple protocol versions on the same OCPP-J endpoint URL this is not necessary of course.

#### 3.1.3. Example of an opening HTTP request

The following is an example of an opening HTTP request of an OCPP-J connection handshake:

<pre>
<b>GET</b> /webServices/ocpp/CP3211 <b>HTTP/1.1</b>
<b>Host:</b> some.server.com:33033
<b>Upgrade: websocket</b>
<b>Connection: Upgrade</b>
<b>Sec-WebSocket-Key:</b> x3JJHMbDL1EzLkh9GBhXDw==
<b>Sec-WebSocket-Protocol:</b> ocpp1.6, ocpp1.5
<b>Sec-WebSocket-Version: 13</b>
</pre>

The bold parts are found as such in every WebSocket handshake request, the other parts are specific to this example.

In this example, the Central System’s OCPP-J endpoint URL is "ws://some.server.com:33033/webServices/ocpp". The Charge
Point’s unique identifier is "CP3211", so the path to request becomes "webServices/ocpp/CP3211".

With the Sec-WebSocket-Protocol header, the Charge Point indicates here that it can use OCPP1.6J and OCPP1.5J, with a
preference for the former.

The other headers in this example are part of the HTTP and WebSocket protocols and are not relevant to those
implementing OCPP-J on top of third-party WebSocket libraries. The roles of these headers are explained in
[[RFC2616]](#16-references) and [[RFC6455]](#16-references).

### 3.2. Server response

Upon receiving the Charge Point’s request, the Central System has to finish the handshake with a response as described
in [[RFC6455]](#16-references).

The following OCPP-J-specific conditions apply:

- If the Central System does not recognize the charge point identifier in the URL path, it SHOULD send an HTTP response
  with status 404 and abort the WebSocket connection as described in [[RFC6455]](#16-references).
- If the Central System does not agree to using one of the subprotocols offered by the client, it MUST complete the
  WebSocket handshake with a response without a Sec-WebSocket-Protocol header and then immediately close the WebSocket
  connection.

> **OCPP-J Errata v1.0, item 3.3: Page 8, section: 3.2: Missing Charge Point should retry after having received HTTP
> 404.**
>
> When a Charge Point tries to connect the a Central System, the Central System, when it does not know the Charge Point
> might reject the connection by responding with HTTP 404 as defined in Section 3.2.
>
> The Charge Point is then expected to retry the connection every X times, same as with the BootNotification, but this
> is not specified.
>
> Addition text for the first bullet in Section 3.2
>
> | Additional text |
> |---|
> | The Charge Point SHALL retry with an appropriate back-off mechanism to prevent overloading the Central System. |

So if the Central System accepts the above example request and agrees to using OCPP 1.6J with the Charge Point, the
Central System’s response will look as follows:

<pre>
<b>HTTP/1.1 101 Switching Protocols</b>
<b>Upgrade: websocket</b>
<b>Connection: Upgrade</b>
<b>Sec-WebSocket-Accept:</b> s3pPLMBiTxaQ9kYGzzhZRbK+xOo=
<b>Sec-WebSocket-Protocol:</b> ocpp1.6
</pre>

The bold parts are found as such in every WebSocket handshake response, the other parts are specific to this example.

The roleof the Sec-WebSocket-Accept header is explained in [[RFC6455]](#16-references).

The Sec-WebSocket-Protocol header indicates that the server will be using OCPP1.6J on this connection.

> **OCPP-J Errata v1.0, item 3.2: No definition of: 'failure to process the message'**
>
> The OCPP 1.6 spec points to the OCPP-J spec for a definition on how a JSON implementation should respond to a request
> to indicate: 'failure to process message', but there was no definition of: 'failure to process the message' in the
> OCPP-J spec.
>
> To following text should be added to: Page 9, par 3.2:
>
> "For a definition on how a server SHALL report a 'failure to process the message', see: CallError"
>
> The text for page 13, par 4.2.3 is in [4.2.3. CallError](#423-callerror).

### 3.3. More information

For those doing their own implementation of the WebSocket handshake, [[WS]](#16-references) and
[[WIKIWS]](#16-references) give more information on the WebSocket protocol.

## 4. RPC framework

### 4.1. Introduction

A websocket is a full-duplex connection, simply put a pipe where data goes in and data can come out and without a clear
relation between in and out. The WebSocket protocol by itself provides no way to relate messages as requests and
responses. To encode these request/response relations we need a small protocol on top of WebSocket. This problem occurs
in more use cases of WebSocket so there are existing schemes to solve it. The most widely-used is WAMP (see
[[WAMP]](#16-references)) but with the current version of that framework handling RPCs symmetrically is not WAMP
compliant. Since the required framework is very simple we decided to define our own framework, inspired by WAMP,
leaving out what we do not need and adding what we find missing.

Basically what we need is very simple: we need to send a message (CALL) and receive a reply (CALLRESULT) or an
explanation why the message could not be handled properly (CALLERROR). For possible future compatibility we will keep
the numbering of these message in sync with WAMP. Our actual OCPP message will be put into a wrapper that at least
contains the type of message, a unique message ID and the payload, the OCPP message itself.

#### 4.1.1. Synchronicity

A Charge Point or Central System SHOULD NOT send a CALL message to the other party unless all the CALL messages it sent
before have been responded to or have timed out. A CALL message has been responded to when a CALLERROR or CALLRESULT
message has been received with the message ID of the CALL message.

> **OCPP-J Errata v1.0, item 3.4: Page 10, section: 4.1.1: Synchronicity explanation can be improved**
>
> Not clear to all implementers that the Central System does not have to wait for a response from Charging Station 1
> when sending something to Charging Station 2.
>
> The following is to be added at the end of the first paragraph
>
> | Additional text | This does not mean that the Central System cannot send a message to another Charge Point, while waiting for a response of a first Charge Point, this rule is per OCPP-J connection. |
> |---|---|

A CALL message has timed out when:

- it has not been responded to, and
- an implementation-dependent timeout interval has elapsed since the message was sent.

Implementations are free to choose this timeout interval. It is RECOMMENDED that they take into account the kind of
network used to communicate with the other party. Mobile networks typically have much longer worst-case round-trip
times than fixed lines.

> **NOTE**
>
> The above requirements do not rule out that a Charge Point or Central System will receive a CALL message from the
> other party while it is waiting for a CALLERROR or CALLRESULT. Such a situation is difficult to prevent because CALL
> messages from both sides can always cross each other.

#### 4.1.2. Character encoding

The whole message consisting of wrapper and payload MUST be valid JSON encoded with the UTF-8 (see
[[RFC3629]](#16-references)) character encoding.

Note that all valid US-ASCII text is also valid UTF-8, so if a system sends only US-ASCII text, all messages it sends
comply with the UTF-8 requirement. A Charge Point or Central System SHOULD only use characters not in US-ASCII for
sending natural-language text. An example of such natural-language text is the text in the LocalizedText type in OCPP
2.0.

#### 4.1.3. The message type

To identify the type of message one of the following Message Type Numbers MUST be used.

Table 2: Message types

| MessageType | MessageTypeNumber | Direction        |
|-------------|-------------------|------------------|
| CALL        | 2                 | Client-to-Server |
| CALLRESULT  | 3                 | Server-to-Client |
| CALLERROR   | 4                 | Server-to-Client |

> **OCPP-J Errata v1.0, item 3.5: Page 10, par 4.1.3: 'Client-to-Server' and 'Server-to-Client' is confusing.**
>
> The table on page 9 contains a definition of the 3 different types of messages in the OCPP RPC framework. But the
> direction is confusing. With WebSockets, on the WebSocket level, the Central System is always the Server.
>
> | Old text | New text |
> |---|---|
> | Direction | Description |
> | Client-to-Server | Request message |
> | Server-to-Client (CALLRESULT) | Response message |
> | Server-to-Client (CALLERROR) | Error response to a request message |

When a server receives a message with a Message Type Number not in this list, it SHALL ignore the message payload. Each
message type may have additional required fields.

#### 4.1.4. The message ID

The message ID serves to identify a request. A message ID for a CALL message MUST be different from all message IDs
previously used by the same sender for CALL messages on the same WebSocket connection. A message ID for a CALLRESULT or
CALLERROR message MUST be equal to that of the CALL message that the CALLRESULT or CALLERROR message is a response to.

Table 3: Unique Message ID

| Name      | Datatype | Restrictions                                   |
|-----------|----------|------------------------------------------------|
| messageId | string   | Maximum of 36 characters, to allow for GUIDs   |

### 4.2. Message structures for different message types

> **NOTE**
>
> You may find the charge point identity missing in the following paragraphs. The identity is exchanged during the
> WebSocket connection handshake and is a property of the connection. Every message is sent by or directed at this
> identity. There is therefore no need to repeat it in each message.

#### 4.2.1. Call

A Call always consists of 4 elements: The standard elements MessageTypeId and UniqueId, a specific Action that is
required on the other side and a payload, the arguments to the Action. The syntax of a call looks like this:

*[&lt;MessageTypeId&gt;, "&lt;UniqueId&gt;", "&lt;Action&gt;", {&lt;Payload&gt;}]*

Table 4: Call Fields

| Field    | Meaning                                                                                                                                                                                                                                                                                                                                 |
|----------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| UniqueId | this is a unique identifier that will be used to match request and result.                                                                                                                                                                                                                                                              |
| Action   | the name of the remote procedure or action. This will be a case-sensitive string containing the same value as the Action-field in SOAP-based messages, without the preceding slash.                                                                                                                                                    |
| Payload  | Payload is a JSON object containing the arguments relevant to the Action. If there is no payload JSON allows for two different notations: null or and empty object \\{}. Although it seems trivial we consider it good practice to only use the empty object statement. Null usually represents something undefined, which is not the same as empty, and also \\{} is shorter. |

For example, a BootNotification request could look like this:

```json
[2,
  "19223201",
  "BootNotification",
  {"chargePointVendor": "VendorX", "chargePointModel": "SingleSocketCharger"}
]
```

#### 4.2.2. CallResult

If the call can be handled correctly the result will be a regular CallResult. Error situations that are covered by the
definition of the OCPP response definition are not considered errors in this context. They are regular results and as
such will be treated as a normal CallResult, even if the result is undesirable for the recipient.

A CallResult always consists of 3 elements: The standard elements MessageTypeId and UniqueId and a payload, containing
the response to the Action in the original Call. The syntax of a call looks like this:

*[&lt;MessageTypeId&gt;, "&lt;UniqueId&gt;", {&lt;Payload&gt;}]*

Table 5: CallResult Fields

| Field    | Meaning                                                                                                                                                                                                                                                                                                                               |
|----------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| UniqueId | This must be the exact same ID that is in the call request so that the recipient can match request and result.                                                                                                                                                                                                                       |
| Payload  | Payload is a JSON object containing the results of the executed Action. If there is no payload JSON allows for two different notations: null or and empty object \\{}. Although it seems trivial we consider it good practice to only use the empty object statement. Null usually represents something undefined, which is not the same as empty, and also \\{} is shorter. |

For example, a BootNotification response could look like this:

```json
[3,
  "19223201",
  {"status":"Accepted", "currentTime":"2013-02-01T20:53:32.486Z", "heartbeatInterval":300}
]
```

#### 4.2.3. CallError

We only use CallError in two situations:

1. An error occurred during the transport of the message. This can be a network issue, an availability of service
   issue, etc.
2. The call is received but the content of the call does not meet the requirements for a proper message. This could be
   missing mandatory fields, an existing call with the same unique identifier is being handled already, unique
   identifier too long, etc.

A CallError always consists of 5 elements: The standard elements MessageTypeId and UniqueId, an errorCode string, an
errorDescription string and an errorDetails object. The syntax of a call looks like this:

*[&lt;MessageTypeId&gt;, "&lt;UniqueId&gt;", "&lt;errorCode&gt;", "&lt;errorDescription&gt;", {&lt;errorDetails&gt;}]*

Table 6: CallError Fields

| Field            | Meaning                                                                                                                  |
|------------------|--------------------------------------------------------------------------------------------------------------------------|
| UniqueId         | This must be the exact same id that is in the call request so that the recipient can match request and result.          |
| ErrorCode        | This field must contain a string from the ErrorCode table below.                                                         |
| ErrorDescription | Should be filled in if possible, otherwise a clear empty string “”.                                                      |
| ErrorDetails     | This JSON object describes error details in an undefined way. If there are no error details you MUST fill in an empty object \\{}. |

Table 7: Valid Error Codes

| Error Code                   | Description                                                                                                                         |
|------------------------------|-------------------------------------------------------------------------------------------------------------------------------------|
| NotImplemented               | Requested Action is not known by receiver                                                                                           |
| NotSupported                 | Requested Action is recognized but not supported by the receiver                                                                    |
| InternalError                | An internal error occurred and the receiver was not able to process the requested Action successfully                              |
| ProtocolError                | Payload for Action is incomplete                                                                                                    |
| SecurityError                | During the processing of Action a security issue occurred preventing receiver from completing the Action successfully              |
| FormationViolation           | Payload for Action is syntactically incorrect or not conform the PDU structure for Action                                           |
| PropertyConstraintViolation  | Payload is syntactically correct but at least one field contains an invalid value                                                   |
| OccurenceConstraintViolation | Payload for Action is syntactically correct but at least one of the fields violates occurence constraints                           |
| TypeConstraintViolation      | Payload for Action is syntactically correct but at least one of the fields violates data type constraints (e.g. “somestring”: 12) |
| GenericError                 | Any other error not covered by the previous ones                                                                                    |

> **OCPP-J Errata v1.0, item 3.2: No definition of: 'failure to process the message'**
>
> To following text should be added to: Page 13, par 4.2.3:
>
> "When a server needs to report a 'failure to process the message', the server SHALL use a Message Type: CallError
> (MessageTypeNumber = 4)."

> **OCPP-J Errata v1.0, item 3.7: Page 14, section: 4.2.3: No example of CallError**
>
> There is no example of a CallError in the document, the following is an example.
>
> ```json
> [4,
>   "162376037",
>   "NotSupported",
>   "SendLocalList.req not implemented",
>   {}
> ]
> ```

> **OCPP-J Errata v1.0, item 5.1: Page 14, par 4.2.3: CallError: Typo in enum**
>
> This is a known issue that will not be fixed.
>
> Typo in enum: OccurenceConstraintViolation
>
> | Old text | New text |
> |---|---|
> | OccurenceConstraintViolation | OccurrenceConstraintViolation |
>
> Do not fix, this is a message level change, might break implementations
>
> Note: In the next version of OCPP we will add the correct spelling and make the incorrect (typo) value deprecated.

> **OCPP-J Errata v1.0, item 5.2: Page 14, par 4.2.3. CallError: incorrect name in enum: FormationViolation**
>
> This is a known issue that will not be fixed.
>
> Incorrect name in enum: FormationViolation
>
> | Old text | New text |
> |---|---|
> | FormationViolation | FormatViolation |
>
> Do not fix, this is a message level change, might break implementations
>
> Note: In the next version of OCPP we will add the correct spelling and make the incorrect (typo) value deprecated.

> **OCPP-J Errata v1.0, item 3.6: Page 11, par 4.2: No reference to the JSON Schemas**
>
> Additional text:
>
> **4.2.4 Schemas** Together with this document, there are also JSON Schema files provided. These schemas can be used
> for validation of OCPP-J messages.
>
> The OCPP-J 1.6 Schema files are [JSON_SCHEMA] draft-04 schemas.
>
> The reference [JSON_SCHEMA] is added to [1.6. References](#16-references).

> **OCPP-J Errata v1.0, item 2.1: MeterValues.json and StopTransaction.json incorrect spelling of Celsius**
>
> The OCPP 1.6 JSON schema message definitions set, as originally published, contains a typo that renders it
> inconsistent with both the written OCPP 1.6 specification and the SOAP/XML Schema/WSDLs schema definitions.
>
> In the MeterValues and StopTransaction message structure (in MeterValues.json and StopTransaction.json), the
> definition of Celsius as a unit has been misspelled as: "Celcius".
>
> We advise implementers of an OCPP 1.6 JSON Central System to add the correct spelling (Celsius) to the enumeration.
> This way your implementation will support both the correct and the incorrect spellings. Somebody implementing a OCPP
> 1.6 JSON Charge Point, and using the object generated by the WSDL files to serialize JSON might send the correct
> spelling to a Central System.
>
> We advise the implementers of OCPP 1.6 JSON Charge Points to correct the spelling mistake.
>
> This issue will not be fixed in future schema files, Central Systems need to support both, and adding both in the
> Schema could be confusing for Charge Point implementers.

> **OCPP-J Errata v1.0, item 2.2: SendLocalList.json schema file incorrect**
>
> The OCPP 1.6 JSON schema file for SendLocalList is incorrect, as it is not a valid JSON Schema draft-04.
>
> The part that defines the "idTagInfo" is incorrect: "expiryDate" and "parentIdTag" should have been part of the
> properties.
>
> Incorrect
>
> ```json
> "idTagInfo": {
>     "type": "object",
>     "expiryDate": {
>         "type": "string",
>         "format": "date-time"
>     },
>     "parentIdTag": {
>         "type": "string",
>         "maxLength": 20
>     },
>     "properties": {
>         "status": {
>             "type": "string",
>             "enum": [
>                 "Accepted",
>                 "Blocked",
>                 "Expired",
>                 "Invalid",
>                 "ConcurrentTx"
>             ]
>         }
>     },
>     "required": [
>         "status"
>     ]
> }
> ```
>
> Corrected
>
> ```json
> "idTagInfo": {
>     "type": "object",
>     "properties": {
>         "expiryDate": {
>             "type": "string",
>             "format": "date-time"
>         },
>         "parentIdTag": {
>             "type": "string",
>             "maxLength": 20
>         },
>         "status": {
>             "type": "string",
>             "enum": [
>                 "Accepted",
>                 "Blocked",
>                 "Expired",
>                 "Invalid",
>                 "ConcurrentTx"
>             ]
>         }
>     },
>     "required": [
>         "status"
>     ]
> }
> ```
>
> A newer JSON Schema will be provided. When using JSON Schemas, this newer schema SHALL be used, the older version
> cannot be parsed by (most) JSON schema tools.

> **OCPP-J Errata v1.0, item 2.3: BootNotificationResponse.json schema file incorrect**
>
> The OCPP 1.6 JSON schema file for BootNotificationResponse contains an error. The field "interval" is defined as a
> 'number', but should have been: 'integer'
>
> The WSDL files for OCPP-S is correct.
>
> Incorrect
>
> ```json
> {
>     "$schema": "http://json-schema.org/draft-04/schema#",
>     "title": "BootNotificationResponse",
>     "type": "object",
>     "properties": {
>         "status": {
>             "type": "string",
>             "enum": [
>                 "Accepted",
>                 "Pending",
>                 "Rejected"
>             ]
>         },
>         "currentTime": {
>             "type": "string",
>             "format": "date-time"
>         },
>         "interval": {
>             "type": "number"
>         }
>     },
>     "additionalProperties": false,
>     "required": [
>         "status",
>         "currentTime",
>         "interval"
>     ]
> }
> ```
>
> Corrected
>
> ```json
> {
>     "$schema": "http://json-schema.org/draft-04/schema#",
>     "title": "BootNotificationResponse",
>     "type": "object",
>     "properties": {
>         "status": {
>             "type": "string",
>             "enum": [
>                 "Accepted",
>                 "Pending",
>                 "Rejected"
>             ]
>         },
>         "currentTime": {
>             "type": "string",
>             "format": "date-time"
>         },
>         "interval": {
>             "type": "integer"
>         }
>     },
>     "additionalProperties": false,
>     "required": [
>         "status",
>         "currentTime",
>         "interval"
>     ]
> }
> ```

> **OCPP-J Errata v1.0, item 2.4: UpdateFirmware.json schema file incorrect**
>
> The OCPP 1.6 JSON schema file for UpdateFirmware contains 2 errors. The fields "retries" and "retryInterval" are
> defined as a 'number', but should have been: 'integer'
>
> The WSDL files for OCPP-S is correct.
>
> Incorrect
>
> ```json
> {
>     "$schema": "http://json-schema.org/draft-04/schema#",
>     "title": "UpdateFirmwareRequest",
>     "type": "object",
>     "properties": {
>         "location": {
>             "type": "string",
>             "format": "uri"
>         },
>         "retries": {
>             "type": "number"
>         },
>         "retrieveDate": {
>             "type": "string",
>             "format": "date-time"
>         },
>         "retryInterval": {
>             "type": "number"
>         }
>     },
>     "additionalProperties": false,
>     "required": [
>         "location",
>         "retrieveDate"
>     ]
> }
> ```
>
> Corrected
>
> ```json
> {
>     "$schema": "http://json-schema.org/draft-04/schema#",
>     "title": "UpdateFirmwareRequest",
>     "type": "object",
>     "properties": {
>         "location": {
>             "type": "string",
>             "format": "uri"
>         },
>         "retries": {
>             "type": "integer"
>         },
>         "retrieveDate": {
>             "type": "string",
>             "format": "date-time"
>         },
>         "retryInterval": {
>             "type": "integer"
>         }
>     },
>     "additionalProperties": false,
>     "required": [
>         "location",
>         "retrieveDate"
>     ]
> }
> ```

> **OCPP-J Errata v1.0, item 2.5: StopTransaction.json "reason" incorrectly required**
>
> The OCPP 1.6 JSON schema message definitions set, as originally published, contain an error that renders it
> inconsistent with both the written OCPP 1.6 specification and the SOAP/XML Schema/WSDLs schema definitions. In the
> StopTransactionRequest message structure (StopTransaction.json), the “reason” element is incorrectly marked as being
> “required”, whereas the human-readable protocol specification document and the SOAP WSDL service definition file both
> explicitly define it to be “optional”, with an explicitly defined implied default value (“Local”), as stated in
> Sections 4.10 (p46) and 6.49 (p82) of the OCPP 1.6 Specification.
>
> We advise implementers of an OCPP 1.6 JSON to remove the "reason" field from the list of required fields at the
> bottom of the file, or download the correct set of JSON schema from the OCA website.
>
> To the best understanding of the TWG, the only case where any existing OCPP 1.6 implementation would be impacted by
> this correction is when a Central System implementation currently enforces the “required” status of “reason” in
> received JSON StopTransaction requests, and is controlling a network containing Charge Points that are using OCPP 1.6
> JSON, but omitting the StopTransaction “reason”, as is allowed by the specification.

> **OCPP-J Errata v1.0, item 3.1: JSON Schema files do allow for extra fields within inner objects.**
>
> It is not allowed to add extra fields/values to OCPP messages, this could cause interoperability issues in the field.
>
> The WSDL files are correct, the original JSON Schema files allow extra fields on inner objects and extra values on
> enums, which was not intended.
>
> Most of the JSON Schema files have been updated to fix this. The line: `"additionalProperties": false` has been added
> to the definition of all object and enum definitions.

## 5. Connection

### 5.1. Compression

Since JSON is very compact we recommend not to use compression in any other form than allowed as part of the WebSocket
[[RFC6455]](#16-references) specification. Otherwise it may compromise interoperability.

### 5.2. Data integrity

For data integrity we rely on the underlying TCP/IP transport layer mechanisms.

### 5.3. WebSocket Ping in relation to OCPP Heartbeat

The WebsSocket specification defines Ping and Pong frames that are used to check if the remote endpoint is still
responsive. In practice this mechanism is also used to prevent the network operator from quietly closing the
underlying network connection after a certain period of inactivity. This websocket feature can be used as a substitute
for most of the OCPP Heartbeat messages, but cannot replace all of its functionality.

An important aspect of the Heartbeat response is time synchronisation. The Ping and Pong frames cannot be used for this
so at least one original Heartbeat message a day is recommended to ensure a correct clock setting on the Charge Point.

### 5.4. Reconnecting

When reconnecting a charge point should not send a BootNotification unless one or more of the elements in the
BootNotification have changed since the last connection. For the previous SOAP based solutions this was considered good
practice but when using WebsSocket the server can already make the match between the identity and a communciation
channel at the moment the connection is established. There is no need for an additional message.

### 5.5. Network node hierarchy

The physical network topology is not influenced by a choice for JSON or SOAP. In case of JSON however the issues with
Network Address Translation (NAT) have been resolved by letting the Charge Point open a TCP connection to the Central
System and keeping this connection open for communication initiated by the Central System. It is therefore no longer
necessary to have a smart device capable of interpreting and redirecting SOAP calls in between the Central System and
the Charge Point.

> **OCPP-J Errata v1.0, item 3.8: Page 15, section: 5: Explanation how to respond to message before Charge Point is
> accepted.**
>
> There is no explanation for how a Central System should respond to any CALL message from the Charge Point (other then
> BootNotification.req) before being accepted by the Central System.
>
> | Additional section | **5.6 Charge Point CALL message before accepted** When a Central System receives CALL messages (other then BootNotification) from a Charge Point before the Charge Point is accepted, the Central System is RECOMMENDED to respond with and RPC CallError: SecurityError. |
> |---|---|

## 6. Security

Two approaches exist for security with OCPP-J. Either one can rely on network-level security, or one uses OCPP-J over
TLS. Both approaches are described below.

It is important that at all times, one of these approaches is used. Practically, this means that a Central System
SHOULD NOT listen for incoming unencrypted OCPP-J connections from the internet.

### 6.1. Network-level security

For security one MAY rely on the security at a network level. This has historically been done with OCPP-S, and on
networks that are set up appropriately one can also use OCPP-J without additional encryption or authentication
measures.

### 6.2. OCPP-J over TLS

Sometimes however a secured network is not available between Charge Point and Central System. In that case one can use
OCPP-J over TLS. This section explains how this is done.

The security needed for OCPP communication actually consists of two separate features: encryption and charge point
authentication.

Encryption means that the OCPP messages are encrypted so no unauthorized third party can see the messages exchanged.

Charge point authentication means that Central System can verify the identity of a charge point, so that no
unauthorized third party can pretend to be a charge point and send malicious messages to a central system.

#### 6.2.1. Encryption

The industry standard for encryption on the internet is Transport Layer Security (TLS) [[RFC5246]](#16-references).
Therefore OCPP is also adopting protocol for encrypting the connection between Central System and Charge Point. TLS
with WebSocket is widely supported by libraries and for clients should be hardly more difficult than using unencrypted
WebSocket.

When using TLS, the central system MAY also provide a signed certificate that a charge point can use to verify the
central system’s identity.

As some Charge Point implementations are using embedded systems with limited computing resources, we impose an
additional restriction on the TLS configuration on the server side:

- The TLS certificate SHALL be an RSA certificate with a size no greater than 2048 bytes

#### 6.2.2. Charge point authentication

For authentication, OCPP-J over TLS uses the HTTP Basic authentication scheme ([[RFC2617]](#16-references)). The
relatively simple HTTP Basic authentication can be used because the connection is already TLS-encrypted, so there is no
need to encrypt the credentials a second time.

When using HTTP Basic authentication, the client, i.e. the Charge Point, has to provide a username and password with
its request. The username is equal to the charge point identity, which is the identifying string of the charge point as
it uses it in the OCPP-J connection URL. The password is a 20-byte key that is stored on the charge point.

**Example**

If we have a charge point with:

- charge point identity "AL1000"
- authorization key `0001020304050607FFFFFFFFFFFFFFFFFFFFFFFF`

the HTTP authorization header should be:

`Authorization: Basic QUwxMDAwOgABAgMEBQYH////////////////`

**A note on encryption**

The authentication mechanism via HTTP Basic Authentication is meant to be used on TLS-encrypted connections. Using this
mechanism on an unencrypted connection means that anyone who can see the network traffic between Charge Point and
Central System can see the charge point credentials, and can thus impersonate the Charge Point.

**Setting the charge point’s credentials**

For this charge point authentication scheme, the charge point needs to have an authentication key. This authentication
key has to be transferred onto the charge point in some way. What is a good way depends on the business model of the
charge point manufacturer and central system operator.

**Setting during or before installation**

The desired, secure situation is that every charge point has its own, unique authorization key. If an authorization key
is not unique, an attacker who discovers the authorization key of a single charge point can impersonate many or even
all charge points in an operator’s Central System.

The simplest way to achieve this is to install the authorization key on the charge point during manufacture or
installation. In these cases, the key will be securely communicated between the central system operator and installer
or manufacturer by communication channels outside of OCPP. This scenario is secure because the key is not sent over the
channel it is meant to secure, so an attacker eavesdropping the connection between Charge Point and Central System
cannot impersonate the Charge Point.

**Setting the key over OCPP**

If the processes of manufacturing, sale and installation of a charge point are not under the central system operator’s
control, there is no way to put a unique key on each individual charge point and also make sure the central system
operator knows these keys and the charge points they belong to. For such scenarios, it is desirable for all charge
points of a series to have the same "master" key when they leave the factory and are installed, or to have keys that
are derived from the charge point identity by the same algorithm. Still the Central System operator will want to keep
adversaries from impersonating all charge points of a series if the master key is leaked. For this use case, there is a
possibility for the Central System to send a unique key to the charge point via OCPP after charge point installation.

To set a charge point’s authorization key via OCPP, the Central System SHALL send the Charge Point a
ChangeConfiguration.req message with the key AuthorizationKey and as the value a 40-character hexadecimal
representation of the 20-byte authorization key. If the Charge Point responds to this ChangeConfiguration.req with a
ChangeConfiguration.conf with status Accepted, the Central System SHALL assume that the authorization key change was
successful, and no longer accept the credentials previously used by the charge point. If the Charge Point responds to
the ChangeConfiguration.req with a ChangeConfiguration.conf with status Rejected or NotSupported, the Central System
SHALL keep accepting the old credentials. While the Central System SHALL still accept an OCPP-J connection from the
Charge Point in this case, it MAY treat the Charge Point’s OCPP messages differently, e.g. by not accepting the Charge
Point’s boot notifications.

```mermaid
sequenceDiagram
    title Onboarding a charge point, setting a new authorization key
    participant CP as Charge Point
    participant CS as Central System

    Note over CP,CS: Charge Point opens WebSocket connection with old key
    CP->>CS: HTTP GET .../#lt;charge box identity#gt;, authorization: #lt;old key#gt;
    CS-->>CP: HTTP 101 Upgrade

    Note over CP,CS: Charge Point sends Boot Notification, Central System marks Charge Point Pending
    CP->>CS: BootNotification.req
    CS-->>CP: BootNotification.conf(registrationStatus = Pending)

    Note over CP,CS: The Central System sets the authorization key
    CS->>CP: ChangeConfiguration.req("AuthorizationKey", #lt;new key#gt;)
    CP-->>CS: ChangeConfiguration.conf(Accepted)

    Note over CP,CS: Central System closes connection to force Charge Point to use new key
    CS->>CP: Close WebSocket connection

    Note over CP,CS: Charge Point opens new WebSocket connection with new authorization key
    CP->>CS: HTTP GET .../#lt;charge box identity#gt;, authorization: #lt;new key#gt;
    CS-->>CP: HTTP 101 Upgrade

    Note over CP,CS: Charge Point sends new BootNotification, Central System accepts the charge point
    CP->>CS: BootNotification.req
    CS-->>CP: BootNotification.conf(registrationStatus = Accepted)
```

The charge point should not give back the authorization key in response to a GetConfiguration request. It can either
not report the AuthorizationKey key at all or give back a value that is not related to the actual authorization key.

Note that while sending a key over the channel to be secured is normally considered a bad practice, we believe it is
appropriate here to at least offer the possibility to do so. Typically the authorization key will be set when a charge
point is first 'on-boarded' in the central system. If the charge point then later produces the key that was set during
on-boarding, it at least means this is the same system that connected during the on-boarding. While it may be possible
to successfully on-board a spoofed new charge point to an adversary who knows the single "master" key for all new
charge points, it is not possible to pretend to be an already-installed and operating charge point. This makes still
makes a number of conceivable attacks impossible:

- "reservation" of a charge point by spoofing messages marking it as occupied
- marking your just-started session on a public charge point as stopped so you won’t have to pay as much
- sending many spoofed transactions and/or errors from already on-boarded charge points to confuse a central system
  operator’s operations
- send spoofed transactions with another person’s token ID to the central system to incur financial damage to the token
  ID’s owner

It is RECOMMENDED that the Central System operator makes setting the authorization key part of a charge point
onboarding procedure, using the new OCPP 1.6 Pending value of the registration status in BootNotification.conf. A
newly-connecting Charge Point will first get a Pending registration status on its first BootNotification.conf. The
Central System will then set the Charge Point’s unique authorization key with a ChangeConfiguration.req. Only when this
ChangeConfiguration.req has been responded to with a ChangeConfiguration.conf with a status of Accepted, will the
Central System respond to a boot notification with an Accepted registration status.

It is RECOMMENDED that the Central System operator checks for anomalies in the newly-connecting charge points. Thus he
can try to detect if an attacker has managed to steal the master key or key derivation algorithm, and a list of
registered charge point identities. For example, if the rate at which new charge points connect suddenly increases,
this may indicate an attack.

**Storing the credentials**

It is important that the credentials are stored on the Charge Point in such a way that they are not easily lost or
reset. If the credentials are lost, erased or changed unilaterally, the Charge Point can no longer connect to the
Central System and requires on-site servicing to install new credentials.

On the Central System side, it is RECOMMENDED to store the authorization key hashed, with a unique salt, using a
cryptographic hash algorithm designed for secure storage of passwords. This makes sure that if the database containing
the charge points' authorization keys is leaked, the attackers still cannot authenticate as the charge points to the
Central System.

#### 6.2.3. What it does and does not secure

The scope of these security measures is limited to authentication and encryption of the connection between Charge
Point and Central System. It does not address every current security issue in the EV Charging IT landscape.

It does provide the following things:

- authentication of the Charge Point to the Central System (using HTTP Basic Authentication)
- encryption of the connection between Charge Point and Central System
- authentication of the Central System to the Charge Point (with a TLS certificate)

It does not provide:

- A guarantee that the meter values are not tampered with between the meter and the Central System
- Authentication of the driver
- Protection against people physically tampering with a charge point

#### 6.2.4. Applicability to OCPP-S

The approach of OCPP-J over TLS cannot be applied to OCPP-S. There are two reasons.

Firstly, in OCPP-S a new TCP connection is created for every request-response exchange. One would thus have to do a new
TLS handshake for each such request-response exchange, incurring a great bandwidth overhead.

Secondly, in OCPP-S the Charge Point also acts a server, and would thus need a server certificate. It would be a great
administrative burden to keep track of so many server certificates and the charge points they belong to.

## 7. Configuration

The following items in OCPP Get/ChangeConfiguration messages are added to control JSON/WebSockets behaviour:

Table 8: Additional OCPP Keys

| Key                   | Value                                                                                                                                                                                                                                                                                                   |
|-----------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| WebSocketPingInterval | integer A value of 0 disables client side websocket Ping / Pong. In this case there is either no ping / pong or the server initiates the ping and client responds with Pong. Positive values are interpreted as number of seconds between pings. Negative values are not allowed. ChangeConfiguration is expected to return a REJECTED result. |

> **OCPP-J Errata v1.0, item 3.9: Page 20, section: 7: How to handle half open connections not clear**
>
> It can sometimes happen that WebSockets connections are not opened or closed correctly. When this happens, a
> WebSocket ping should detect this and cause a WebSocket to be closed. By sending WebSockets pings at a regular
> interval, it should never happen that messages are dropped because of a half open connection.
>
> | Additional text | Recommended to configure: WebSocketPingInterval smaller then: TransactionMessageAttempts * TransactionMessageRetryInterval. |
> |---|---|

> **OCPP-J Errata v1.0, item 3.10: Page 20, section: 7: Missing configurationKey: AuthorizationKey**
>
> On page 17, a ConfigKey is named, but it is not listed in the list on page 20:
>
> New text:
>
> | KEY | VALUE |
> |---|---|
> | AuthorizationKey | String<br>WriteOnly<br>Hexadecimal representation of the password that the Charging Station uses to authenticate itself if HTTP Basic authentication is used. Maximum string length is 40 characters.<br>This configuration key is write-only, so that it cannot be accidentally stored in plaintext by the Central System when it reads out all configuration keys. |

---

<!-- markdownlint-disable-next-line MD025 -->
# Improved security for OCPP 1.6-J

edition 4, 2026-02-05

**OCA white paper:**

**Improved security for OCPP 1.6-J.**

Relevant for OCPP 1.6-J (JSON over WebSockets)

Copyright © 2026 Open Charge Alliance. All rights reserved.

This document is made available under the *Creative Commons Attribution-NoDerivatives 4.0 International Public License*
(<https://creativecommons.org/licenses/by-nd/4.0/legalcode>).

> **About this part.** This part is a Markdown copy of the OCA white paper *Improved security for OCPP 1.6-J*, edition 4
> (2026-02-05, `spec.d/whitepapers/OCPP-1.6-security-whitepaper-edition-4/OCPP 1.6 security whitepaper edition 4.pdf`).
> The white paper text is not changed. The OCA has not published a separate errata sheet for this edition: edition 4
> already contains the security errata published for OCPP 2.x. The figures are redrawn as Mermaid diagrams. Where a
> figure sits inside a table in the PDF, it follows that table here. The JSON schemas of the 22 messages in
> [5. Messages](#5-messages) are in `spec.d/whitepapers/OCPP-1.6-security-whitepaper-edition-4/schema`.

## Version History

| VERSION | DATE | DESCRIPTION |
|---|---|---|
| 1.4 Edition 4 | 2026-02-05 | Based on the security errata published for OCPP 2.x specification |
| 1.3 Edition 3 | 2022-02-17 | Clarified the description of the certificateHashData fields |
| 1.2 Edition 2 | 2020-03-31 | Edition 2, based on the security fixes in the OCPP 2.0.1 specification |
| 1.0 | 2018-11-20 | Final release after last rework check |

## 1. Scope

This white paper describes how the security enhancements, introduced in OCPP 2.x, can be used, on top of OCPP 1.6-J, in
a standardized way.

The security part of OCPP 2.x was developed to strengthen and mature the future development and standardization of OCPP.
It is based amongst others on the end-to-end security design by LaQuSo [11]. Security requirements are included, on
security measures for both Charge Point and Central System, to help developers build a secure OCPP implementation.

This document contains the following security improvements:

- Secure connection setup

- Security events/logging

- Secure firmware update

### 1.1. Edition 4

This document is the Edition 4 of "Improved security for OCPP 1.6-J" white paper. The difference between Edition 4 and
the previous version can be found at changelog edition 4.

Edition 4 of this document replaces previous versions. OCA advises implementers of OCPP 1.6-J to no longer implement
previous versions of this document and only use edition 4 going forward.

As a rule, existing numbered requirements are only updated or removed, previously used requirements numbers are never
reused for a completely different requirement.

### 1.2. Security Objectives

*This section is informative.*

OCPP security has been designed to meet the following security objectives:

1. To allow the creation of a secure communication channel between the Central System and Charge Point. The integrity
   and confidentiality of messages on this channel should be protected with strong cryptographic measures.

2. To provide mutual authentication between the Charge Point and the Central System. Both parties should be able to
   identify who they are communicating with.

3. To provide a secure firmware update process by allowing the Charge Point to check the source and the integrity of
   firmware images, and by allowing non-repudiation of these images.

4. To allow logging of security events to facilitate monitoring the security of the smart charging system.

### 1.3. Design Considerations

*This section is informative.*

This document was designed to fit into the approach taken in OCPP. Standard web technologies are used whenever possible
to allow cost-effective implementations using available web libraries and software. No application layer security
measures are included. Based on these considerations, OCPP security is based on TLS and public key cryptography using
X.509 certificates. Because the Central System usually acts as the server, different users or role-based access control
on the Charge Point are not implemented in this standard. To mitigate this, it is recommended to implement access
control on the Central System. To make sure the mechanisms implemented there cannot be bypassed, OCPP should not be used
by qualified personnel performing maintenance to Charge Points locally at the Charge Point, as other protocols may be
used for local maintenance purposes.

### 1.4. OCPP-J Only

*This section is informative.*

This document is for OCPP 1.6-J (JSON over WebSockets) only, OCPP-S (SOAP) is NOT supported. This document was started,
as it is seen as a simple step to port OCPP 2.x security to OCPP 1.6. But as OCPP 2.x only supports JSON over WebSockets
(not SOAP), this document is also written for OCPP 1.6-J only. Adding SOAP to this document would have taken a lot of
work and review by security experts.

### 1.5. General documentation remarks

*This section is informative.*

This document is based on OCPP 2.x. To help developers that are implementing both 1.6J security improvement and OCPP
2.x, we have kept the Use Case numbering from OCPP 2.x. So when implementing for example Use Case N01, it is the same
use case in this document as in the 2.0.1 specification.

### 1.6. Conventions

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and
"OPTIONAL" in this document are to be interpreted as described in RFC2119 [13], subject to the following additional
clarification clause:

The phrase "valid reasons in particular circumstances" relating to the usage of the terms "SHOULD", "SHOULD NOT",
"RECOMMENDED", and "NOT RECOMMENDED" is to be taken to mean technically valid reasons, such as the absence of necessary
hardware to support a function from a Charge Point design: for the purposes of this specification it specifically
excludes decisions made on commercial, or other non-technical grounds, such as cost of implementation, or likelihood of
use.

### 1.7. References

Table 1. References

| REFERENCE | DESCRIPTION |
|---|---|
| [1] | ENISA European Network and Information Security Agency, Algorithms, key size and parameters report 2014, 2014. (last accessed on 17 January 2016) <https://www.enisa.europa.eu/publications/algorithms-key-size-and-parameters-report-2014> |
| [2] | Cooper, D., et al., Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List (CRL) Profile, Internet Engineering Task Force, Request for Comments 5280, May 2008, <http://www.ietf.org/rfc/rfc5280.txt> |
| [3] | Dierks, T. and Rescorla, E., The Transport Layer Security (TLS) Protocol Version 1.2, Internet Engineering Task Force, Request for Comments 5246, August 2008, <http://www.ietf.org/rfc/rfc5246.txt> |
| [4] | Hollenbeck, S., "Transport Layer Security Protocol Compression Methods", RFC 3749, May 2004. <https://www.ietf.org/rfc/> rfc3749.txt |
| [5] | Bundesamt für Sicherheit in der Informationstechnik: Anwendungshinweise und Interpretationen zum Schema, AIS 20, Funktionalitätsklassen und Evaluationsmethodologie für deterministische Zufallszahlengeneratoren, Version 3.0, Bonn, Germany, May 2013. (in German) <https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen/> AIS_20_pdf.html |
| [6] | Adams, C., Farrell, S., Kause, T., and T. Mononen, "Internet X.509 Public Key Infrastructure Certificate Management Protocol (CMP)", RFC 4210, September 2005. <https://www.ietf.org/rfc/rfc4210.txt> |
| [7] | National Institute of Standards and Technology. Special Publication 800-57 Part 1 Rev. 4, Recommendation for Key Management. January 2016. <https://csrc.nist.gov/publications/detail/sp/800-57-part-1/rev-4/final> |
| [8] | RFC 2617. HTTP Authentication: Basic and Digest Access Authentication. <https://www.ietf.org/rfc/rfc2617.txt> |
| [9] | RFC 5280. Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List (CRL) Profile. <https://www.ietf.org/rfc/rfc5280.txt> |
| [10] | OCPP 1.6. Interface description between Charge Point and Central System. October 2015. <http://www.openchargealliance.org/downloads/> |
| [11] | Eekelen, M. van, Poll, E., Hubbers, E., Vieira, B., Broek, F. van den: An end-to-end security design for smart EV-charging for Enexis and ElaadNL by LaQuSo1. December 2, 2014. <https://www.elaad.nl/smart-charging-end2end-security-design/> |
| [12] | RFC 2818. HTTP Over TLS. <https://tools.ietf.org/html/rfc2818> |
| [13] | Key words for use in RFCs to Indicate Requirement Levels. S. Bradner. March 1997. <http://www.ietf.org/rfc/rfc2119.txt> |
| [14] | RFC 2986. PKCS #10: Certification Request Syntax Specification, Version 1.7. <https://www.ietf.org/rfc/rfc2986.txt> |
| [15] | RFC 6960. X.509 Internet Public Key Infrastructure Online Certificate Status Protocol - OCSP, <https://www.ietf.org/rfc/> rfc6960.txt |

## 2. Secure connection setup

### 2.1. Security Profiles

This section defines the different OCPP security profiles and their requirement. This White Paper supports three
security profiles:

The table below shows which security measures are used by which profile.

Table 2. Overview of OCPP security profiles

| PROFILE | CHARGE POINT AUTHENTICATION | CENTRAL SYSTEM AUTHENTICATION | COMMUNICATION<br>SECURITY |
|---|---|---|---|
| 1. Unsecured Transport with Basic Authentication | HTTP Basic Authentication | - | - |
| 2. TLS with Basic Authentication | HTTP Basic Authentication | TLS authentication<br>using certificate | Transport Layer Security<br>(TLS) |
| 3. TLS with Client Side Certificates | TLS authentication<br>using certificate | TLS authentication<br>using certificate | Transport Layer Security<br>(TLS) |

- The Unsecured Transport with Basic Authentication Profile does not include authentication for the Central System, or
  measures to set up a secure communication channel. Therefore, it should only be used in trusted networks, for instance
  in networks where there is a VPN between the Central System and the Charge Point. For field operation it is highly
  recommended to use a security profile with TLS.

- When the Charge Point does not have the correct date and time set, it cannot validate the server certificate. A
  solution for this might be to either use NTP, mobile network to set time automatically, or have an installer tool that
  sets the time before the first connection.

### 2.2. Generic Security Profile requirements

Table 3. Generic Security Profile requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A00.FR.001 |  | The Charge Point and Central System SHALL only use one security profile at a time |
| A00.FR.002 | If the Charge Point tries to connect with a different profile than the Central System is using | The Central System SHALL reject the connection. |
| A00.FR.004 |  | The security profile SHALL be configured before OCPP communication is enabled. |
| A00.FR.005 |  | Lowering the security profile that is used, to a less secure profile, is for security reasons, not recommended.<br>The Charge Point SHALL only allow to lower the security profile if the configuration key AllowSecurityProfileDowngrade is implemented and set to *true*. In that case, the Charge Point SHALL only allow to downgrade from profile 3 to profile 2. The Charge Point SHALL NOT allow to downgrade from profile 2 or profile 3 to profile 1 using the OCPP protocol. |
| A00.FR.006 | When a Central System communicates with Charge Points with different security profiles or different versions of OCPP. | The Central System MAY operate the Charge Points via different addresses or ports of the Central System.<br>For instance, the Central System server may have one TCP port for TLS with Basic Authentication, and another port for TLS with Client Side Certificates.<br>In this case there is only one security profile in use per port of the Central System, which is allowed. |

> **NOTE**: Only securing the OCPP communication is not enough to build a secure Charge Point. All other interfaces to
> the Charge Point should be equally well secured.

### 2.3. Unsecured Transport with Basic Authentication Profile - 1

Table 4. Security Profile 1 - Unsecured Transport with Basic Authentication

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Unsecured Transport with Basic Authentication |
| 2 | Profile No. | 1 |
| 3 | Description | The Unsecured Transport with Basic Authentication profile provides a low level of security. Charge Point authentication is done through a username and password. No measures are included to secure the communication channel. |
| 4 | Charge Point Authentication | For Charge Point authentication HTTP Basic authentication is used. |
| 5 | Central System Authentication | In this profile, the Central System does not authenticate itself to the Charge Point. The Charge Point has to trust that the server it connects to is indeed the Central System. |
| 6 | Communication Security | No communication security measures are included in the profile. |
| 7 | Remark(s) | The Charge Point should include the same header as used in Basic Auth RFC 2617, while requesting to upgrade the http connection to a websocket connection as described in RFC 6455. The server first needs to validate the Authorization header before upgrading the connection.<br><br>**Example:**<br>GET /ws HTTP/1.1<br>Remote-Addr: 127.0.0.1<br>UPGRADE: websocket<br>CONNECTION: Upgrade<br>HOST: 127.0.0.1:9999<br>ORIGIN: <http://127.0.0.1:9999><br>SEC-WEBSOCKET-KEY: Pb4obWo2214EfaPQuazMjA==<br>SEC-WEBSOCKET-VERSION: 13<br>AUTHORIZATION: Basic *\<Base64 encoded(\<ChargePointId>:\<AuthorizationKey>)>* |

```mermaid
sequenceDiagram
    participant P1 as Charge Point
    participant P2 as Central System
    P1->>P2: HTTP GET / ProtectedData (clear text communication)
    P2-->>P1: HTTP/401 Authorization Required
    P1->>P2: HTTP GET / ProtectedData<br/>Authorization Basic<br/>Username / Password
    P2-->>P1: HTTP 200 / ProtectedData
    P1->>P2: Application Data
```

> *Figure 1. Sequence Diagram: HTTP Basic Authentication sequence diagram*

#### 2.3.1. Unsecured Transport with Basic Authentication Profile - Requirements

Table 5. Security Profile 1 - Unsecured Transport with Basic Authentication - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A00.FR.201 |  | The Unsecured Transport with Basic Authentication Profile SHOULD only be used in trusted networks. |
| A00.FR.202 |  | The Charge Point SHALL authenticate itself to the Central System using HTTP Basic authentication [8] |
| A00.FR.203 | A00.FR.202 | The client, i.e. the Charge Point, SHALL provide a username and password with every connection request. |
| A00.FR.204 | A00.FR.203 | The username SHALL be equal to the Charge Point identity, which is the identifying string of the Charge Point as it uses it in the OCPP-J connection URL. |
| A00.FR.205 |  | The password SHALL be stored in the `AuthorizationKey` Configuration Key. Minimal 16-bytes long, It is strongly advised to be randomly generated binary to get maximal entropy. Hexadecimal represented (20 bytes maximum, represented as a string of up to 40 hexadecimal digits). |
| A00.FR.206 | A00.FR.203 | With HTTP Basic, the username and password are transmitted in clear text, encoded in base64 only. Hence, it is RECOMMENDED that this mechanism will only be used over connections that are already secured with other means, such as VPNs. |
| A00.FR.207 | A00.FR.202 | The Central System SHALL validate that Charge Point identity and the `AuthorizationKey` match with username and password in the authorization header of the connection request. |

### 2.4. TLS with Basic Authentication Profile - 2

Table 6. Security Profile 2 - TLS with Basic Authentication

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | TLS with Basic Authentication |
| 2 | Profile No. | 2 |
| 3 | Description | In the TLS with Basic Authentication profile, the communication channel is secured using Transport Layer Security (TLS). The Central System authenticates itself using a TLS server certificate. The Charge Points authenticate themselves using HTTP Basic Authentication. |
| 4 | Charge Point Authentication | For Charge Point authentication HTTP Basic authentication is used.<br>Because TLS is used in this profile, the password will be sent encrypted, reducing the risks of using this authentication method. |
| 5 | Central System Authentication | The Charge Point authenticates the Central System via the TLS server certificate. |
| 6 | Communication Security | The communication between Charge Point and Central System is secured using TLS. |
| 7 | Remark(s) | TLS allows a number of configurations, not all of which provide sufficient security. The requirements below describe the configurations allowed for OCPP. |

```mermaid
sequenceDiagram
    participant P1 as Charge Point
    participant P2 as Central System
    P1->>P2: Client Hello
    P2-->>P1: Server Hello<br/>Server Certificate<br/>Server Hello Done
    P1->>P2: ClientKeyExchange<br/>[ChangeCipherSpec]<br/>Finished
    P2-->>P1: [ChangeCipherSpec]<br/>Finished
    P1->>P2: HTTP GET / ProtectedData (Encrypted Communication)
    P2-->>P1: HTTP/401 Authentication Required
    P1->>P2: HTTP GET / ProtectedData<br/>Authorization Basic<br/>Username/Password
    P2-->>P1: HTTP 200 / ProtectedData
    P1->>P2: Application Data
```

> *Figure 2. Sequence Diagram: TLS with Basic Authentication sequence diagram*

#### 2.4.1. TLS with Basic Authentication Profile - Requirements

Table 7. Security Profile 2 - TLS with Basic Authentication - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A00.FR.301 |  | The Charge Point SHALL authenticate itself to the Central System using HTTP Basic authentication [8] |
| A00.FR.302 | A00.FR.301 | The client, i.e. the Charge Point, SHALL provide a username and password with every connection request. |
| A00.FR.303 | A00.FR.302 | The username SHALL be equal to the Charge Point identity, which is the identifying string of the Charge Point as it uses it in the OCPP-J connection URL. |
| A00.FR.304 | A00.FR.302 | The password SHALL be stored in the `AuthorizationKey` Configuration Key. Minimal 16-bytes long, It is strongly advised to be randomly generated binary to get maximal entropy. Hexadecimal represented (20 bytes maximum, represented as a string of up to 40 hexadecimal digits). |
| A00.FR.305 |  | The Central System SHALL act as the TLS server. |
| A00.FR.306 |  | The Central System SHALL authenticate itself by using the Central System certificate as server side certificate. |
| A00.FR.307 |  | The Charge Point SHALL verify the certification path of the Central System’s certificate according to the path validation rules established in Section 6 of [2]. |
| A00.FR.308 |  | The Charge Point SHALL verify that the `commonName` matches the Central System’s Fully Qualified Domain Name (FQDN). |
| A00.FR.309 | If the Central System does not own a valid certificate, or if the certification path is invalid | The Charge Point SHALL trigger an InvalidCentralSystemCertificate security event. |
| A00.FR.310 | A00.FR.309 | The Charge Point SHALL terminate the connection. |
| A00.FR.311 |  | The communication channel SHALL be secured using Transport Layer Security (TLS) [3]. |
| A00.FR.312 |  | The Charge Point and Central System SHALL only use TLS v1.2 or above |
| A00.FR.313 |  | Both of these endpoints SHALL check the version of TLS used. |
| A00.FR.314 | A00.FR.313<br>AND<br>The Central System detects that the Charge Point only allows connections using an older version of TLS, and TLS v1.0/1.1 not expected for this Charge Point, or only allows SSL | The Central System SHALL terminate the connection. |
| A00.FR.315 | A00.FR.313<br>AND<br>The Charge Point detects that the Central System only allows connections using an older version of TLS, or only allows SSL | The Charge Point SHALL trigger an InvalidTLSVersion security event AND terminate the connection.<br>NOTE: This is a critical security event that will need to be queued and sent to Central System once a successful connection has been made, as described in use case A04. A security event only needs to be sent once for repeated failed connection attempts, in order to avoid overflow to the offline queue. |
| A00.FR.316 |  | TLS SHALL be implemented as in [3] or its successor standards without any modifications. |
| A00.FR.317 |  | The Central System SHALL support at least the following four cipher suites: **TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256**<br>**TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384**<br>**TLS_RSA_WITH_AES_128_GCM_SHA256**<br>**TLS_RSA_WITH_AES_256_GCM_SHA384**<br><br>Note: The Central System will have to provide 2 different certificates to support both Digital Signature Algorithms (RSA and ECDSA). Also when using security profile 3, the Central System should be capable of generating client side certificates for both Digital Signature Algorithms. |
| A00.FR.318 |  | The Charge Point SHALL support at least the cipher suites: (**TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256**<br>AND<br>**TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384**)<br>OR<br>(**TLS_RSA_WITH_AES_128_GCM_SHA256**<br>AND<br>**TLS_RSA_WITH_AES_256_GCM_SHA384**)<br><br>Note: TLS_RSA does not support forward secrecy, therefore TLS_ECDHE is RECOMMENDED. In certain jurisdictions forward secrecy is mandatory. Furthermore, if the Charge Point detects an algorithm used that is not secure, it SHOULD trigger an InvalidTLSCipherSuite security event (send to the Central System via a SecurityEventNotification.req). |
| A00.FR.319 |  | The Charge Point and Central System SHALL NOT use cipher suites that use cryptographic primitives marked as unsuitable for legacy use in [1]. This will mean that when one (or more) of the cipher suites described in this specification becomes marked as unsuitable for legacy use, it SHALL NOT be used anymore. |
| A00.FR.320 |  | The TLS Server and Client SHALL NOT use TLS compression methods to avoid compression side-channel attacks and to ensure interoperability as described in Section 6 of [4]. |
| A00.FR.321 | A00.FR.319<br>AND<br>The Central System detects that the Charge Point only allows connections using one of these suites | The Central System SHALL terminate the connection. |
| A00.FR.322 | A00.FR.319<br>AND<br>The Charge Point detects that the Central System only allows connections using one of these suites | The Charge Point SHALL trigger an InvalidTLSCipherSuite security event AND terminate the connection. |
| A00.FR.323 | When the Central System terminates the connection because of a security reason | It is RECOMMENDED to log a security event in the Central System. |
| A00.FR.324 | A00.FR.302 | The Central System SHALL validate that Charge Point identity and the `AuthorizationKey` match with username and password in the authorization header of the connection request. |

### 2.5. TLS with Client Side Certificates Profile - 3

Table 8. Security Profile 3 - TLS with Client Side Certificates

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | TLS with Client Side Certificates |
| 2 | Profile No. | 3 |
| 3 | Description | In the TLS with Client Side Certificates profile, the communication channel is secured using Transport Layer Security (TLS). Both the Charge Point and Central System authenticate themselves using certificates. |
| 4 | Charge Point Authentication | The Central System authenticates the Charge Point via the TLS client certificate. |
| 5 | Central System Authentication | The Charge Point authenticates the Central System via the TLS server certificate. |
| 6 | Communication Security | The communication between Charge Point and Central System is secured using TLS. |
| 7 | Remark(s) | N/a |

```mermaid
sequenceDiagram
    participant P1 as Charge Point
    participant P2 as Central System
    P1->>P2: Client Hello
    P2-->>P1: Server Hello<br/>Server Certificate<br/>Certificate Server Request<br/>Server Hello Done
    P1->>P2: Client Certificate<br/>Client Key Exchange<br/>Certificate Verify<br/>[ChangeCipherSpec]<br/>Finished
    P2-->>P1: [ChangeCipherSpec]<br/>Finished
    P1->>P2: Application Data (Authenticated and encrypted communication)
```

> *Figure 3. Sequence Diagram: TLS with Client Side Certificates*

#### 2.5.1. TLS with Client Side Certificates Profile - Requirements

Table 9. Security Profile 3 - TLS with Client Side Certificates - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A00.FR.401 |  | The Charge Point SHALL authenticate itself to the Central System using the Charge Point certificate. |
| A00.FR.402 |  | The Charge Point certificate SHALL be used as a TLS client side certificate |
| A00.FR.403 |  | The Central System SHALL verify the certification path of the Charge Point’s certificate according to the path validation rules established in Section 6 of [2] |
| A00.FR.404 |  | The Central System SHALL verify that the certificate is owned by the CPO (or an organization trusted by the CPO) by checking that the O (`organizationName`) RDN in the subject field of the certificate contains the CPO name. |
| A00.FR.405 |  | The Central System SHALL verify that the certificate belongs to this Charge Point by checking that the CN (`commonName`) RDN in the subject field of the certificate contains the unique Serial Number of the Charge Point |
| A00.FR.406 | If the Charge Point certificate is not owned by the CPO, for instance immediately after installation | it is RECOMMENDED to update the certificate before continuing communication with the Charge Point (also see Installation during manufacturing or installation.) |
| A00.FR.407 | NOT A00.FR.430 AND<br>If the Charge Point does not own a valid certificate, or if the certification path is invalid | The Central System SHALL terminate the connection. |
| A00.FR.408 | A00.FR.407 | It is RECOMMENDED to log a security event in the Central System. |
| A00.FR.409 |  | The Central System SHALL act as the TLS server. |
| A00.FR.410 |  | The Central System SHALL authenticate itself by using the Central System certificate as server side certificate. |
| A00.FR.411 |  | The Charge Point SHALL verify the certification path of the Central System’s certificate according to the path validation rules established in Section 6 of [2]. |
| A00.FR.412 |  | The Charge Point SHALL verify that the `commonName` matches the Central System’s Fully Qualified Domain Name (FQDN). |
| A00.FR.413 | If the Central System does not own a valid certificate, or if the certification path is invalid | The Charge Point SHALL trigger an InvalidCentralSystemCertificate security event. |
| A00.FR.414 | A00.FR.413 | The Charge Point SHALL terminate the connection. |
| A00.FR.415 |  | The communication channel SHALL be secured using Transport Layer Security (TLS) [3]. |
| A00.FR.416 |  | The Charge Point and Central System SHALL only use TLS v1.2 or above |
| A00.FR.417 |  | Both of these endpoints SHALL check the version of TLS used. |
| A00.FR.418 | A00.FR.417<br>AND<br>The Central System detects that the Charge Point only allows connections using an older version of TLS, and TLS v1.0/1.1 not expected for this Charge Point, or only allows SSL | The Central System SHALL terminate the connection. |
| A00.FR.419 | A00.FR.417<br>AND<br>The Charge Point detects that the Central System only allows connections using an older version of TLS, or only allows SSL | The Charge Point SHALL trigger an InvalidTLSVersion security event AND terminate the connection.<br>NOTE: This is a critical security event that will need to be queued and sent to Central System once a connection has been made, as described in use case A04.<br>A security event only needs to be sent once for repeated failed connection attempts, in order to avoid overflow to the offline queue. |
| A00.FR.420 |  | TLS SHALL be implemented as in [3] or its successor standards without any modifications. |
| A00.FR.421 |  | The Central System SHALL support at least the following four cipher suites: **TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256**<br>**TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384**<br>**TLS_RSA_WITH_AES_128_GCM_SHA256**<br>**TLS_RSA_WITH_AES_256_GCM_SHA384** |
| A00.FR.422 |  | The Charge Point SHALL support at least the cipher suites: (**TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256**<br>AND<br>**TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384**)<br>OR<br>(**TLS_RSA_WITH_AES_128_GCM_SHA256**<br>AND<br>**TLS_RSA_WITH_AES_256_GCM_SHA384**)<br><br>Note: TLS_RSA does not support forward secrecy, therefore TLS_ECDHE is preferred. In certain jurisdictions forward secrecy is mandatory. Furthermore, if the Charge Point detects an algorithm used that is not secure, it SHOULD trigger an InvalidTLSCipherSuite security event. |
| A00.FR.423 |  | The Charge Point and Central System SHALL NOT use cipher suites that use cryptographic primitives marked as unsuitable for legacy use in [1]. This will mean that when one (or more) of the cipher suites described in this specification becomes marked as unsuitable for legacy use, it SHALL NOT be used anymore. |
| A00.FR.424 |  | The TLS Server and Client SHALL NOT use TLS compression methods to avoid compression side-channel attacks and to ensure interoperability as described in Section 6 of [4]. |
| A00.FR.425 | A00.FR.424<br>AND<br>If the Central System detects that the Charge Point only allows connections using one of these suites | The Central System SHALL terminate the connection. |
| A00.FR.426 | A00.FR.424<br>AND<br>The Charge Point detects that the Central System only allows connections using one of these suites | The Charge Point SHALL trigger an InvalidTLSCipherSuite security event AND terminate the connection. |
| A00.FR.427 |  | A unique Charge Point certificate SHALL be used for each Charge Point. |
| A00.FR.429 | When Charge Point supports Security Profile 3 | The manufacturer is required to give every Charge Point a unique Serial Number. |
| A00.FR.430 | If Charge Point certificate has been expired AND<br>Central System has been explicitly configured to accept a connection by this specific Charge Point with an expired certificate. | Central System MAY accept this Charge Point in a BootNotification - Pending state, after which it SHALL immediately execute A02 - Update Charge Point Certificate by request of Central System to renew the certificate. |
| A00.FR.431 | If the Charge Point certificate has expired | The Charge Point SHOULD still attempt to establish a connection with the Central System and leave the decision to accept the connection up to the Central System. |

### 2.6. Keys used in OCPP

OCPP uses a number of public private key pairs for its security, see below Table. To manage the keys on the Charge
Point, messages have been added to OCPP. Updating keys on the Central System or at the manufacturer is out of scope for
OCPP. If TLS with Client Side certificates is used, the Charge Point requires a "Charge Point certificate" for
authentication against the Central System.

Table 10. Certificates used in the OCPP security specification

| CERTIFICATE | PRIVATE KEY STORED AT | DESCRIPTION |
|---|---|---|
| Central System Certificate | Central System | Key used to authenticate the Central System. |
| Central System Root Certificate | Central System | Certificate used to authenticate the Central System. |
| Charge Point Certificate | Charge Point | Key used to authenticate the Charge Point. |
| Firmware Signing Certificate | Manufacturer | Key used to verify the firmware signature. |
| Manufacturer Root Certificate | Manufacturer | Root certificate for verification of the Manufacturer certificate. |

#### 2.6.1. Certificate Properties

Table 11. Certificate Properties requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A00.FR.501 |  | All certificates SHALL use a private key that provides security equivalent to a symmetric key of at least 112 bits according to Section 5.6.1 of [7]. This is the key size that NIST recommends for the period 2011-2030. |
| A00.FR.502 | A00.FR.501<br>AND<br>RSA or DSA | This translates into a key that SHALL be at least 2048 bits long. |
| A00.FR.503 | A00.FR.501<br>AND<br>elliptic curve cryptography | This translates into a key that SHALL be at least 224 bits long. |
| A00.FR.504 |  | For all cryptographic operations, only the algorithms recommended by BSI in [5], which are suitable for use in future systems, SHALL be used. This restriction includes the signing of certificates in the certificate hierarchy |
| A00.FR.505 |  | For signing by the certificate authority RSA-PSS, or ECDSA SHOULD be used. |
| A00.FR.506 |  | For computing hash values the SHA256 algorithm SHOULD be used. |
| A00.FR.507 |  | The certificates SHALL be stored and transmitted in the X.509 format encoded in Privacy-Enhanced Mail (PEM) format. |
| A00.FR.508 |  | All certificates SHALL include a serial number. |
| A00.FR.509 |  | The subject field of the certificate SHALL contain the organization name of the certificate owner in the O (`organizationName`) RDN. |
| A00.FR.510 |  | For the Central System certificate, the subject field SHALL match the Fully Qualified Domain Name (FQDN) of the server in the CN (`commonName`) RDN |
| A00.FR.511 |  | For the Charge Point certificate, the subject field SHALL contain a CN (`commonName`) RDN which consists of the unique serial number of the Charge Point. This serial number SHALL NOT be in the format of a URL or an IP address so that Charge Point certificates can be differentiated from Central System certificates.<br>Note: According to RFC 2818 [12], if a `subjectAltName` extension of type `dnsName` is present, that must be used as the identity. This would be incompliant with OCPP. Therefore it SHOULD NOT be used in Charge Point and Central System certificates. It is allowed to use the subjectAltName extension of type dnsName for a Central System, when the Central System has multiple network paths to reached it. (for example, via a private APN + VPN using its IP address in the VPN and via public Internet using a named URL) |
| A00.FR.512 |  | For all certificates the X.509 Key Usage extension [9] SHOULD be used to restrict the usage of the certificate to the operations for which it will be used. |

#### 2.6.2. Certificate Hierarchy

This White Paper adds support for the use of two separate certificate hierarchies:

1. The Charge Point Operator hierarchy which contains the Central System, and Charge Point certificates.

2. The Manufacturer hierarchy which contains the Firmware Signing certificate.

The Central System can update the CPO root certificates stored on the Charge Point using the InstallCertificate.req
message.

Table 12. Certificate Hierarchy requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A00.FR.601 |  | The Charge Point Operator MAY act as a certificate authority for the Charge Point Operator hierarchy |
| A00.FR.602 |  | The private keys belonging to the CPO root certificates MUST be well protected. |
| A00.FR.603 |  | As the Manufacturer is usually a separate organization from the Charge Point Operator, a trusted third party SHOULD be used as a certificate authority. This is essential to have non-repudiation of firmware images. |

> **NOTE**: It is not recommended to have preinstalled well-known root CA certificates as used in operating systems or
> browsers on a Charge Point, like for example a CA bundle. Only root and
>
> intermediate certificates part of the Charge Point Operator hierarchy should be used for the
>
> OCPP connection, as described by section Certificate Hierarchy. Trusting many additional well- known root CA
> certificates creates security risks.

#### 2.6.3. Certificate Revocation

In some cases a certificate may become invalid prior to the expiration of the validity period. Such cases include
changes of the organization name, or the compromise or suspected compromise of the certificate’s private key. In such
cases, the certificate needs to be revoked or indicate it is no longer valid. The revocation of the certificate does not
mean that the connection needs to be closed as the the connection can stay open longer than 24 hours.

Different methods are recommended for certificate revocation, see below Table.

Table 13. Recommended revocation methods for the different certificates.

| CERTIFICATE | REVOCATION |
|---|---|
| Central System certificate | Fast expiration |
| Charge Point certificate | Online verification |
| Firmware Signing certificate | Online verification |

Table 14. Certificate Revocation requirements

| ID | PRECOND ITION | REQUIREMENT DEFINITION |
|---|---|---|
| A00.FR.701 |  | Fast expiration SHOULD be used to revoke the Central System certificate. (See Note 1) |
| A00.FR.702 |  | The Central System SHOULD use online certificate verification to verify the validity of the Charge Point certificates. |
| A00.FR.703 |  | It is RECOMMENDED that a separate certificate authority server is used to manage the certificates. |
| A00.FR.704 |  | The Central System SHALL verify the validity of the certificate with the certificate authority server. (See Note 2) |
| A00.FR.706 |  | Prior to providing the certificate for firmware validation to the Charge Point, the Central System SHOULD validate both, the certificate and the signed firmware update. |

Note 1: With fast expiration, the certificate is only valid for a short period, less than 24 hours. After that the
server needs to request a new certificate from the Certificate Authority, which may be the CPO itself (see section
Certificate Hierarchy). This prevents the Charge Points from needing to implement revocation lists or online certificate
verification. This simplifies the implementation of certificate management at the Charge Point and reduces communication
costs at the Charge Point side. By requiring fast expiration, if the certificate is compromised, the impact is reduced
to only a short period.

When the certificate chain should becomes compromised, attackers could used forged certificates to trick a Charge Point
to connect to a "fake" Central System. By using fast expiration, the time a Charge Point is vulnerable is greatly
reduced.

The Charge Point always communicates with the Certificate Authority through the Central System, this way, if the Charge
Points is compromised, the Charge Point cannot attack the CA directly.

Note 2: This allows for immediate revocation of Charge Point certificates. Revocation of Charge Point certificates will
happen for instance when a Charge Point is removed. This is more common than revoking the Central System certificate,
which is normally only done when it is compromised.

Note 3: It is best practice for any certificate authority server to keep track of revoked certificates.

#### 2.6.4. Installation during manufacturing or installation.

Unique credentials should be used to authenticate each Charge Point to the Central System, whether they are the password
used for HTTP Basic Authentication (see Charge Point Authentication) or the Charge Point certificate. These unique
credentials have to be put on the Charge Point at some point during manufacturing or installation.

Table 15. Certificate Installation requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A00.FR.801 |  | It is RECOMMENDED that the manufacturer initializes the Charge Point with unique credentials during manufacturing. |
| A00.FR.802 | A00.FR.801 | The credentials SHOULD be generated using a cryptographic random number generator, and installed in a secure environment. |
| A00.FR.803 | A00.FR.801 | The information needed by the CPO to validate the Charge Point credentials SHOULD be sent to the CPO over a secure channel, so that the CPO can import them in the Central System. For example the password. The Certificate Private key is not needed by the CPO and SHOULD NOT be provided to the CPO. |
| A00.FR.804 | If Charge Point certificates are used. | The manufacturer MAY sign these using their own certificate. |
| A00.FR.805 | A00.FR.804 | It is RECOMMENDED that the CPO immediately updates the credentials after installation using the methods described in Section A01 - Update Charge Point Password for HTTP Basic Authentication or A02 - Update Charge Point Certificate by request of the Central System. |
| A00.FR.806 | Before the 'factory credentials' have been updated | The Central System MAY restrict the functionality that the Charge Point can use. The Central System can use the BootNotification state: Pending for this. During the Pending state, the Central System can update the credentials. |
| A00.FR.807 | A00.FR.804 AND<br>Charge Point manufacturer certificate has expired | The Central System MAY accept a connection by Charge Point in a `Pending` state after the BootNotification and immediately execute use case A02 - Update Charge Point Certificate by request of Central System to install a new valid CPO certificate. |

### A01 - Update Charge Point Password for HTTP Basic Authentication

Table 16. A01 - Password Management

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Update Charge Point Password for HTTP Basic Authentication |
| 2 | ID | A01 *(OCPP 2.0.1)* |
| 3 | Objective(s) | This use case defines how to use the authorizationKey, the password used to authenticate Charge Points in the Basic and TLS with Basic Authentication security profiles. |
| 4 | Description | To enable the Central System to configure a new password for HTTP Basic Authentication, the Central System can send a new value for the `AuthorizationKey` Configuration Key. |
|  | Actors | Charge Point, Central System |
|  | Scenario description | 1. The Central System sends a ChangeConfiguration.req(key = AuthorizationKey) to the Charge Point with the `AuthorizationKey` Configuration Key.<br>2. The Charge Point responds with ChangeConfiguration.conf and the status *Accepted*.<br>3. The Charge Point disconnects it current connection. (Storing any queued messages)<br>4. The Charge Point connects to the Central System with the new password. |
| 5 | Prerequisite(s) | Security Profile: Basic Security Profile or TLS with Basic Authentication in use. |
| 6 | Postcondition(s) | **Successful postcondition:**<br>The Charge Point has reconnected to the Central System with the new password.<br><br>**Failure postcondition:**<br>If the Charge Point responds to the ChangeConfiguration.req with a ChangeConfiguration.req with a status other than *Accepted*, the Charge Point will keep using the old credentials. The Central System might treat the Charge Point differently, e.g. by not accepting the Charge Point’s boot notifications. |
| 7 | Error handling | n/a |
| 8 | Remark(s) | n/a |

```mermaid
sequenceDiagram
    participant P1 as Central System
    participant P2 as Charge Point
    P1->>P2: ChangeConfiguration.req(key = AuthorizationKey)
    P2-->>P1: ChangeConfiguration.req(state = Accepted)
    P2->>P2: disconnect
    P2->>P1: connect (using new password)
```

> *Figure 4. Update Charge Point Password for HTTP Basic Authentication (happy flow)*

#### A01 - Update Charge Point Password for HTTP Basic Authentication - Requirements

Table 17. A01 - Update Charge Point Password for HTTP Basic Authentication - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A01.FR.01 |  | The Charge Point SHALL store the password in the configuration key `AuthorizationKey`. |
| A01.FR.02 |  | To set a Charge Point’s authorization key via OCPP, the Central System SHALL send the Charge Point a ChangeConfiguration.req message with the `AuthorizationKey` Configuration Key. |
| A01.FR.03 | A01.FR.02<br>AND<br>The Charge Point responds to this ChangeConfiguration.req with a ChangeConfiguration.conf with status *Accepted*. | The Central System SHALL assume that the authorization key change was successful, and no longer accept the credentials previously used by the Charge Point. |
| A01.FR.04 | A01.FR.02<br>AND<br>The Charge Point responds to this ChangeConfiguration.req with a ChangeConfiguration.conf with status *Rejected* or *NotSupported*. | The Central System SHALL assume that the Charge Point has NOT changed the password. Therefore the Central System SHALL keep accepting the old credentials. |
| A01.FR.05 | A01.FR.04 | While the Central System SHALL still accepts a connection from the Charge Point, it MAY restrict the functionality that the Charge Point can use. The Central System can use the BootNotification state: Pending for this. During the Pending state, the Central System can for example retry to update the credentials. |
| A01.FR.06 |  | Different passwords SHOULD be used for different Charge Points. |
| A01.FR.07 |  | Passwords SHOULD be generated randomly to ensure that the passwords have sufficient entropy. |
| A01.FR.08 |  | the Central System SHOULD only store salted password hashes, not the passwords themselves. |
| A01.FR.09 |  | the Central System SHOULD NOT put the passwords in clear-text in log files or debug information. In this way, if the Central System is compromised not all Charge Point password will be immediately compromised. |
| A01.FR.10 |  | On the Charge Point the password needs to be stored in clear-text. Extra care SHOULD be taken into storing it securely. Definitions of mechanisms how to securely store the credentials are however not in scope of the OCPP Security Profiles. |
| A01.FR.11 | A01.FR.02 | The Charge Point SHALL log the change of `AuthorizationKey` in the Security log. |
| A01.FR.12 | A01.FR.11 | The Charge Point SHALL NOT disclose the content of the `AuthorizationKey` in its logging. This is to prevent exposure of key material to persons that may have access to a diagnostics file. |

### A02 - Update Charge Point Certificate by request of Central System

Table 18. A02 - Update Charge Point Certificate by request of Central System

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Update Charge Point Certificate by request of Central System |
| 2 | ID | A02 *(OCPP 2.0.1)* |
| 3 | Objective(s) | To facilitate the management of the Charge Point client side certificate, a certificate update procedure is provided. |
| 4 | Description | The Central System requests the Charge Point to update its key using ExtendedTriggerMessage.req (SignChargePointCertificate). |
|  | Actors | Charge Point, Central System, Certificate Authority Server |
|  | Scenario description | 1. The Central System requests the Charge Point to update its certificate using the ExtendedTriggerMessage.req (SignChargePointCertificate) message.<br>2. The Charge Point responds with ExtendedTriggerMessage.conf<br>3. The Charge Point generates a new public / private key pair.<br>4. The Charge Point sends a SignCertificate.req to the Central System.<br>5. The Central System responds with SignCertificate.conf, with status *Accepted*.<br>6. The Central System forwards the CSR to the Certificate Authority Server.<br>7. Certificate Authority Server signs the certificate.<br>8. The Certificate Authority Server returns the Signed Certificate to the Central System.<br>9. The Central System sends CertificateSigned.req to the Charge Point.<br>10. The Charge Point verifies the Signed Certificate.<br>11. The Charge Point responds with h to the Central System with the status *Accepted* or *Rejected*. |
| 5 | Prerequisite(s) | The configuration variable `CpoName` MUST be set. |
| 6 | Postcondition(s) | **Successful postcondition:**<br>New Client Side certificate installed in the Charge Point.<br>**Failure postcondition:**<br>New Client Side certificate is rejected and discarded. |
| 7 | Error handling | The Central System accepts the CSR request from the Charge Point, before forwarding it to the CA. But when the CA cannot be reached, or rejects the CSR, the Charge Point will never be known. The Central System may do some checks on the CSR, but cannot do all the checks that a CA does, and it does not prevent connection timeout to the CA. When something like this goes wrong, either the CA is offline or the CSR send by the Charge Point is not correct, according to the CA. In both cases this is something an operator at the CPO needs to be notified of. The operator then needs to investigate the issue. When resolved, the operator can re-run A02. |
| 8 | Remark(s) | The CPO may act as a Certification Authority, so the CA Server may be a local server.<br><br>The applicable Certification Authority SHALL check the information in the CSR.<br>If it is correct, the Certificate Authority SHALL sign the CSR, send it to the CPO, the CPO sends it back to the Charge Point in the CertificateSigned.req message<br>The certificate authority SHOULD implement strong measures to keep the certificate signing private keys secure.<br><br>Even though the messages CertificateSigned.req (see use cases A02 and A03) and InstallCertificate.req (use case M05 - Install CA Certificate in a Charge Point) are both used to send certificates, their purposes are different. CertificateSigned.req is used to return the the Charge Points *own* public certificate signed by a Certificate Authority. InstallCertificate.req is used to install Root certificates.<br><br>For (Sub-)CA certificate handling see use cases M03 - Retrieve list of available certificates from a Charge Point, M04 - Delete a specific certificate from a Charge Point, M05 - Install CA certificate in a Charge Point. |

```mermaid
sequenceDiagram
    participant P1 as Central System
    participant P2 as Charge Point
    participant P3 as Certificate Authority Server
    Note over P1,P2: Charge Point certificate is almost due
    P1->>P2: ExtendedTriggerMessage.req(SignChargingStationCertificate)
    P2-->>P1: ExtendedTriggerMessage.conf(Accepted)
    P2->>P2: generate new<br/>public / private key pair
    P2->>P1: SignCertificate.req(csr)
    P1-->>P2: SignCertificate.conf(Accepted)
    P1->>P3: forward CSR
    P3->>P3: sign certificate
    P3-->>P1: return Signed Certificate
    P1->>P2: CertificateSigned.req(cert)
    P2->>P2: Verify validity<br/>of signed certificate
    P2-->>P1: CertificateSigned.conf(Accepted)
    opt key valid
        P2->>P2: Switch to new certificate
    end
```

> *Figure 5. Update Charge Point Certificate*

#### A02 - Update Charge Point Certificate by request of Central System - Requirements

Table 19. A02 - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A02.FR.01 |  | A key update SHOULD be performed after installation of the Charge Point, to change the key from the one initially provisioned by the manufacturer (possibly a default key). |
| A02.FR.02 | After sending a ExtendedTriggerMessage.conf. | The Charge Point SHALL generate a new public / private key pair using one of the key generation functions described in Section 4.2.1.3 of [6]. |
| A02.FR.03 | A02.FR.02 | The Charge Point SHALL send the public key in form of a Certificate Signing Request (CSR) as described in RFC 2986 [14] and then PEM encoded, using the SignCertificate.req message. |
| A02.FR.04 |  | The Central System SHOULD NOT sign the certificate itself, but instead forwards the CSR to a dedicated certificate authority server managing the certificates for the Charge Point infrastructure. The dedicated authority server MAY be operated by the CPO. |
| A02.FR.05 |  | The private key generated by the Charge Point during the key update process SHALL NOT leave the Charge Point at any time, and SHALL NOT be readable via OCPP or any other (remote) communication connection. |
| A02.FR.06 |  | The Charge Point SHALL verify the validity of the signed certificate in the CertificateSigned.req message, checking that the current date (at the time of the update) is within the certificate’s validity period, the properties in Certificate Properties, and that it is part of the Charge Point Operator certificate hierarchy as described in Certificate Hierarchy.<br>NOTE: When providing a newly signed client certificate with a start period that equals the current time, the Central System should take into account that there might be a slight discrepancy in the time between the Charge Point and Central System. This could cause the Charge Point to reject the new certificate, because in case a small time difference exists, the validity period might (just) be in the future for the device. |
| A02.FR.07 | If the certificate is not valid. | The Charge Point SHALL respond to the CertificateSigned.conf with status *Rejected*, discard the certificate and trigger an InvalidChargePointCertificate security event. |
| A02.FR.08 | If the certificate is valid. | The Charge Point SHALL respond to the CertificateSigned.req with status Accepted AND<br>the Charge Point SHALL switch to the new certificate by reconnecting the websocket and TLS connection. |
| A02.FR.10 | ( A02.FR.08 OR A02.FR.28 ) AND<br>The Charge Point successfully connected to the Central System using either one of the certificates. | The Charge Point SHALL discard the client certificate that is NOT in use.<br>NOTE: This is to prevent having multiple client certificates installed at the Charge Point, which the Central System is unable to manage. |
| A02.FR.11 | Upon receipt of a SignCertificate.req AND<br>It is able to process the request | The Central System SHALL set status to *Accepted* in the SignCertificate.conf. |
| A02.FR.12 | Upon receipt of a SignCertificate.req AND<br>It is NOT able to process the request | The Central System SHALL set status to *Rejected* in the SignCertificate.conf. |
| A02.FR.13 | A02.FR.03 | The Charge Point SHALL put the value of the `CpoName` configuration key in the organizationName (O) RDN in the CSR subject field. |
| A02.FR.17 | When the Central System accepted the SignCertificate.req for a CSR AND<br>the Charge Point did not yet receive a CertificateSigned.req for this CSR AND the number of seconds configured at CertSigningWaitMinimum has expired | The Charge Point SHALL send a new SignCertificate.req for the CSR. Optionally, this CSR MAY be for a newly generated key pair. |
| A02.FR.18 | A02.FR.17 | The Charge Point SHALL double the previous back-off time, starting with the number of seconds configured at CertSigningWaitMinimum, every time the back-off time expires without having received the CertificateSigned.req for this CSR. |
| A02.FR.19 | A02.FR.18 AND<br>The CertSigningRepeatTimes is reached | The Charge Point SHALL stop resending the SignCertificate.req, until it is requested by the Central System via a ExtendedTriggerMessage.req for `SignChargePointCertificate` |
| A02.FR.20 | A02.FR.07 | The Charge Point SHALL NOT initiate the back-off mechanism and resend the SignCertificate.req, until this is requested by the Central System via a ExtendedTriggerMessage.req for `SignChargePointCertificate` |
| A02.FR.28 | A02.FR.08 AND<br>the Charge Point cannot successfully connect to the Central System using the new certificate | The Charge Point SHOULD reconnect to the Central System alternating between using the `old` and `new` client certificate.<br>NOTE: The Charge Point SHOULD NOT stop trying to reconnect to the Central System. This is to prevent the Charge Point from becoming a stranded asset. |
| A02.FR.29 | A02.FR.10 AND<br>The Charge Point discarded the `new` client certificate. | The Charge Point SHOULD send a SecurityEventNotification.req *DiscardedRenewedClientCertificate* to the Central System.<br>NOTE: Otherwise the Central System is not aware that the Charge Point discarded the new client certificate and the Central System should again trigger a client certificate renewal. |

### A03 - Update Charge Point Certificate initiated by the Charge Point

Table 20. A03 - Update Charge Point Certificate initiated by the Charge Point

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Update Charge Point Certificate initiated by the Charge Point |
| 2 | ID | A03 *(OCPP 2.0.1)* |
| 3 | Objective(s) | To facilitate the management of the Charge Point client side certificate, a certificate update procedure is provided. |
| 4 | Description | The Charge Point detects that the 'Charge Point Certificate' it is using will expire in one month. The Charge Point initiates the process to update its key using SignCertificate.req. |
|  | Actors | Charge Point, Central System, Certificate Authority Server |
|  | Scenario description | 1. The Charge Point detects that the Charge Point certificate is due to expire.<br>2. The Charge Point generates a new public / private key pair.<br>3. The Charge Point sends a SignCertificate.req to the Central System.<br>4. The Central System responds with a SignCertificate.conf, with status *Accepted*.<br>5. The Central System forwards the CSR to the Certificate Authority Server.<br>6. Certificate Authority Server signs the certificate.<br>7. The Certificate Authority Server returns the Signed Certificate to the Central System.<br>8. The Central System sends a CertificateSigned.req to the Charge Point.<br>9. The Charge Point verifies the Signed Certificate.<br>10. The Charge Point responds with a CertificateSigned.conf to the Central System with the status *Accepted* or *Rejected*. |
| 5 | Prerequisite(s) | The configuration variable `CpoName` MUST be set AND<br>The Charge Point is connected to the Central System using Security Profile 3. |
| 6 | Postcondition(s) | **Successful postcondition:**<br>New Client Side certificate installed in the Charge Point.<br>**Failure postcondition:**<br>New Client Side certificate is rejected and discarded. |
| 7 | Error handling | The Central System accepts the CSR request from the Charge Point, before forwarding it to the CA. But when the CA cannot be reached, or rejects the CSR, the Charge Point will never be known. The Central System may do some checks on the CSR, but cannot do all the checks that a CA does, and it does not prevent connection timeout to the CA. When something like this goes wrong, either the CA is offline or the CSR send by the Charge Point is not correct, according to the CA. In both cases this is something an operator at the CPO needs to be notified of. The operator then needs to investigate the issue. When resolved, the operator can re-run A02. |
| 8 | Remark(s) | Same remarks as in A02 - Update Charge Point Certificate by request of Central System apply. |

```mermaid
sequenceDiagram
    participant P1 as Charge Point
    participant P2 as Central System
    participant P3 as Certificate Authority Server
    Note over P1: Charge Point certificate is almost due
    P1->>P1: generate new public / private key pair
    P1->>P2: SignCertificate.req(csr)
    P2-->>P1: SignCertificate.conf(Accepted)
    P2->>P3: forward CSR
    P3->>P3: sign certificate
    P3-->>P2: return Signed Certificate
    P2->>P1: CertificateSigned.req(cert)
    P1->>P1: Verify validity of signed certificate
    P1-->>P2: CertificateSigned.conf(Accepted)
    opt key valid
        P1->>P1: Switch to new certificate
    end
```

> *Figure 6. Update Charge Point Certificate initiated by Charge Point*

#### A03 - Update Charge Point Certificate initiated by the Charge Point - Requirements

Table 21. A03 - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A03.FR.01 |  | A key update MAY be performed after installation of the Charge Point, to change the key from the one initially provisioned by the manufacturer (possibly a default key). |
| A03.FR.02 | When the Charge Point detects that the current Charge Point certificate will expire in one month. | The Charge Point SHALL generate a new public / private key pair using one of the key generation functions described in Section 4.2.1.3 of [6]. |
| A03.FR.03 | A03.FR.02 | The Charge Point SHALL send the public key in form of a Certificate Signing Request (CSR) as described in RFC 2986 [14] and then PEM encoded, using the SignCertificate.req message. |
| A03.FR.04 |  | The Central System SHOULD NOT sign the certificate itself, but instead forwards the CSR to a dedicated certificate authority server managing the certificates for the Charge Point infrastructure. The dedicated authority server MAY be operated by the CPO. |
| A03.FR.05 |  | The private key generated by the Charge Point during the key update process SHALL NOT leave the Charge Point at any time, and SHALL NOT be readable via OCPP or any other (remote) communication connection. |
| A03.FR.06 |  | The Charge Point SHALL verify the validity of the signed certificate in the CertificateSigned.req message, checking that the current date (at the time of the update) is within the certificate’s validity period, the properties in Certificate Properties, and that it is part of the Charge Point Operator certificate hierarchy as described in Certificate Hierarchy.<br>NOTE: When providing a newly signed client certificate with a start period that equals the current time, the Central System should take into account that there might be a slight discrepancy in the time between the Charge Point and Central System. This could cause the Charge Point to reject the new certificate, because in case a small time difference exists, the validity period might (just) be in the future for the device. |
| A03.FR.07 | If the certificate is not valid. | The Charge Point SHALL respond to the CertificateSigned.conf with status *Rejected*, discard the certificate and trigger an InvalidChargePointCertificate security event. |
| A03.FR.08 | If the certificate is valid. | The Charge Point SHALL respond to the CertificateSigned.req with status Accepted AND<br>the Charge Point SHALL switch to the new certificate by reconnecting the websocket and TLS connection. |
| A03.FR.10 | ( A03.FR.08 OR A03.FR.24 ) AND<br>The Charge Point successfully connected to the Central System using either one of the certificates. | The Charge Point SHALL discard the client certificate that is NOT in use. (Same as A02.FR.10)<br>NOTE: This is to prevent having multiple client certificates installed at the Charge Point, which the Central System is unable to manage. |
| A03.FR.11 | Upon receipt of a SignCertificate.req AND<br>It is able to process the request | The Central System SHALL set status to *Accepted* in the SignCertificate.conf. |
| A03.FR.12 | Upon receipt of a SignCertificate.req AND<br>It is NOT able to process the request | The Central System SHALL set status to *Rejected* in the SignCertificate.conf. |
| A03.FR.13 | A03.FR.03 | The Charge Point SHALL put the value of `CpoName` in the organizationName RDN in the CSR subject field. |
| A03.FR.17 | When the Central System accepted the SignCertificate.req for a CSR AND<br>the Charge Point did not yet receive a CertificateSigned.req for this CSR AND the number of seconds configured at CertSigningWaitMinimum has expired | The Charge Point SHALL send a new SignCertificate.req for the CSR. Optionally, this CSR MAY be for a newly generated key pair. |
| A03.FR.18 | A03.FR.17 | The Charge Point SHALL double the previous back-off time, starting with the number of seconds configured at CertSigningWaitMinimum, every time the back-off time expires without having received the CertificateSigned.req for this CSR. |
| A03.FR.19 | A03.FR.18 AND<br>The CertSigningRepeatTimes is reached | The Charge Point SHALL stop resending the SignCertificate.req, until it is requested by the Central System via a ExtendedTriggerMessage.req for `SignChargePointCertificate` |
| A03.FR.24 | A03.FR.08 AND<br>the Charge Point cannot successfully connect to the Central System using the new certificate | The Charge Point SHOULD reconnect to the Central System alternating between using the `old` and `new` client certificate.<br>NOTE: The Charge Point SHOULD NOT stop trying to reconnect to the Central System. This is to prevent the Charge Point from becoming a stranded asset. |
| A03.FR.25 | A03.FR.10 AND<br>The Charge Point discarded the `new` client certificate. | The Charge Point SHOULD send a SecurityEventNotification.req *DiscardedRenewedClientCertificate* to the Central System.<br>NOTE: Otherwise the Central System is not aware that the Charge Point discarded the new client certificate and the Central System should again trigger a client certificate renewal. |

### A05 - Upgrade Charge Point Security Profile

Table 22. A05 - Upgrade Charge Point Security Profile

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Upgrade Charge Point Security Profile |
| 2 | ID | A05 *(OCPP 2.0.1)* |
| 3 | Objective(s) | Upgrade the security profile used by a Charge Point to a higher profile. |
| 4 | Description | The CPO wants to change the security of the OCPP connection between Central System and a Charge Point.<br>This use case is especially relevant when migrating from OCPP 1.6 without security profiles to OCPP 1.6 with security profiles, before migrating to a security profile the prerequisites, like installed certificates or password need to be configured. The CPO ensures the prerequisite(s) for going to a new security certificates are met before sending the command to change to a new security profile.<br>the Charge Point reconnects to the Central System using the new security profile. |
|  | Actors | Charge Point, Central System, CPO |
|  | Scenario description | 1. CPO command the Central System to upgrade a Charge Point to a higher Security Profile.<br>2. The Central System sends a ChangeConfiguration.req for configuration key: `SecurityProfile` with a new (higher) value to the Charge Point.<br>3. The Charge Point checks all the prerequisites for the new Security Profile.<br>4. The Charge Point responds with ChangeConfiguration.conf.<br>5. The Charge Point disconnects it’s current connection the Central System. **6.** The Charge Point connects to the Central System using the new Security Profile. |
| 5 | Prerequisite(s) | Configuration Key: `SecurityProfile` has an allowed value. AND<br>the prerequisite(s) for going to the new security profile are met before sending the command to change to the new security profile. |
| 6 | Postcondition(s) | **Successful postcondition:**<br>The Charge Point is using the new security profile.<br>**Failure postcondition:**<br>The Charge Point is NOT using the new security profile. |
| 7 | Error handling | If the Charge Point is unable to connect to the Central System using the configured (higher) security profile, it SHOULD fallback to its previous security profile settings. This is to prevent that the Charge Point will become unable to reconnect to the Central System on its own. |
| 8 | Remark(s) | For security reasons it is by default not allowed to revert to a lower Security Profile using OCPP.<br><br>Only when the configuration key AllowSecurityProfileDowngrade is set to true, it is allowed to downgrade from profile 3 to profile 2. Even in that case, it is not allowed to revert from profile 2 or profile 3 to security profile 1 using OCPP. |

```mermaid
sequenceDiagram
    participant P1 as CPO
    participant P2 as Central System
    participant P3 as Charge Point
    Note over P2,P3: Prerequisites for new Security Profile met
    P1-->>P2: Set SecurityProfile
    P2->>P3: ChangeConfiguration.req(SecurityProfile)
    P3-->>P3: Check Prerequisites<br/>for new Security Profile
    P3-->>P2: ChangeConfiguration.conf(Accepted)
```

> *Figure 7. Upgrade Charge Point Certificate initiated by Charge Point*

#### A05 - Upgrade Charge Point Security Profile - Requirements

Table 23. A05 - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| A05.FR.01 | Charge Point receives ChangeConfiguration.req for `SecurityProfile` with a value greater than 1 and lower or equal to the current value AND<br>AllowSecurityProfileDowngrade is not implemented or set to *false*. | The Charge Point SHALL respond with ChangeConfiguration.conf(Rejected), and not change the value for `SecurityProfile` and/or reconnect to the Central System. NOTE: Downgrading from security profile 3 to 2 is allowed when AllowSecurityProfileDowngrade is true, but downgrading from security profile 2 or 3 to 1 is never allowed. |
| A05.FR.02 | Charge Point receives ChangeConfiguration.req for `SecurityProfile` with a value higher than the current value AND<br>new value is 1 or 2<br>AND<br>configuration key: `AuthorizationKey` does not contain a value (that meets the requirements for `AuthorizationKey`) | The Charge Point SHALL respond with ChangeConfiguration.conf(Rejected), and not change the value for `SecurityProfile` and/or reconnect to the Central System. |
| A05.FR.03 | Charge Point receives ChangeConfiguration.req for `SecurityProfile` with a value higher than the current value AND<br>new value is 2 or 3<br>AND<br>No valid CentralSystemRootCertificate installed | The Charge Point SHALL respond with ChangeConfiguration.conf(Rejected), and not change the value for `SecurityProfile` and/or reconnect to the Central System. |
| A05.FR.04 | Charge Point receives ChangeConfiguration.req for `SecurityProfile` with a value higher than the current value AND<br>new value is 3<br>AND<br>No valid ChargePointCertificate installed | The Charge Point SHALL respond with ChangeConfiguration.conf(Rejected), and not change the value for `SecurityProfile` and/or reconnect to the Central System. |
| A05.FR.05 | Charge Point receives ChangeConfiguration.req for `SecurityProfile` with a value higher than the current value AND<br>all prerequisites are met | The Charge Point SHALL respond with ChangeConfiguration.conf(Accepted) |
| A05.FR.06 | A05.FR.05 OR A05.FR.10 | The Charge Point SHALL disconnect from the Central System |
| A05.FR.07 | A05.FR.06 | The Charge Point SHALL reconnect the Central System with the new Security Profile |
| A05.FR.08 | A05.FR.07 AND<br>The Charge Point was unable to connect to the Central System | The Charge Point SHOULD fallback to its previous security profile setting. |
| A05.FR.09 | A05.FR.07 AND<br>The Charge Point was able to successfully connect to the Central System | The Central System SHALL NOT allow the Charge Point to connect with a lower security profile anymore. |
| A05.FR.10 | The configuration key AllowSecurityProfileDowngrade is implemented and set to true AND<br>The currently active 'SecurityProfile' is 3 AND<br>The Charge Point receives a ChangeConfiguration.req for `SecurityProfile` with a value equal to 2. | The Charge Point SHALL respond with ChangeConfiguration.conf(Accepted) |

### M03 - Retrieve list of available certificates from a Charge Point

Table 24. M03 - Retrieve list of available certificates from a Charge Point

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Retrieve list of available certificates from a Charge Point |
| 2 | ID | M03 *(OCPP 2.0.1)* |
| 3 | Objective(s) | To enable the Central System to retrieve a list of available certificates from a Charge Point. |
| 4 | Description | To facilitate the management of the Charge Point’s installed certificates, a method of retrieving the installed certificates is provided. The Central System requests the Charge Point to send a list of installed certificates |
|  | Actors | Charge Point, Central System |
|  | Scenario description | 1. The Central System requests the Charge Point to send a list of installed certificates by sending a GetInstalledCertificateIds.req<br>2. The Charge Point responds with a GetInstalledCertificateIds.conf |
| 5 | Prerequisite(s) | n/a |
| 6 | Postcondition(s) | The Central System received a list of installed certificates |
| 7 | Error handling | n/a |
| 8 | Remark(s) | For installing the Charge Point Certificate, see use cases A02 - Update Charge Point Certificate by request of Central System and A03 - Update Charge Point Certificate initiated by the Charge Point. |

```mermaid
sequenceDiagram
    participant P1 as Central System
    participant P2 as Charge Point
    P1->>P2: GetInstalledCertificateIDs.req(typeOfCertificate)
    P2->>P2: Compute hashes and list matching certificates
    P2-->>P1: GetInstalledCertificateIDs.conf(status, certificateHashData)
```

> *Figure 8. Retrieve list of available certificates from a Charge Point*

#### M03 - Retrieve list of available certificates from a Charge Point - Requirements

Table 25. M03 - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| M03.FR.01 | After receiving a GetInstalledCertificateIds.req | The Charge Point SHALL respond with a GetInstalledCertificateIds.conf. |
| M03.FR.02 | M03.FR.01 AND<br>No certificate matching *certificateType* was found | The Charge Point SHALL indicate this by setting *status* in the GetInstalledCertificateIds.conf to *NotFound*. |
| M03.FR.03 | M03.FR.01 AND<br>A certificate matching *certificateType* was found | The Charge Point SHALL indicate this by setting *status* in the GetInstalledCertificateIds.conf to *Accepted*. |
| M03.FR.04 | M03.FR.03 | The Charge Point SHALL include the hash data for each matching installed certificate in the GetInstalledCertificateIds.conf. |

### M04 - Delete a specific certificate from a Charge Point

Table 26. M04 - Delete a specific certificate from a Charge Point

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Delete a specific certificate from a Charge Point |
| 2 | ID | M04 *(OCPP 2.0.1)* |
| 3 | Objective(s) | To enable the Central System to request the Charge Point to delete an installed certificate. |
| 4 | Description | To facilitate the management of the Charge Point’s installed certificates, a method of deleting an installed certificate is provided. The Central System requests the Charge Point to delete a specific certificate. |
|  | Actors | Charge Point, Central System |
|  | Scenario description | 1. The Central System requests the Charge Point to delete an installed certificate by sending a DeleteCertificate.req.<br>2. The Charge Point responds with a DeleteCertificate.conf. |
| 5 | Prerequisite(s) | n/a |
| 6 | Postcondition(s) | The requested certificate was deleted from the Charge Point. |
| 7 | Error handling | n/a |
| 8 | Remark(s) | For installing the Charge Point Certificate, see use cases A02 - Update Charge Point Certificate by request of Central System and A03 - Update Charge Point Certificate initiated by the Charge Point.<br><br>It is possible to delete the last (every) installed CentralSystemRootCertificates, when all CentralSystemRootCertificates are deleted, the Charge Point cannot validate Central System Certificates, so it will not be able to connect to a Central System.<br>Before a Central System would ever send a DeleteCertificate.req that would delete the last/all CentralSystemRootCertificates the Central System is ADVICED to make very sure that this is what is really wanted.<br><br>It is possible to delete the last (every) installed ManufacturerRootCertificates, when all ManufacturerRootCertificates are deleted, no "Signed Firmware" can be installed in the Charge Point. |

```mermaid
sequenceDiagram
    participant P1 as Central System
    participant P2 as Charge Point
    P1->>P2: DeleteCertificate.req(certificateHashData)
    P2-->>P1: DeleteCertificate.conf(status)
```

> *Figure 9. Delete Installed Certificate*

#### M04 - Delete a specific certificate from a Charge Point - Requirements

Table 27. M04 - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| M04.FR.01 | After receiving a DeleteCertificate.req | The Charge Point SHALL respond with a DeleteCertificate.conf. |
| M04.FR.02 | M04.FR.01 AND<br>The requested certificate was found | The Charge Point SHALL attempt to delete it, and indicate success by setting *status* to 'Success' in the DeleteCertificate.conf. |
| M04.FR.03 | M04.FR.01 AND (The deletion fails OR<br>the Charge Point rejects the request to delete the specified certificate.) | The Charge Point SHALL indicate failure by setting *status* to `Failed` in the DeleteCertificate.conf.<br>(A Charge Point may reject the request to prevent the deletion of a certificate, if it is the last one from its certificate type.) |
| M04.FR.04 | M04.FR.01 AND<br>The requested certificate was not found | The Charge Point SHALL indicate failure by setting 'status' to 'NotFound' in the DeleteCertificate.conf. |
| M04.FR.05 |  | Deletion of the *Charge Point Certificate* SHALL NOT be possible via a DeleteCertificate.req. |
| M04.FR.06 | M04.FR.01 AND<br>When *certificateHashData* refers to the *CentralSystemRootCertificate* | Charge Point SHALL respond with DeleteCertificate.conf with *status* = `Failed`. (Deletion of the *CentralSystemRootCertificate* is not allowed via DeleteCertificate.req.) |
| M04.FR.07 | When deleting a certificate | The Central System SHALL use the same *hashAlgorithm* as the Charge Point uses to report the certificateHashData for the certificate in the GetInstalledCertificateIds.conf.<br>(This ensures Central System uses a *hashAlgorithm* that is supported by the Charge Point.) |
| M04.FR.08 | M04.FR.02 AND<br>Certificate to delete is a sub-CA or root certificate | Charge Point MAY also delete all child certificates. |

### M05 - Install CA certificate in a Charge Point

Table 28. M05 - Install CA certificate in a Charge Point

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Install CA certificate in a Charge Point |
| 2 | ID | M05 *(OCPP 2.0.1)* |
| 3 | Objective(s) | To facilitate the management of the Charge Point’s installed certificates, a method to install a new CA certificate. |
| 4 | Description | The Central System requests the Charge Point to install a new Central System root certificate or Manufacturer root certificate. |
|  | Actors | Charge Point, Central System |
|  | Scenario description | 1. The Central System requests the Charge Point to install a new certificate by sending an InstallCertificate.req.<br>2. The Charge Point responds with an InstallCertificate.conf. |
| 5 | Prerequisite(s) | n/a |
| 6 | Postcondition(s) | The new certificate was installed in the Charge Point trust store. |
| 7 | Error handling | n/a |
| 8 | Remark(s) | Even though the messages CertificateSigned.req (see use cases A02 - Update Charge Point Certificate by request of Central System and A03 - Update Charge Point Certificate initiated by the Charge Point) and InstallCertificate.req (use case M05) are both used to send certificates, their purposes are different. CertificateSigned.req is used to return the the Charge Points *own* public certificate signed by a Certificate Authority. InstallCertificate.req is used to install Root certificates.<br><br>For installing the Charge Point Certificate, see use cases A02 - Update Charge Point Certificate by request of Central System and A03 - Update Charge Point Certificate initiated by the Charge Point.<br><br>It is allowed to have multiple certificates of the same type installed. |

```mermaid
sequenceDiagram
    participant P1 as Central System
    participant P2 as Charge Point
    P1->>P2: InstallCertificate.req(certificateUse, certificate)
    P2-->>P1: InstallCertificate.conf(installCertificateStatus)
```

> *Figure 10. Install CA certificate in a Charge Point*

#### M05 - Install CA certificate in a Charge Point - Requirements

Table 29. M05 - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION |
|---|---|---|
| M05.FR.01 | After receiving an InstallCertificate.req | The Charge Point SHALL attempt to install the certificate and respond with an InstallCertificate.conf. |
| M05.FR.02 | M05.FR.01 AND<br>The installation was successful | The Charge Point SHALL indicate success by setting 'status' to 'Accepted' in the InstallCertificate.conf. |
| M05.FR.03 | M05.FR.01<br>AND<br>Current amount of install certificates >= `CertificateStoreMaxLength` | The Charge Point SHALL indicate failure (no more space to install more certificates) by setting 'status' to 'Rejected' in the InstallCertificate.conf |
| M05.FR.04 | M05.FR.01 AND<br>The installation failed | The Charge Point SHALL indicate failure by setting 'status' to 'Failed' in the InstallCertificate.conf. |
| M05.FR.06 | M05.FR.01 AND<br>The certificate is invalid and/or incorrect. | The Charge Point SHALL indicate rejection by setting 'status' to 'Rejected' in the InstallCertificate.conf. |
| M05.FR.08 | When `AdditionalRootCertificateCheck` is true | Only one certificate (plus a temporarily fallback certificate) of certificateType CentralSystemRootCertificate is allowed to be installed at a time. |
| M05.FR.09 | When `AdditionalRootCertificateCheck` is true AND<br>installing a new certificate of certificateType CentralSystemRootCertificate | The new Central System Root certificate SHALL replace the old Central System Root certificate AND the new Root Certificate MUST be signed by the old Root Certificate it is replacing |
| M05.FR.10 | M05.FR.09 AND<br>the new Central System Root certificate is NOT signed by the old Central System Root certificate | The Charge Point SHALL NOT install the new Central System Root Certificate and respond with status *Rejected*. |
| M05.FR.11 | M05.FR.09 AND<br>the new Central System Root certificate is signed by the old Central System Root certificate | The Charge Point SHALL install the new Central System Root Certificate AND temporarily keep the old Central System Root certificate as a fallback certificate AND respond with status *Accepted* |
| M05.FR.12 | M05.FR.11 AND<br>the Charge Point successfully connected to the Central System using the new Central System Root certificate | The Charge Point SHALL remove the old Central System Root (fallback) certificate. |
| M05.FR.13 | M05.FR.11 AND<br>The Charge Point is attempting to reconnect to the Central System, but determines that the server certificate provided by the Central System is invalid when using the new Central System Root certificate to verify it | The Charge Point SHALL try to use the old Central System Root (fallback) certificate to verify the server certificate. |
| M05.FR.14 | NOT M05.FR.09 AND<br>After receiving an InstallCertificate.req for a certificate that is already present in the certificate trust store of the Charge Point | The Charge Point SHALL replace the certificate and respond with InstallCertificate.conf with *status* = `Accepted`. |

## 3. Security events/logging

### A04 - Security Event Notification

Table 30. A04 - Security Event Notification

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Security Event Notification |
| 2 | ID | A04 *(OCPP 2.0.1)* |
| 3 | Objective(s) | To inform the Central System of critical security events. |
| 4 | Description | This use case allows the Charge Point to immediately inform the Central System of changes in the system security. |
|  | Actors | Central System, Charge Point |
|  | Scenario description | 1. A *critical* security event happens.<br>2. The Charge Point sends a SecurityEventNotification.req to the Central System.<br>3. The Central System responds with SecurityEventNotification.conf to the Charge Point. |
| 5 | Prerequisite(s) | n/a |
| 6 | Postcondition(s) | The Charge Point *successfully* informed the Central System of critical security events by sending a SecurityEventNotification.req to the Central System. |
| 7 | Error handling | n/a |
| 8 | Remark(s) | A list of security related events and their 'criticality' is provided at Security Events |

```mermaid
sequenceDiagram
    participant P1 as Charge Point
    participant P2 as Central System
    P1->>P1: A security related event occurred
    Note right of P1: see section 8:<br/>Security Events
    opt critical security event
        P1->>P2: SecurityEventNotification.req()
        P2-->>P1: SecurityEventNotification.conf()
    end
```

> *Figure 11. Security Event Notification*

#### A04 - Security Event Notification - Requirements

Table 31. A04 - Security Event Notification - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION | NOTE |
|---|---|---|---|
| A04.FR.01 | When a *critical* security event happens | The Charge Point SHALL inform the Central System of the security events by sending a SecurityEventNotification.req, to the Central System. |  |
| A04.FR.02 | A04.FR.01 AND<br>the Charge Point is disconnected. | Security event notifications MUST be queued with a guaranteed delivery at the Central System. |  |
| A04.FR.03 | A04.FR.01 | The Central System SHALL confirm the receipt of the notification using the SecurityEventNotification.conf message. |  |
| A04.FR.04 | When a security event happens (also none-critical) | The Charge Point SHALL store the security event in a security log. | It is recommended to implement this in a rolling format. |

### N01 - Retrieve Log Information

Table 32. N01 - Retrieve Log Information

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Retrieve Log |
| 2 | ID | N01 *(OCPP 2.0.1)* |
| 3 | Objective(s) | To enable the Central System retrieving of log information from a Charge Point. |
| 4 | Description | This use case covers the functionality of getting log information from a Charge Point. The Central System can request a Charge Point to upload a file with log information to a given location (URL). The format of this log file is not prescribed. The Charge Point uploads a log file and gives information about the status of the upload by sending status notifications to the Central System. |
|  | Actors | Charge Point, Central System |
|  | Scenario description | 1. The Central System sends a GetLog.req to the Charge Point.<br>2. The Charge Point responds with a GetLog.conf.<br>3. The Charge Point sends a LogStatusNotification.req with the status Uploading<br>4. The Central System responds with a LogStatusNotification.conf acknowledging the status update request.<br>5. Uploading of the diagnostics files.<br>6. The Charge Point sends LogStatusNotification.req with the status *Uploaded*.<br>7. The Central System responds with LogStatusNotification.conf, acknowledging the status update request.<br>8. The Charge Point returns to *Idle* status. |
| 5 | Prerequisite(s) | - Requested information (either DiagnosticsLog or SecurityLog) is available for upload.<br>- URL to upload file to is reachable and exists. |
| 6 | Postcondition(s) | **Successful postcondition:**<br>Log file *Successfully* uploaded.<br><br>**Failure postcondition:**<br>Log file *not Successfully* uploaded and *Failed*. |
| 7 | Error handling | When the upload fails, and the transfer protocol supports "resume", it is recommended that the Charge Point tries "resume" before aborting the upload. |
| 8 | Remark(s) | When a Charge Point is requested to upload a log file, the Central System supplies in the request an URL where the Charge Point SHALL upload the file. The URL also contains the protocol which must be used to upload the file.<br><br>It is recommended that the log file is uploaded via FTP or FTPS. FTP(S) is better optimized for large binary data than HTTP. Also FTP(S) has the ability to resume uploads. In case an upload is interrupted, the Charge Point can resume uploading after the part it already has uploaded. The FTP URL is of format: *ftp:*//*User*:*password*@*host*:*port* /*path* in which the parts *User*:*password*@, :*password* or :*port* may be excluded.<br><br>The Charge Point has an optional Configuration Key that reports which file transfer protocols it supports: `SupportedFileTransferProtocols.`<br><br>The format of the log file is not prescribed.<br><br>FTP needs to be able to use Passive FTP, to be able to transverse over as much different typologies as possible. |

```mermaid
sequenceDiagram
    participant P1 as Charge Point
    participant P2 as Central System
    P2->>P1: GetLog.req(logType)
    P1-->>P2: GetLog.conf(fileName)
    Note left of P1: Uploading log file...
    P1->>P2: LogStatusNotification.req(status = Uploading, requestId = 123)
    P2-->>P1: LogStatusNotification.conf()
    Note left of P1: Uploaded log file...
    P1->>P2: LogStatusNotification.req(status = Uploaded, requestId = 123)
    P2-->>P1: LogStatusNotification.conf()
```

> *Figure 12. Sequence Diagram: Get Security Log*

#### N01 - Retrieve Log Information - Requirements

Table 33. N01 - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION | NOTE |
|---|---|---|---|
| N01.FR.01 | Upon receipt of a GetLog.req AND if the requested log information is available | The Charge Point SHALL respond with a GetLog.conf stating the name of the file and status *Accepted*. |  |
| N01.FR.02 | N01.FR.01 | The Charge Point SHALL start uploading a single log file to the specified location |  |
| N01.FR.03 | N01.FR.02<br>AND<br>The GetLog.req contained logType *SecurityLog* | The Charge Point SHALL upload its security log |  |
| N01.FR.04 | N01.FR.02<br>AND<br>The GetLog.req contained logType *DiagnosticsLog* | The Charge Point SHALL upload its diagnostics. |  |
| N01.FR.05 | When a security event happens | The Charge Point SHALL log this event in its security log. See Section 8. Security Events for a list of security events. |  |
| N01.FR.07 |  | Every LogStatusNotification.req that is sent for the upload of a specific log SHALL contain the same requestId as the GetLog.req that started this log upload. |  |
| N01.FR.08 | When uploading a log document is started | The Charge Point SHALL send a LogStatusNotification.req with status *Uploading*. |  |
| N01.FR.09 | When a log document is uploaded successfully | The Charge Point SHALL send a LogStatusNotification.req with status *Uploaded*. |  |
| N01.FR.10 | When uploading a log document failed | The Charge Point SHALL send a LogStatusNotification.req with status `UploadFailure`, `BadMessage`, `PermissionDenied` OR `NotSupportedOperation`. | It is RECOMMENDED to send the status only after all retry attempts have failed.<br>A Charge Point MAY send a new `Uploading` status upon each retry attempt. |
| N01.FR.11 | When a Charge Point is uploading a log file AND the Charge Point receives a new GetLog.req | The Charge Point SHOULD cancel the ongoing log file upload AND respond with status *AcceptedCanceled*. |  |
| N01.FR.12 |  | The field *requestId* in LogStatusNotification.req is mandatory, unless the message was triggered by an ExtendedTriggerMessage.req AND there is no log upload ongoing. |  |
| N01.FR.14 |  | It is RECOMMENDED that Charge Point and Central System support at least HTTP(s) as transport mechanism for the log file upload | HTTP transport is most likely to be supported, since it is also used for OCPP messaging. |
| N01.FR.15 |  | Charge Point SHALL at least support the Central System trust chain for secure transports |  |
| N01.FR.16 |  | It is RECOMMENDED that Charge Point supports the usual CAs provided by the operating system | The log file storage of Central System may be a cloud service operated separately from the Central System itself and not part of the Central System trustchain. |
| N01.FR.17 | When Central System requires basic authorization for the upload | Central System is RECOMMENDED to require a different basic authorization password for the upload, then the one used for OCPP connectivity. | This is to avoid leaking the OCPP password to 3rd parties if the log file storage is a different system. Basic authorization can be added to the URL as follows: <http://*username:password*@Central> System.org/logs |
| N01.FR.18 |  | Is is RECOMMENDED that Central System accepts both PUT and POST requests for uploads from Charge Point. |  |
| N01.FR.19 | When Charge Point uses a HTTP(s) POST request to upload the log file | Charge Point SHALL provide at least the following attributes: `Content-Type:` (e.g. application/octet-stream) and `Content- Disposition:` with a specification of the filename. | For example: Content-Type: application/octet- stream Content- Disposition: form- data; name="uploadedfile"; filename="logfile_20210420.zip" |
| N01.FR.20 | N01.FR.12 AND<br>Charge Point cancels the log file upload | The Charge Point SHALL send a LogStatusNotification.req with *status* = `AcceptedCanceled`. | N01.FR.12 is a "SHOULD" requirement. Only send status notification when requirement is executed. |
| N01.FR.21 | N01.FR.18 AND<br>the GetLog.req *log.remoteLocation* string ends with a slash character ("/") | The Charge Point SHALL append the filename that it returned in the GetLog.conf filename field to this string. |  |
| N01.FR.22 | N01.FR.18 AND<br>the file to upload exceeds the threshold of 1MB (1024 \* 1024 bytes) | The Charge Point MAY include the "Expect: 100-continue" header in the HTTP PUT request. | This gives the server a chance to deny the request before a lot of data is sent. |
| N01.FR.23 | N01.FR.18 | The Charge Point MAY implement a mechanism to resume HTTP uploads, if it can identify whether the upload server supports the same mechanism. | At the time of this writing, no official HTTP resume mechanism existed, only vendor-specific solutions and an IETF draft, which were not aligned. |

## 4. Secure firmware update

### L01 - Secure Firmware Update

Table 34. L01 - Secure Firmware Update

| NO. | TYPE | DESCRIPTION |
|---|---|---|
| 1 | Name | Secure Firmware Update |
| 2 | ID | L01 |
| 3 | Objective(s) | Download and install a Secure firmware update. |
| 4 | Description | Illustrate how a Charge Point processes a Secure firmware update. |
|  | Actors | Central System, Charge Point |
|  | Scenario description | 1. The Central System sends a SignedUpdateFirmware.req message that contains the location of the firmware, the time after which it should be retrieved, and information on how many times the Charge Point should retry downloading the firmware.<br>2. The Charge Point verifies the validity of the certificate against the Manufacturer root certificate.<br>3. If the certificate is not valid and the retrieveDateTime has passed or could not be verified, the Charge Point aborts the firmware update process and sends a SignedUpdateFirmware.conf with status InvalidCertificate (or status RevokedCertificate when the certificate has been revoked) and a SecurityEventNotification.req with the security event InvalidFirmwareSigningCertificate.<br>If the certificate is valid, the Charge Point starts downloading the firmware, and sends a SignedFirmwareStatusNotification.req with status Downloading.<br>4. If the Firmware successfully downloaded, the Charge Point sends a SignedFirmwareStatusNotification.req with status Downloaded.<br>Otherwise, it sends a SignedFirmwareStatusNotification.req with status DownloadFailed.<br>5. If the verification is successful and the retrieveDateTime has passed, the Charge Point sends a SignedFirmwareStatusNotification.req with status Installing.<br>If the verification of the firmware fails or if a signature is missing entirely, the Charge Point sends a SignedFirmwareStatusNotification.req with status InvalidSignature and a SecurityEventNotification.req with the security event InvalidFirmwareSignature.<br>6. If the installation is successful, the Charge Point sends a SignedFirmwareStatusNotification.req with status Installed.<br>Otherwise, it sends a SignedFirmwareStatusNotification.req with status InstallationFailed. |
| 5 | Prerequisite(s) | The Charge Point Manufacturer provided a firmware update, signing certificate and signature. |
| 6 | Postcondition(s) | **Successful postcondition:**<br>The firmware is updated and the Charge Point is in *Installed* status.<br>**Failure postconditions:**<br>The certificate is not valid or could not be verified and the Charge Point is in *InvalidCertificate* status. Downloading the firmware failed and the Charge Point is in *DownloadFailed* status.<br>The verification of the firmware’s digital signature failed and the Charge Point is in *InvalidSignature* status.<br>The installation of the firmware is not successful and the Charge Point is in *InstallationFailed* status. |
| 7 | Error handling | n/a |
| 8 | Remark(s) | Measures SHOULD be taken to secure the firmware when it is stored on a server or workstation.<br><br>The Charge Point has a required Configuration Key that reports which file transfer protocols it supports: `SupportedFileTransferProtocols`<br><br>The requirements for the Firmware Signing Certificate are described in the: Certificate Properties section.<br><br>The manufacturer SHALL NOT use intermediate certificates for the firmware signing certificate in the Charge Point.<br><br>FTP needs to be able to use Passive FTP, to be able to transverse over as much different typologies as possible. |

```mermaid
sequenceDiagram
    participant P1 as Charge Point
    participant P2 as Central System
    P2->>P1: SignedUpdateFirmware.req(requestId = 123)
    P1->>P1: Verify certificate
    P1-->>P2: SignedUpdateFirmware.conf()
    Note left of P1: Waiting for retrieveDate...
    P1->>P2: SignedFirmwareStatusNotification.req(status = Downloading, requestId = 123)
    P2-->>P1: SignedFirmwareStatusNotification.conf()
    P1->>P1: Download firmware
    Note left of P1: Downloading firmware...
    P1->>P2: SignedFirmwareStatusNotification.req(status = Downloaded, requestId = 123)
    P2-->>P1: SignedFirmwareStatusNotification.conf()
    P1->>P1: Verify signature
    P1->>P2: SignedFirmwareStatusNotification.req(status = SignatureVerified, requestId = 123)
    P2-->>P1: SignedFirmwareStatusNotification.conf()
    Note left of P1: Waiting for transactions to finish...
    alt reboot required before installing firmware
        Note right of P2: It is not fixed in what order the<br/>SignedFirmwareStatusNotification.req<br/>messages are sent and in what order<br/>rebooting takes place.
        P1->>P2: SignedFirmwareStatusNotification.req(status = InstallRebooting, requestId = 123)
        P2-->>P1: SignedFirmwareStatusNotification.conf()
        opt
            P2->>P1: Reset.req(Soft)
            P1-->>P2: Reset.req(Accepted)
        end
        P1->>P1: Reboot
        Note left of P1: Rebooting...
        P1->>P2: SignedFirmwareStatusNotification.req(status = Installing, requestId = 123)
        P2-->>P1: SignedFirmwareStatusNotification.conf()
        P1->>P1: Install firmware
        Note left of P1: Installing...
    else no reboot required
        P1->>P2: SignedFirmwareStatusNotification.req(Status = Installing, requestId = 123)
        P2-->>P1: SignedFirmwareStatusNotification.conf()
        P1->>P1: Install firmware
        Note left of P1: Installing...
    end
    P1->>P2: SignedFirmwareStatusNotification.req(status = Installed, requestId = 123)
    P2-->>P1: SignedFirmwareStatusNotification.conf()
```

> *Figure 13. Sequence diagram secure firmware upgrade (happy flow)*

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> VerifyingCertificate
    VerifyingCertificate --> InvalidCertificate: No valid certificate
    VerifyingCertificate --> Downloading: Valid certificate
    Downloading --> DownloadFailed: Firmware not downloaded
    Downloading --> VerifyingSignature: Firmware Downloaded
    VerifyingSignature --> InvalidSignature: No valid signature
    VerifyingSignature --> Installing: Valid Firmware Signature
    Installing --> InstallationFailed: Installation failed
    Installing --> Installed: Installation successful
```

> *Figure 14. Firmware update process*

#### L01 - Secure Firmware Update - Requirements

Table 35. L01 - Requirements

| ID | PRECONDITION | REQUIREMENT DEFINITION | NOTE |
|---|---|---|---|
| L01.FR.01 | Whenever the Charge Point enters a new state in the firmware update process. | The Charge Point SHALL send a SignedFirmwareStatusNotification.req message to the Central System with this new status. What reason to use is described in the description of FirmwareStatusEnumType. |  |
| L01.FR.02 | When the Charge Point enters the Invalid Certificate state in the firmware process. | The Charge Point SHALL send a SecurityEventNotification.req message to the Central System with the security event InvalidFirmwareSigningCertificate. |  |
| L01.FR.03 | When the Charge Point enters the Invalid Signature state. | The Charge Point SHALL send a SecurityEventNotification.req message to the Central System with the security event InvalidFirmwareSignature. |  |
| L01.FR.04 | When the Charge Point has successfully downloaded the new firmware | The signature SHALL be validated, by calculating the signature over the entire firmware file using the RSA-PSS or ECSchnorr algorithm for signing, and the SHA256 algorithm for calculating hash values. |  |
| L01.FR.05 | L01.FR.04 AND<br>installDateTime is not set | The Charge Point SHALL install the new firmware as soon as it is able to. |  |
| L01.FR.06 | L01.FR.05<br>AND<br>The Charge Point has ongoing transactions<br>AND<br>When it is not possible to start installation of firmware while a transaction is ongoing | The Charge Point SHALL wait until all transactions have ended, before commencing installation. |  |
| L01.FR.07 | L01.FR.06 | The Charge Point SHALL set all connectors that are not in use to UNAVAILABLE while the Charge Point waits for the ongoing transactions to end. Until the firmware is installed, any connector that becomes available SHALL be set to UNAVAILABLE. |  |
| L01.FR.08 |  | It is RECOMMENDED that the firmware is sent encrypted to the Charge Point. This can either be done by using a secure protocol (such as HTTPS, SFTP, or FTPS) to send the firmware, or by encrypting the firmware itself before sending it. |  |
| L01.FR.09 |  | Firmware updates SHALL be digitally protected to ensure authenticity and to provide proof of origin. | This protection is achieved by applying a digital signature over the hash value of the firmware image. Ideally, this signature is already computed by the manufacturer. This way proof of origin of the firmware image can be tracked back to the original author of the firmware. |
| L01.FR.10 |  | Every SignedFirmwareStatusNotification.req that is sent for a specific firmware update SHALL contain the same requestId as the SignedUpdateFirmware.req that started this firmware update. |  |
| L01.FR.11 |  | For security purposes the Central System SHALL include the Firmware Signing certificate (see Keys used in OCPP) in the SignedUpdateFirmware.req. |  |
| L01.FR.12 |  | For verifying the certificate (see Certificate Hierarchy) use the rules for X.509 certificates [9]. The Charge Point MUST verify the file’s digital signature using the Firmware Signing certificate. |  |
| L01.FR.13 | When the Charge Point does not start downloading firmware, because it is busy charging or because *retrieveDateTime* is in the future | The Charge Point SHALL send a SignedFirmwareStatusNotification.req with status DownloadScheduled. |  |
| L01.FR.14 | When the Charge Point enters the Download Paused state. | The Charge Point SHALL send a SignedFirmwareStatusNotification.req with status DownloadPaused. | For example when the Charge Point has tasks with higher priorities. |
| L01.FR.15 | When a Charge Point needs to reboot before installing the downloaded firmware. | The Charge Point SHALL send a SignedFirmwareStatusNotification.req with status InstallRebooting, before rebooting. |  |
| L01.FR.16 | L01.FR.04 AND<br>When installDateTime is set to a future date-time | The Charge Point SHALL send a SignedFirmwareStatusNotification.req with status InstallScheduled and install the firmware at the specified installation time. |  |
| L01.FR.17 | L01.FR.16 AND<br>current DateTime >= InstallDateTime | The Charge Point SHALL install the new firmware as soon as it is able to. |  |
| L01.FR.18 | L01.FR.17 AND<br>The Charge Point has ongoing transactions AND<br>It is not possible to continue charging during installation of firmware | The Charge Point SHALL wait until all transactions have ended, before commencing installation. |  |
| L01.FR.19 | L01.FR.18 | The Charge Point SHALL set all connectors that are not in use to UNAVAILABLE while the Charge Point waits for the ongoing transactions to end. Until the firmware is installed, any connector that becomes available SHALL be set to UNAVAILABLE. |  |
| L01.FR.20 | When the Charge Point receives a UpdateFirmware.req (the original OCPP 1.6 message) | The Charge Point SHALL respond with a WebSocket RPC CALLERROR NotSupported, and the Charge Point SHALL NOT start the Firmware Update process. |  |
| L01.FR.21 |  | The field requestId in SignedFirmwareStatusNotification.req is mandatory, unless *status* = `Idle`. |  |
| L01.FR.22 | When the Charge Point needs to reboot during a firmware update AND<br>the bootloader is unable to send OCPP messages | The Charge Point MAY omit the SignedFirmwareStatusNotification.req (status=Installing) message. |  |
| L01.FR.23 | When the Charge Point receives an SignedUpdateFirmware.req | The Charge Point SHALL validate the certificate before accepting the message. |  |
| L01.FR.24 | L01.FR.23 AND<br>the certificate is invalid | The Charge Point SHALL respond with SignedUpdateFirmware.conf (status=InvalidCertificate). |  |
| L01.FR.25 | L01.FR.23 AND<br>the certificate is revoked | The Charge Point SHALL respond with SignedUpdateFirmware.conf (status=RevokedCertificate). |  |
| L01.FR.26 | When a Charge Point is installing new Firmware OR is going to install new Firmware, but has received an SignedUpdateFirmware.req command to install it at a later time AND the Charge Point receives a new SignedUpdateFirmware.req | The Charge Point SHOULD cancel the ongoing firmware update AND respond with status *AcceptedCanceled*. | The Charge Point SHOULD NOT first check if the new firmware file exists, this way the Central System will be able to cancel an ongoing firmware update without starting a new one.<br>The Charge Point may send a SignedFirmwareStatusNotification.req with *status* `DownloadFailed` or `InstallationFailed` for the firmware update that has now been canceled. |
| L01.FR.27 | L01.FR.26 AND<br>the Charge Point is unable to cancel the installation | The Charge Point MAY respond with status *Rejected*. |  |
| L01.FR.28 | Charge Point receives a ExtendedTriggerMessage.req for `FirmwareStatusNotification` AND<br>last sent SignedFirmwareStatusNotification.req had *status* = `Installed` | Charge Point SHALL return a SignedFirmwareStatusNotification.req with *status* = `Idle`. |  |
| L01.FR.29 | Charge Point receives a ExtendedTriggerMessage.req for `FirmwareStatusNotification` AND<br>last sent SignedFirmwareStatusNotification.req had *status* <> `Installed` | Charge Point SHALL return a SignedFirmwareStatusNotification.req with the last sent *status*. |  |
| L01.FR.30 | If the verification of the new firmware (e.g. using a checksum or some other means) fails | The Charge Point SHALL send a SignedFirmwareStatusNotification.req with status `InstallVerificationFailed` |  |
| L01.FR.31 | When the Charge Point has failed all retry attempts to download the firmware. | The Charge Point SHALL send a SignedFirmwareStatusNotification.req with status `DownloadFailed`. | A Charge Point MAY send a new `Downloading` status upon each retry attempt. |
| L01.FR.32 | When the Charge Point has successfully installed and activated the new firmware | The Charge Point SHALL send a SignedFirmwareStatusNotification.req with status `Installed`. | Activation of the new firmware may involve a reboot. |
| L01.FR.33 | L01.FR.32 | The Charge Point SHALL send a SecurityEventNotification.req message with *type* = `FirmwareUpdated`. |  |
| L01.FR.34 | When a Charge Point has successfully installed the new firmware AND<br>the Charge Point needs to reboot before activating the new firmware | The Charge Point SHALL either:<br>(a) send an optional SignedFirmwareStatusNotification.req with *status* = `InstallRebooting` before rebooting and send a mandatory SignedFirmwareStatusNotification.req with *status* = `Installed` by the newly activated firmware, or<br>(b) only send a SignedFirmwareStatusNotification.req with status set to `Installed` without reporting the reboot and activation of the new firmware. | Option (a) is preferred, because it notifies Central System of an upcoming reboot of the Charge Point, and the final *status* = `Installed` is sent by the new firmware image, so that Central System can be sure that the new firmware is active. This is not guaranteed by option (b) when rebooting of the new firmware should fail. |
| L01.FR.35 | L01.FR.05<br>AND<br>The Charge Point has ongoing transactions<br>AND<br>a reboot is needed to activate the installed firmware | The Charge Point SHALL wait until all transactions have ended, before activating the installed firmware. | E.g. in case of A/B firmware updates.<br><br>To notify the CSMS when the new firmware is active it is recommended to follow the flow of option (a) in L01.FR.34. |
| L01.FR.36 | L01.FR.04 AND<br>*installDateTime* is not set AND Charge Point is waiting for a transaction to finish | The Charge Point MAY send a SignedFirmwareStatusNotification.req with status InstallScheduled. | The case where *installDateTime* is set is covered by L01.FR.16. |

## 5. Messages

To add the functionality needed for this WhitePaper, a couple of messages have been added from OCPP 2.0.1. Most have
their original name from OCPP 2.0.1. Others have a modified name, because they have been modified between 1.6 and 2.0.1.
The messages that have been renamed, are marked as such.

### 5.1. CertificateSigned.req

This contains the field definition of the CertificateSigned.req PDU sent by the Central System to the Charge Point.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| certificateChain | string[0..10000] | 1..1 | Required. The signed PEM encoded X.509 certificates. This can also contain the necessary sub CA certificates. The maximum size of this field is be limited by the configuration key: `CertificateSignedMaxSize`. |

### 5.2. CertificateSigned.conf

This contains the field definition of the CertificateSigned.conf PDU sent by the Charge Point to the Central System in
response to a CertificateSigned.req.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | CertificateSignedStatusEnumType | 1..1 | Required. Returns whether certificate signing has been accepted, otherwise rejected. |

### 5.3. DeleteCertificate.req

Used by the Central System to request deletion of an installed certificate on a Charge Point.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| certificateHashData | CertificateHashDataType | 1..1 | Required. Indicates the certificate of which deletion is requested. |

### 5.4. DeleteCertificate.conf

Response to a DeleteCertificate.req.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | DeleteCertificateStatusEnumType | 1..1 | Required. Charge Point indicates if it can process the request. |

### 5.5. ExtendedTriggerMessage.req

This contains the field definition of the ExtendedTriggerMessage.req PDU sent by the Central System to the Charge Point.

This message is based on the OCPP 2.0.1 TriggerMessageRequest, it has been renamed to: ExtendedTriggerMessage.req,
because the original name conflicts with the TriggerMessage.req from OCPP 1.6.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| requestedMessage | MessageTriggerEnumType | 1..1 | Required. Type of the message to be triggered. |
| connectorId | integer<br>connectorId > 0 | 0..1 | Optional. Only filled in when request applies to a specific connector. |

### 5.6. ExtendedTriggerMessage.conf

This contains the field definition of the ExtendedTriggerMessage.conf PDU sent by the Charge Point to the Central System
in response to ExtendedTriggerMessage.req.

This message is based on the OCPP 2.0.1 TriggerMessageResponse, it has been renamed to: ExtendedTriggerMessage.conf,
because the original name conflicts with the TriggerMessage.conf from OCPP 1.6.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | TriggerMessageStatusEnumType | 1..1 | Required. Indicates whether the Charge Point will send the requested notification or not. |

### 5.7. GetInstalledCertificateIds.req

Used by the Central System to request an overview of the installed certificates on a Charge Point.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| certificateType | CertificateUseEnumType | 1..1 | Required. Indicates the type of certificates requested. |

### 5.8. GetInstalledCertificateIds.conf

Response to a GetInstalledCertificateIDs.req.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | GetInstalledCertificateStatusEnumType | 1..1 | Required. Charge Point indicates if it can process the request. |
| certificateHashData | CertificateHashDataType | 0..\* | Optional. The Charge Point includes the Certificate information for each available certificate. |

### 5.9. GetLog.req

This contains the field definition of the GetLog.req PDU sent by the Central System to the Charge Point.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| logType | LogEnumType | 1..1 | Required. This contains the type of log file that the Charge Point should send. |
| requestId | integer | 1..1 | Required. The Id of this request |
| retries | integer | 0..1 | Optional. This specifies how many times the Charge Point must try to upload the log before giving up. If this field is not present, it is left to Charge Point to decide how many times it wants to retry. |
| retryInterval | integer | 0..1 | Optional. The interval in seconds after which a retry may be attempted. If this field is not present, it is left to Charge Point to decide how long to wait between attempts. |
| log | LogParametersType | 1..1 | Required. This field specifies the requested log and the location to which the log should be sent. |

### 5.10. GetLog.conf

This contains the field definition of the GetLog.conf PDU sent by the Charge Point to the Central System in response to
a GetLog.req.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | LogStatusEnumType | 1..1 | Required. This field indicates whether the Charge Point was able to accept the request. |
| filename | string[0..255] | 0..1 | Optional. This contains the name of the log file that will be uploaded. This field is not present when no logging information is available. |

### 5.11. InstallCertificate.req

Used by the Central System to request installation of a certificate on a Charge Point.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| certificateType | CertificateUseEnumType | 1..1 | Required. Indicates the certificate type that is sent. |
| certificate | string[0..5500] | 1..1 | Required. An PEM encoded X.509 certificate. |

### 5.12. InstallCertificate.conf

The response to a InstallCertificate.req, sent by the Charge Point to the Central System.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | CertificateStatusEnumType | 1..1 | Required. Charge Point indicates if installation was successful. |

### 5.13. LogStatusNotification.req

This contains the field definition of the LogStatusNotification.req PDU sent by the Charge Point to the Central System.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | UploadLogStatusEnumType | 1..1 | Required. This contains the status of the log upload. |
| requestId | integer | 0..1 | Optional. The request id that was provided in the GetLog.req that started this log upload. |

### 5.14. LogStatusNotification.conf

This contains the field definition of the LogStatusNotification.conf PDU sent by the Central System to the Charge Point
in response to LogStatusNotification.req.

No fields are defined.

### 5.15. SecurityEventNotification.req

Sent by the Charge Point to the Central System in case of a security event.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| type | string[50] | 1..1 | Required. Type of the security event (See list of currently known security events) |
| timestamp | dateTime | 1..1 | Required. Date and time at which the event occurred. |
| techInfo | string[0..255] | 0..1 | Additional information about the occurred security event. |

### 5.16. SecurityEventNotification.conf

Sent by the Central System to the Charge Point to confirm the receipt of a SecurityEventNotification.req message.

No fields are defined.

### 5.17. SignCertificate.req

Sent by the Charge Point to the Central System to request that the Certificate Authority signs the public key into a
certificate.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| csr | string[0..5500] | 1..1 | Required. The Charge Point SHALL send the public key in form of a Certificate Signing Request (CSR) as described in RFC 2986 [14] and then PEM encoded, using the SignCertificate.req message. |

### 5.18. SignCertificate.conf

Sent by the Central System to the Charge Point in response to the SignCertificate.req message.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | GenericStatusEnumType | 1..1 | Required. Specifies whether the Central System can process the request. |

### 5.19. SignedFirmwareStatusNotification.req

This contains the field definition of the SignedFirmwareStatusNotification.req PDU sent by the Charge Point to the
Central System.

This is the OCPP 2.0.1 FirmwareStatusNotificationRequest, it has been renamed to SignedFirmwareStatusNotification.req,
because the original name conflicts with the FirmwareStatusNotification.req from OCPP 1.6.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | FirmwareStatusEnumType | 1..1 | Required. This contains the progress status of the firmware installation. |
| requestId | integer | 0..1 | Optional. The request id that was provided in the SignedUpdateFirmware.req that started this firmware update. This field is mandatory, unless the message was triggered by a TriggerMessage.req or the ExtendedTriggerMessage.req AND there is no firmware update ongoing. |

### 5.20. SignedFirmwareStatusNotification.conf

This contains the field definition of the SignedFirmwareStatusNotification.conf PDU sent by the Central System to the
Charge Point in response to a SignedFirmwareStatusNotification.req.

This is the OCPP 2.0.1 FirmwareStatusNotificationResponse, it is renamed to: SignedFirmwareStatusNotification.conf,
because the original name conflicts with the FirmwareStatusNotification.conf from OCPP 1.6.

No fields are defined.

### 5.21. SignedUpdateFirmware.req

This contains the field definition of the SignedUpdateFirmware.req PDU sent by the Central System to the Charge Point.

This is the OCPP 2.0.1 UpdateFirmwareRequest, it is renamed to SignedUpdateFirmware.req, it is renamed because the
original name conflicts with the UpdateFirmware.req from OCPP 1.6.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| retries | integer | 0..1 | Optional. This specifies how many times Charge Point must try to download the firmware before giving up. If this field is not present, it is left to Charge Point to decide how many times it wants to retry. |
| retryInterval | integer | 0..1 | Optional. The interval in seconds after which a retry may be attempted. If this field is not present, it is left to Charge Point to decide how long to wait between attempts. |
| requestId | integer | 1..1 | Required. The Id of this request |
| firmware | FirmwareType | 1..1 | Required. Specifies the firmware to be updated on the Charge Point. |

### 5.22. SignedUpdateFirmware.conf

This contains the field definition of the SignedUpdateFirmware.conf PDU sent by the Charge Point to the Central System
in response to an SignedUpdateFirmware.req.

This is the OCPP 2.0.1 UpdateFirmwareResponse, it is renamed to SignedUpdateFirmware.conf, it is renamed because the
original name conflicts with the UpdateFirmware.req from OCPP 1.6.

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| status | UpdateFirmwareStatusEnumType | 1..1 | Required. This field indicates whether the Charge Point was able to accept the request. |

## 6. Datatypes

### 6.1. CertificateHashDataType

Class

CertificateHashDataType is used by: DeleteCertificate.req, GetInstalledCertificateIds.conf

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| hashAlgorithm | HashAlgorithmEnumType | 1..1 | Required. Used algorithms for the hashes provided. |
| issuerNameHash | CiString128Type | 1..1 | Required. The hash of the issuer’s distinguished name (DN), that must be calculated over the DER encoding of the issuer’s name field in the certificate being checked. The hash is represented in hexbinary format (i.e. each byte is represented by 2 hexadecimal digits).<br><br>Please refer to the OCSP specification: RFC6960 [15]. |
| issuerKeyHash | CiString128Type | 1..1 | Required. The hash of the DER encoded public key: the value (excluding tag and length) of the subject public key field in the issuer’s certificate. The hash is represented in hexbinary format (i.e. each byte is represented by 2 hexadecimal digits).<br><br>Please refer to the OCSP specification: RFC6960 [15]. |
| serialNumber | CiString40Type | 1..1 | Required. The serial number as a hexadecimal string without leading zeroes (and *without* the prefix *0x*).<br>For example: the serial number with decimal value 4095 will be represented as “FFF”.<br><br>Please note: The serial number of a certificate is a non-negative integer of at most 20 bytes. Since this is too large to be handled as a number in many system, it is represented as a string that contains the hexadecimal representation of this number. The string shall not have any leading zeroes. |

### 6.2. CertificateSignedStatusEnumType

Enumeration

CertificateSignedStatusEnumType is used by: CertificateSigned.conf

| VALUE | DESCRIPTION |
|---|---|
| Accepted | Signed certificate is valid. |
| Rejected | Signed certificate is invalid. |

### 6.3. CertificateStatusEnumType

Enumeration

Status of the certificate.

CertificateStatusEnumType is used by: InstallCertificate.conf

| VALUE | DESCRIPTION |
|---|---|
| Accepted | The installation of the certificate succeeded. |
| Failed | The certificate is valid and correct, but there is another reason the installation did not succeed. |
| Rejected | The certificate is invalid and/or incorrect OR the CPO tries to install more certificates than allowed. |

### 6.4. CertificateUseEnumType

Enumeration

CertificateUseEnumType is used by: GetInstalledCertificateIds.req, InstallCertificate.req

| VALUE | DESCRIPTION |
|---|---|
| CentralSystemRootCertificate | Root certificate, used by the CA to sign the Central System and Charge Point certificate. |
| ManufacturerRootCertificate | Root certificate for verification of the Manufacturer certificate. |

### 6.5. CiString40Type

Type

Generic case insensitive string of 40 characters.

| FIELD TYPE | DESCRIPTION |
|---|---|
| CiString[40] | String is case insensitive. |

### 6.6. CiString128Type

Type

Generic case insensitive string of 128 characters.

| FIELD TYPE | DESCRIPTION |
|---|---|
| CiString[128] | String is case insensitive. |

### 6.7. DeleteCertificateStatusEnumType

Enumeration

DeleteCertificateStatusEnumType is used by: DeleteCertificate.conf

| VALUE | DESCRIPTION |
|---|---|
| Accepted | Normal successful completion (no errors). |
| Failed | Processing failure. |
| NotFound | Requested resource not found. |

### 6.8. FirmwareStatusEnumType

Enumeration

Status of a firmware download.

A value with "Intermediate state" in the description, is an intermediate state, update process is not finished.

A value with "Failure end state" in the description, is an end state, update process has stopped, update failed.

A value with "Successful end state" in the description, is an end state, update process has stopped, update successful.

FirmwareStatusEnumType is used by: SignedFirmwareStatusNotification.req

| VALUE | DESCRIPTION |
|---|---|
| Downloaded | Intermediate state. New firmware has been downloaded by Charge Point. |
| DownloadFailed | Failure end state. Charge Point failed to download firmware. |
| Downloading | Intermediate state. Firmware is being downloaded. |
| DownloadScheduled | Intermediate state. Downloading of new firmware has been scheduled. |
| DownloadPaused | Intermediate state. Downloading has been paused. |
| Idle | Charge Point is not performing firmware update related tasks. Status Idle SHALL only be used as in a SignedFirmwareStatusNotification.req that was triggered by ExtendedTriggerMessage.req. |
| InstallationFailed | Failure end state. Installation of new firmware has failed. |
| Installing | Intermediate state. Firmware is being installed. |
| Installed | Successful end state. New firmware has successfully been installed in Charge Point. |
| InstallRebooting | Intermediate state. Charge Point is about to reboot to activate new firmware. This status MAY be omitted if a reboot is an integral part of the installation and cannot be reported separately. |
| InstallScheduled | Intermediate state. Installation of the downloaded firmware is scheduled to take place on installDateTime given in SignedUpdateFirmware.req. |
| InstallVerificationFailed | Failure end state. Verification of the new firmware (e.g. using a checksum or some other means) has failed and installation will not proceed. (Final failure state) |
| InvalidSignature | Failure end state. The firmware signature is not valid. |
| SignatureVerified | Intermediate state. Provide signature successfully verified. |

### 6.9. FirmwareType

Class

Represents a copy of the firmware that can be loaded/updated on the Charge Point.

FirmwareType is used by: SignedUpdateFirmware.req

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| location | string[0..512] | 1..1 | Required. URI defining the origin of the firmware. |
| retrieveDateTime | dateTime | 1..1 | Required. Date and time at which the firmware shall be retrieved. |
| installDateTime | dateTime | 0..1 | Optional. Date and time at which the firmware shall be installed. |
| signingCertificate | string[0..5500] | 1..1 | Required. Certificate with which the firmware was signed. PEM encoded X.509 certificate. |
| signature | string[0..800] | 1..1 | Required. Base64 encoded firmware signature. |

### 6.10. GenericStatusEnumType

Enumeration

Generic message response status

| VALUE | DESCRIPTION |
|---|---|
| Accepted | Request has been accepted and will be executed. |
| Rejected | Request has not been accepted and will not be executed. |

### 6.11. GetInstalledCertificateStatusEnumType

Enumeration

GetInstalledCertificateStatusEnumType is used by: GetInstalledCertificateIds.conf

| VALUE | DESCRIPTION |
|---|---|
| Accepted | Normal successful completion (no errors). |
| NotFound | Requested certificate not found. |

### 6.12. HashAlgorithmEnumType

Enumeration

HashAlgorithmEnumType is used by: CertificateHashDataType

| VALUE | DESCRIPTION |
|---|---|
| SHA256 | SHA-256 hash algorithm. |
| SHA384 | SHA-384 hash algorithm. |
| SHA512 | SHA-512 hash algorithm. |

### 6.13. LogEnumType

Enumeration

LogEnumType is used by: GetLog.req

| VALUE | DESCRIPTION |
|---|---|
| DiagnosticsLog | This contains the field definition of a diagnostics log file |
| SecurityLog | Sent by the Central System to the Charge Point to request that the Charge Point uploads the security log. |

### 6.14. LogParametersType

Class

Class for detailed information the retrieval of logging entries.

LogParametersType is used by: GetLog.req

| FIELD NAME | FIELD TYPE | CARD. | DESCRIPTION |
|---|---|---|---|
| remoteLocation | string[0..512] | 1..1 | Required. The URL of the location at the remote system where the log should be stored. |
| oldestTimestamp | dateTime | 0..1 | Optional. This contains the date and time of the oldest logging information to include in the diagnostics. |
| latestTimestamp | dateTime | 0..1 | Optional. This contains the date and time of the latest logging information to include in the diagnostics. |

### 6.15. LogStatusEnumType

Enumeration

LogStatusEnumType is used by: GetLog.conf

| VALUE | DESCRIPTION |
|---|---|
| Accepted | Accepted this log upload. This does not mean the log file is uploaded is successfully, the Charge Point will now start the log file upload. |
| Rejected | Log update request rejected. |
| AcceptedCanceled | Accepted this log upload, but in doing this has canceled an ongoing log file upload. |

### 6.16. MessageTriggerEnumType

Enumeration

Type of request to be triggered by trigger messages.

MessageTriggerEnumType is used by: ExtendedTriggerMessage.req

| VALUE | DESCRIPTION |
|---|---|
| BootNotification | To trigger BootNotification.req. |
| LogStatusNotification | To trigger LogStatusNotification.req. |
| FirmwareStatusNotification | To trigger SignedFirmwareStatusNotification.req (So the status of the secure firmware update introduced in this document). |
| Heartbeat | To trigger Heartbeat.req. |
| MeterValues | To trigger MeterValues.req. |
| SignChargePointCertificate | To trigger a SignCertificate.req with certificateType: ChargePointCertificate. |
| StatusNotification | To trigger SatusNotification.req. |

### 6.17. TriggerMessageStatusEnumType

Enumeration

TriggerMessageStatusEnumType is used by: ExtendedTriggerMessage.conf

| VALUE | DESCRIPTION |
|---|---|
| Accepted | Requested message will be sent. |
| Rejected | Requested message will not be sent. |
| NotImplemented | Requested message cannot be sent because it is either not implemented or unknown. |

### 6.18. UpdateFirmwareStatusEnumType

Enumeration

UpdateFirmwareStatusEnumType is used by: SignedUpdateFirmware.conf

| VALUE | DESCRIPTION |
|---|---|
| Accepted | Accepted this firmware update request. This does not mean the firmware update is successful, the Charge Point will now start the firmware update process. |
| Rejected | Firmware update request rejected. |
| AcceptedCanceled | Accepted this firmware update request, but in doing this has canceled an ongoing firmware update. |
| InvalidCertificate | The certificate is invalid. |
| RevokedCertificate | Failure end state. The Firmware Signing certificate has been revoked. |

### 6.19. UploadLogStatusEnumType

Enumeration

UploadLogStatusEnumType is used by: LogStatusNotification.req

| VALUE | DESCRIPTION |
|---|---|
| BadMessage | A badly formatted packet or other protocol incompatibility was detected. |
| Idle | The Charge Point is not uploading a log file. Idle SHALL only be used when the message was triggered by a ExtendedTriggerMessage.req. |
| NotSupportedOperation | The server does not support the operation |
| PermissionDenied | Insufficient permissions to perform the operation. |
| Uploaded | File has been uploaded successfully. |
| UploadFailure | Failed to upload the requested file. |
| Uploading | File is being uploaded. |

## 7. Configuration Keys

### 7.1. AdditionalRootCertificateCheck

| Required/optional | optional |
|---|---|
| Accessibility | R |
| Type | boolean |
| Description | When set to true, only one certificate (plus a temporarily fallback certificate) of certificateType CentralSystemRootCertificate is allowed to be installed at a time. When installing a new Central System Root certificate, the new certificate SHALL replace the old one AND the new Central System Root Certificate MUST be signed by the old Central System Root Certificate it is replacing. This configuration key is required unless only "security profile 1 - Unsecured Transport with Basic Authentication" is implemented. Please note that security profile 1 SHOULD only be used in trusted networks.<br><br>*Note: When using this additional security mechanism please be aware that the Charge Point needs to perform a full certificate chain verification when the new Central System Root certificate is being installed. However, once the old Central System Root certificate is set* *as the fallback certificate, the Charge Point needs to perform a partial certificate chain verification when verifying the server certificate during the TLS handshake. Otherwise the verification will fail once the old Central System Root (fallback) certificate is either expired or* *removed.* |

### 7.2. AuthorizationKey

| Required/optional | optional |
|---|---|
| Accessibility | W |
| Type | String |
| Description | The basic authentication password is used for HTTP Basic Authentication, minimal length: 16 bytes.<br>It is strongly advised to be randomly generated binary to get maximal entropy. Hexadecimal represented (20 bytes maximum, represented as a string of up to 40 hexadecimal digits).<br>This configuration key is write-only, so that it cannot be accidentally stored in plaintext by the Central System when it reads out all configuration keys.<br>This configuration key is required unless only "security profile 3 - TLS with client side certificates" is implemented. |

### 7.3. CertificateSignedMaxChainSize

| Required/optional | optional |
|---|---|
| Accessibility | R |
| Type | integer |
| Description | This configuration key can be used to limit the size of the 'certificateChain' field from the CertificateSigned.req PDU. The value of this configuration key has a maximum limit of 10.000 characters. |

### 7.4. CertificateStoreMaxLength

| Required/optional | optional |
|---|---|
| Accessibility | R |
| Type | integer |
| Description | Maximum number of Root/CA certificates that can be installed in the Charge Point. |

### 7.5. CpoName

| Required/optional | optional |
|---|---|
| Accessibility | RW |
| Type | String |
| Description | This configuration key contains CPO name (or an organization trusted by the CPO) as used in the Charge Point Certificate. This is the CPO name that is to be used in a CSR send via: SignCertificate.req. It is used to set the O (*organizationName*) RDN in the subject field of the client certificate. See also A00.FR.509. |

### 7.6. SecurityProfile

| Required/optional | optional |
|---|---|
| Accessibility | RW |
| Type | integer |
| Description | This configuration key is used to set the security profile used by the Charge Point.<br><br>Before accepting the new value, the Charge Point SHALL check if all the prerequisites for the new Security Profile are met, if not, the Charge Point SHALL Rejected the ChangeConfiguration.req.<br><br>After the security profile was successfully changed, the Charge Point disconnects from the Central System and SHALL reconnect using the new configured Security Profile.<br><br>Default, when no security profile is yet configured: 0. |

### 7.7. AllowCentralSystemTLSWildcards

| Required/optional | optional |
|---|---|
| Accessibility | RW |
| Type | boolean |
| Description | This configuration key allows a Charge Point to support non-compliant OCPP behavior and connect to a Central System that uses a wildcard TLS server certificate for the OCPP connection.<br>If this configuration key is present it SHALL be ReadWrite. If this configuration key is not implemented or has value false, the OCPP-compliant behavior is that a Charge Point rejects a connection from a Central System that presents a wildcard certificate. It is highly RECOMMENDED to NOT allow wildcard certificates. |

### 7.8. AllowSecurityProfileDowngrade

| Required/optional | optional |
|---|---|
| Accessibility | RW |
| Type | boolean |
| Description | The Charge Point only allows downgrading to lower the security profile if the configuration key AllowSecurityProfileDowngrade is implemented and set to *true*. In that case, the Charge Point allows to downgrade from profile 3 to profile 2. The Charge Point does not allow to downgrade from profile 2 or profile 3 to profile 1 using the OCPP protocol. |

### 7.9. CertSigningWaitMinimum

| Required/optional | optional |
|---|---|
| Accessibility | RW |
| Type | integer |
| Description | Unit in seconds.<br>This configuration key defines how long the Charge Point has to wait before generating another CSR, in the case the Central System accepts the SignCertificate.req, but never returns the signed certificate back. This value will be doubled after every attempt. The amount of attempts is configured at CertSigningRepeatTimes If the certificate signing process is slow, this setting allows the Central System to tell the Charge Point to allow more time. |

### 7.10. CertSigningRepeatTimes

| Required/optional | optional |
|---|---|
| Accessibility | RW |
| Type | integer |
| Description | This configuration key can be used to configure the amount of times the Charge Point SHALL double the previous back-off time, starting with the number of seconds configured at CertSigningWaitMinimum, every time the back-off time expires without having received the CertificateSigned.req containing the from the CSR generated signed certificate. When the maximum number of increments is reached, the Charge Point SHALL stop resending the SignCertificate.req, until it is requested by the Central System using an ExtendedTriggerMessage.req. |

## 8. Security Events

The table below provides a list of security events. Security events that are critical should be pushed to the Central
System.

| SECURITY EVENT | DESCRIPTION | CRITICAL |
|---|---|---|
| FirmwareUpdated | The Charge Point firmware is updated | Yes |
| FailedToAuthenticateAtCentralSystem | The authentication credentials provided by the Charge Point were rejected by the Central System | No |
| CentralSystemFailedToAuthenticate | The authentication credentials provided by the Central System were rejected by the Charge Point | No |
| SettingSystemTime | The system time on the Charge Point was changed | Yes |
| StartupOfTheDevice | The Charge Point has booted | Yes |
| ResetOrReboot | The Charge Point was rebooted or reset | Yes |
| SecurityLogWasCleared | The security log was cleared | Yes |
| ReconfigurationOfSecurityParameters | Security parameters, such as keys or the security profile used, were changed | No |
| MemoryExhaustion | The Flash or RAM memory of the Charge Point is getting full | Yes |
| InvalidMessages | The Charge Point has received messages that are not valid OCPP messages, if signed messages, signage invalid/incorrect | No |
| AttemptedReplayAttacks | The Charge Point has received a replayed message (other than the Central System trying to resend a message because it there was for example a network problem) | No |
| TamperDetectionActivated | The physical tamper detection sensor was triggered | Yes |
| InvalidFirmwareSignature | The firmware signature is not valid | No |
| InvalidFirmwareSigningCertificate | The certificate used to verify the firmware signature is not valid | Yes |
| InvalidCentralSystemCertificate | The certificate that the Central System uses was not valid or could not be verified | Yes |
| InvalidChargePointCertificate | The certificate sent to the Charge Point using the SignCertificate.conf message is not a valid certificate | Yes |
| InvalidTLSVersion | The TLS version used by the Central System is lower than 1.2 and is not allowed by the security specification | Yes |
| InvalidTLSCipherSuite | The Central System did only allow connections using TLS cipher suites that are not allowed by the security specification | Yes |
| MaintenanceLoginAccepted | Successful login to the local maintenance interface. It is recommended to include information like the user identification and the origin of the login attempt, which can be an ip-address or a touch screen for example, to the techInfo field. For this the following format is strongly recommended: "{\\"user\\": \\"…\\", \\"origin\\": \\"…\\"}" | Yes |
| MaintenanceLoginFailed | Failed login attempt to the local maintenance interface. It is recommended to include information like the user identification and the origin of the login attempt, which can be an ip-address or a touch screen for example, to the techInfo field. For this the following format is strongly recommended: "{\\"user\\": \\"…\\", \\"origin\\": \\"…\\"}" | Yes |
| DiscardedRenewedClientCertificate | The Charge Point discarded the renewed client certificate, because it was unable to successfully establish a connection using it. | Yes |

## 9. Changelog Edition 2

| SECTION / USE CASE | CHANGE |
|---|---|
| 2.3. Unsecured Transport with Basic Authentication Profile | Basic auth example added to remarks. |
| 2.4.1. TLS with Basic Authentication Profile | A00.FR.308 changed. "URL or IP address" changed to "FQDN". |
| 2.4.1. TLS with Basic Authentication Profile | A00.FR.317 changed. Added a note. |
| 2.5.1. TLS with Client Side Certificates Profile | A00.FR.405 changed. "unique identifier" changed to "unique serial number". |
| 2.5.1. TLS with Client Side Certificates Profile | A00.FR.412 changed. "URL" changed to "FQDN". |
| 2.5.1. TLS with Client Side Certificates Profile | A00.FR.429 added. |
| 2.6.1. Certificate Properties | A00.FR.507 changed. Encoding changed from DER, followed by Base64 encoding to PEM. |
| 2.6.1. Certificate Properties | A00.FR.510 changed. "full URL of the endpoint" changed to "FQDN". |
| 2.6.2. Certificate Hierarchy | A00.FR.604, A00.FR.605 removed. |
| A02/A03 | Prerequisite added. "The configuration variable `CpoName` MUST be set." |
| A02/A03 | Error handling added. |
| A02/A03 | A02.FR.03/A03.FR.03 changed. PEM encoding included. |
| A02/A03 | A02.FR.04/A03.FR.04 changed. The dedicated authority server MAY be operated by the CPO. |
| A05 | Error handling and requirements; A05.FR.08, A05.FR.09 added. |
| L01 | Added requirements; L01.FR.21, L01.FR.22, L01.FR.23, L01.FR.24, L01.FR.25, L01.FR.26, L01.FR.27, L01.FR.28, L01.FR.29. |
| M04 | M04.FR.07 added. |
| M05 | M05.FR.05, M05.FR.06, M05.FR.07, M05.FR.08, M05.FR.09 added in v1.1.<br>M05.FR.05, M05.FR.07 removed in v1.2<br>M05.FR.08, M05.FR.09 changed in v1.2<br>M05.FR.10, M05.FR.11, M05.FR.12, M05.FR.13 added in v1.2 |
| N01 | N01.FR.11, N01.FR.12 added. |
| 5.1. CertificateSigned.req | Changes in 'cert' field. Field name changed from 'cert' to 'certificateChain'. Field type changed from string[0..5500] to string[0..10000]. Cardinality changed from 1..\* to 1..1. Encoding changed from DER, then Hex encoded into a case insensitive string to PEM. |
| 5.7. GetInstalledCertificateIds.req | 'typeOfCertificate' field renamed to 'certificateType'. |
| 5.11. InstallCertificate.req | 'certificate' field encoding changed from DER, then Hex encoded into a case insensitive string to PEM. |
| 5.17. SignCertificate.req | 'csr' field encoding changed from DER to PEM. |
| 5.13. LogStatusNotification.req | 'requestId' field cardinality changed from 1..1 to 0..1 |
| 5.15. SecurityEventNotification.req | 'techInfo' field added. |
| 5.19. SignedFirmwareStatusNotification.req | 'requestId' field cardinality changed from 1..1 to 0..1 |
| 6.1. CertificateHashDataType | 'issuerKeyHash' field type changed from string[0..128] to identifierString[0..128]. |
| 6.1. CertificateHashDataType | 'serialNumber' field type changed from string[0..20] to string[0..40]. |
| 6.6. FirmwareStatusEnumType | Enum values 'InvalidCertificate', 'RevokedCertificate', 'CertificateVerified' removed. |
| 6.7. FirmwareType | 'signingCertificate' field encoding changed from DER, then Hex encoded into a case insensitive string to PEM. |
| 6.16. UpdateFirmwareStatusEnumType | Enum values 'InvalidCertificate', 'RevokedCertificate' added. |
| 7. Configuration Keys | Configuration key 'CertificateSignedMaxChain' removed. |
| 7. Configuration Keys | Configuration key 'CertificateSignedMaxChainSize' added. |
| 7. Configuration Keys | Configuration key 'AdditionalRootCertificateCheck' added. |
| 8. Security Events | 'FailedToAuthenticateAtCentral System' changed to: 'FailedToAuthenticateAtCentralSystem' removed incorrect whitespace. |
| 8. Security Events | 'Central SystemFailedToAuthenticate' changed to: 'CentralSystemFailedToAuthenticate' removed incorrect whitespace. |

## 10. Changelog Edition 3

| SECTION / USE CASE | CHANGE |
|---|---|
| 6.1. CertificateHashDataType | Updated descriptions of the fields of this type, clarifying that the contents of these fields must follow the OCSP specification. Corrected the type of the fields to CiStrings. |

## 11. Changelog Edition 4

| SECTION / USE CASE | CHANGE |
|---|---|
| A00.FR.312 & A00.FR.318 & A00.FR.324 & A00.FR.416 & A00.FR.422 & A00.FR.428 | Removed support for TLS v1.0/1.1: TLS_RSA_WITH_AES_128_CBC_SHA |
| Security profiles | Added note for time synchronization with regard to server certificate validation |
| A00 | REMOVED A00.FR.003, because the Charge Point always initiates the connection |
| A05 | Added mechanism for being able to lower the security profile from 3 to 2 |
| A00 | New requirements for Central System basic auth validation |
| A00.FR.315 & A00.FR.419 | Critical security event in case of TLS 1.1 or lower |
| A00.FR.318 & A00.FR.422 | Added note regarding Forward-secrecy |
| A00.FR.321 & A00.FR.322 | Updated incorrect preconditions |
| A00.FR.407 & A00.FR.408 & A00.FR.429 & A00.FR.807 | Added/updated requirements about being able to renew expired client certificates on a Charge Point |
| A00 | Added a warning regarding the use of CA bundles |
| A00.FR.308 | Update A00 commonName requirements |
| A02/A03 | Updated error handling |
| A02/A03 | Added/updated requirements to prohibit client certificates with a future validity date |
| A02/A03 | Added a retry mechanism |
| A02/A03 | Updated prerequisite certSigningRepeatTimes |
| L01.FR.26 | Updated requirement and use case description to clarify retrieveDateTime and installDateTime behaviour |
| L01 | Added/updated requirements to clarify the different firmware update flows and the use of InstallRebooting |
| L01.FR.30 | Added requirement for missing behaviour on InstallVerificationFailed status |
| L01.FR.31 | Added requirement to clarify retry attempts behaviour |
| L01.FR.32 & L01.FR.33 | Added requirements regarding needing to send a SecurityEvent.req with type FirmwareUpdated, after a successful firmware update |
| M04 | Updated DeleteCertificate requirements to allow the Charge Point to reject in case there is only one Root certificate installed |
| M04 | Clarified requirement regarding that is not allowed to remove client certificates with M04 |
| M04 | Updated requirement to ensure that the Central System uses a hashAlgorithm that is supported by the Charge Point |
| M05.FR.14 | Added requirement that clarifies the Charge Point behaviour in case the Root certificate provided at an InstallCertificate.req is already installed |
| N01 | Added requirements to improve interoperability and security of the upload security log mechanism |
| Configuration keys | Improved description of configuration key CpoName |
| Configuration keys | Add configuration key to allow wildcards at the server certificate commonName |
| Security events | Upgraded a number of security events from non-critical to critical |
| Security events | Added security events for MaintenanceLogin |
