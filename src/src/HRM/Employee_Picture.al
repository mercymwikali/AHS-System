page 85608 "HR-Employee Picture"
{
    Caption = 'Employee Picture';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "HR-Employee";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            field(Image; Rec.Image)
            {
                ShowCaption = false;
                ToolTip = 'Specifies the picture of the employee.';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(TakePicture)
            {
                Caption = 'Take';
                Image = Camera;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Activate the camera on the device.';
                Visible = true;

                trigger OnAction()
                begin
                    TakeNewPicture();
                end;
            }

            action(ImportPicture)
            {
                Caption = 'Import';
                Image = Import;
                ToolTip = 'Import a picture file.';

                trigger OnAction()
                var
                    InStream: InStream;
                    ClientFileName: Text;
                begin
                    Rec.TestField("No.");

                    if Rec."First Name" = '' then
                        Error(MustSpecifyNameErr);

                    if Rec.Image.HasValue then
                        if not Confirm(OverrideImageQst) then
                            exit;

                    if not UploadIntoStream(
                        SelectPictureTxt,
                        '',
                        'Image files (*.jpg;*.jpeg;*.png)|*.jpg;*.jpeg;*.png',
                        ClientFileName,
                        InStream)
                    then
                        exit;

                    if ClientFileName = '' then
                        exit;

                    Clear(Rec.Image);

                    Rec.Image.ImportStream(
                        InStream,
                        ClientFileName);

                    if not Rec.Modify(true) then
                        Rec.Insert(true);

                    CurrPage.Update(false);
                end;
            }

            action(ExportFile)
            {
                Caption = 'Export';
                Enabled = DeleteExportEnabled;
                Image = Export;
                ToolTip = 'Export the picture to a file.';

                trigger OnAction()
                var
                    DummyPictureEntity: Record "Picture Entity";
                    TempBlob: Codeunit "Temp Blob";
                    OutStr: OutStream;
                    InStr: InStream;
                    FileName: Text;
                begin
                    Rec.TestField("No.");
                    Rec.TestField("First Name");

                    FileName :=
                        DummyPictureEntity.GetDefaultMediaDescription(Rec);

                    TempBlob.CreateOutStream(OutStr);
                    Rec.Image.ExportStream(OutStr);

                    TempBlob.CreateInStream(InStr);

                    DownloadFromStream(
                        InStr,
                        '',
                        '',
                        '',
                        FileName);
                end;
            }

            action(DeletePicture)
            {
                Caption = 'Delete';
                Enabled = DeleteExportEnabled;
                Image = Delete;
                ToolTip = 'Delete the employee picture.';

                trigger OnAction()
                begin
                    Rec.TestField("No.");

                    if not Confirm(DeleteImageQst) then
                        exit;

                    Clear(Rec.Image);
                    Rec.Modify(true);

                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetEditableOnPictureActions();
    end;

    trigger OnOpenPage()
    begin
        CameraAvailable := Camera.IsAvailable();
    end;

    var
        Camera: Page Camera;
        [InDataSet]
        CameraAvailable: Boolean;
        DeleteExportEnabled: Boolean;
        DeleteImageQst: Label 'Are you sure you want to delete the picture?';
        MustSpecifyNameErr: Label 'You must specify an employee name before you can import a picture.';
        OverrideImageQst: Label 'The existing picture will be replaced. Do you want to continue?';
        SelectPictureTxt: Label 'Select a picture to upload';

    procedure TakeNewPicture()
    var
        InStream: InStream;
    begin
        Rec.Find();
        Rec.TestField("No.");

        if not CameraAvailable then
            exit;

        Camera.RunModal();

        if Camera.HasPicture() then begin
            if Rec.Image.HasValue then
                if not Confirm(OverrideImageQst) then
                    exit;

            Camera.GetPicture(InStream);

            Clear(Rec.Image);

            Rec.Image.ImportStream(
                InStream,
                'Employee Picture');

            if not Rec.Modify(true) then
                Rec.Insert(true);

            CurrPage.Update(false);
        end;

        Clear(Camera);
    end;

    local procedure SetEditableOnPictureActions()
    begin
        DeleteExportEnabled := Rec.Image.HasValue;
    end;

    procedure IsCameraAvailable(): Boolean
    begin
        exit(true);
    end;
}