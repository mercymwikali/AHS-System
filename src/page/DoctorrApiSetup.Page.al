namespace HospitalSystem.HospitalSystem;

page 85329 DoctorrApiSetup
{
    APIGroup = 'apiGroup';
    APIPublisher = 'AHS';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'doctorrApiSetup';
    DelayedInsert = true;
    EntityName = 'DoctorrApiSetup';
    EntitySetName = 'DoctorrApiSetups';
    PageType = API;
    SourceTable = "HMS Setup Doctor";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(category; Rec.Category)
                {
                    Caption = 'Category';
                }
                field(claimedCharges; Rec."Claimed Charges")
                {
                    Caption = 'Claimed Charges';
                }
                field(clinic; Rec.Clinic)
                {
                    Caption = 'Clinic';
                }
                field(commissionPerc; Rec."Commission Perc")
                {
                    Caption = 'Commission Perc';
                }
                field(consultationCashFirstTimer; Rec."Consultation Cash FirstTimer")
                {
                    Caption = 'Consultation Cash FirstTimer';
                }
                field(consultationCashReview; Rec."Consultation Cash Review")
                {
                    Caption = 'Consultation Cash Review';
                }
                field(consultationCode; Rec."Consultation Code")
                {
                    Caption = 'Consultation Code';
                }
                field(consultationCodeCash; Rec."Consultation Code Cash")
                {
                    Caption = 'Consultation Code Cash';
                }
                field(consultationFloorNo; Rec."Consultation Floor No")
                {
                    Caption = 'Consultation Floor No';
                }
                field(consultationRoomNo; Rec."Consultation Room No")
                {
                    Caption = 'Consultation Room No';
                }
                field(doctorID; Rec."Doctor ID")
                {
                    Caption = 'Doctor ID';
                }
                field(doctorsName; Rec."Doctors Name")
                {
                    Caption = 'Doctors Name';
                }
                field(email; Rec.Email)
                {
                    Caption = 'Email';
                }
                field(globalDimension1Code; Rec."Global Dimension 1 Code")
                {
                    Caption = 'Global Dimension 1 Code';
                }
                field(globalDimensionCode1; Rec."Global Dimension Code 1")
                {
                    Caption = 'Global Dimension Code 1';
                }
                field(hdf; Rec."HDF%")
                {
                    Caption = 'HDF%';
                }
                field(ipRate; Rec."IP Rate")
                {
                    Caption = 'IP Rate';
                }
                field(openCharges; Rec."Open Charges")
                {
                    Caption = 'Open Charges';
                }
                field(pinNo; Rec."PIN No")
                {
                    Caption = 'PIN No';
                }
                field(pendingAmount; Rec."Pending Amount")
                {
                    Caption = 'Pending Amount';
                }
                field(proffesionalRegistrationNo; Rec."Proffesional Registration No.")
                {
                    Caption = 'Proffesional Registration No.';
                }
                field(resident; Rec.Resident)
                {
                    Caption = 'Resident';
                }
                field(specialization; Rec.Specialization)
                {
                    Caption = 'Specialization';
                }
                field(surgicalRate; Rec."Surgical Rate")
                {
                    Caption = 'Surgical Rate';
                }
                field(systemCreatedAt; Rec.SystemCreatedAt)
                {
                    Caption = 'SystemCreatedAt';
                }
                field(systemCreatedBy; Rec.SystemCreatedBy)
                {
                    Caption = 'SystemCreatedBy';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'SystemModifiedAt';
                }
                field(systemModifiedBy; Rec.SystemModifiedBy)
                {
                    Caption = 'SystemModifiedBy';
                }
                field(telephone; Rec.Telephone)
                {
                    Caption = 'Telephone';
                }
                field(title; Rec.Title)
                {
                    Caption = 'Title';
                }
                field(totalIP; Rec."Total IP")
                {
                    Caption = 'Total IP';
                }
                field(totalOP; Rec."Total OP")
                {
                    Caption = 'Total OP';
                }
                field(userID; Rec."User ID")
                {
                    Caption = 'User ID';
                }
                field(practitionerIdentificationType; Rec.practitioner_identification_type)
                {
                    Caption = 'Practitioner Identification Type';
                }
                field(practitionerRegulationBody; Rec.practitioner_regulation_body)
                {
                    Caption = 'Practitioner Regulation Body';
                }
            }
        }
    }
}
