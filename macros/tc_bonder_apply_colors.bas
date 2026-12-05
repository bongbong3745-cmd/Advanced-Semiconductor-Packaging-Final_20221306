' TC bonder v2.1 - apply material-group appearance colours (needs user run).
' Same colours as design doc section 4 (and apply_material_colors.py, which needs Python - not installed here).
' How to run: open cad\tc_bonder_assy.SLDASM, Tools > Macro > New..., paste, Run (F5).
' Every part whose custom property Material_planned matches a group gets a part-level colour and is saved.
Option Explicit

Sub main()
    Dim swApp As SldWorks.SldWorks
    Dim swModel As SldWorks.ModelDoc2
    Dim swAssy As SldWorks.AssemblyDoc
    Set swApp = Application.SldWorks
    Set swModel = swApp.ActiveDoc
    If swModel Is Nothing Then MsgBox "Open tc_bonder_assy.SLDASM first.": Exit Sub
    If swModel.GetType <> swDocASSEMBLY Then MsgBox "The active document is not an assembly.": Exit Sub
    Set swAssy = swModel

    Dim done As Object: Set done = CreateObject("Scripting.Dictionary")
    Dim comps As Variant, i As Long, c As SldWorks.Component2, doc As SldWorks.ModelDoc2
    Dim mat As String, rgb As Variant, errs As Long, warns As Long, report As String
    comps = swAssy.GetComponents(False)
    For i = 0 To UBound(comps)
        Set c = comps(i)
        Set doc = c.GetModelDoc2
        If Not doc Is Nothing Then
            If doc.GetType = swDocPART And Not done.Exists(doc.GetPathName) Then
                done.Add doc.GetPathName, True
                mat = Trim(doc.GetCustomInfoValue("", "Material_planned"))
                rgb = GroupColour(mat)
                If Not IsEmpty(rgb) Then
                    Dim vals(8) As Double
                    vals(0) = rgb(0) / 255#: vals(1) = rgb(1) / 255#: vals(2) = rgb(2) / 255#
                    vals(3) = 1: vals(4) = 1: vals(5) = 0.5: vals(6) = 0.3: vals(7) = rgb(3): vals(8) = 0
                    doc.MaterialPropertyValues = vals
                    doc.Save3 swSaveAsOptions_Silent, errs, warns
                    report = report & doc.GetTitle & " -> " & mat & vbLf
                Else
                    report = report & doc.GetTitle & " -> (no group: '" & mat & "')" & vbLf
                End If
            End If
        End If
    Next i
    swModel.GraphicsRedraw2
    MsgBox "Colours applied:" & vbLf & report
End Sub

' R, G, B (0-255), transparency (0-1)
Private Function GroupColour(mat As String) As Variant
    Select Case mat
        Case "Invar36":      GroupColour = Array(64, 64, 64, 0#)
        Case "FusedSilica":  GroupColour = Array(173, 216, 242, 0.6)
        Case "Copper_C1100": GroupColour = Array(242, 128, 26, 0#)
        Case "Al6061":       GroupColour = Array(209, 209, 217, 0#)
        Case "AlN":          GroupColour = Array(255, 255, 255, 0#)
        Case "SUS304":       GroupColour = Array(128, 128, 128, 0#)
        Case "Steel_STD":    GroupColour = Array(13, 13, 13, 0#)
        Case "Si":           GroupColour = Array(13, 26, 115, 0#)
        Case "GlassFiber":   GroupColour = Array(240, 225, 150, 0#)
        Case Else:           GroupColour = Empty
    End Select
End Function
