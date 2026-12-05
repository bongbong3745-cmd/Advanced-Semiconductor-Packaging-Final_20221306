' TC bonder v2.1 - finish the 3-view drawing (needs user run).
' How to run: open cad\tc_bonder_assy.SLDDRW, Tools > Macro > New..., paste, Run (F5). Save, then File > Save As PDF.
' What it does (design doc section 13-2):
'   1. sheet size A3 landscape (420 x 297), scale 1:5, third-angle projection
'   2. views show hidden lines (quartz panels are opaque in drawings)
'   3. adds a note block with the required key dimensions and the flatness note
' Dimension lines themselves (600x600, 560x560x595, 620, 145, ...) are best placed by hand with
' Smart Dimension on the views; the note lists the values to check against.
Option Explicit

Sub main()
    Dim swApp As SldWorks.SldWorks
    Dim swModel As SldWorks.ModelDoc2
    Dim swDraw As SldWorks.DrawingDoc
    Dim swSheet As SldWorks.Sheet
    Set swApp = Application.SldWorks
    Set swModel = swApp.ActiveDoc
    If swModel Is Nothing Then MsgBox "Open tc_bonder_assy.SLDDRW first.": Exit Sub
    If swModel.GetType <> swDocDRAWING Then MsgBox "The active document is not a drawing.": Exit Sub
    Set swDraw = swModel
    Set swSheet = swDraw.GetCurrentSheet

    ' A3 (paper size 8 = swDwgPaperA3size), no template (13 = swDwgTemplateNone), scale 1:5, third angle
    swSheet.SetProperties2 8, 13, 1, 5, False, 0.42, 0.297, True

    Dim v As SldWorks.View
    Set v = swDraw.GetFirstView        ' sheet
    Set v = v.GetNextView
    Do While Not v Is Nothing
        v.UseSheetScale = 1
        v.SetDisplayMode3 False, swHIDDEN_GREYED, False, True
        Set v = v.GetNextView
    Loop

    Dim txt As String
    txt = "TC BONDER v2.1  (A3, 1:5, third angle)" & vbLf & _
          "Base plate 600 x 600 x 25 | Frame 560 x 560 x 595 | Overall height 620" & vbLf & _
          "Pillar height 145 | Lower stack z 145-206.3 | Head stack 95" & vbLf & _
          "Travel X +-30, Y +-30, Z 100 | Window 130x130, gap at full travel 5.0" & vbLf & _
          "contact_plate_low top face flatness 1 um | base plate flatness 5 um, pillar seat lapped 2 um" & vbLf & _
          "Materials: see Material_planned (set in COMSOL)"
    Dim n As SldWorks.Note
    Set n = swModel.InsertNote(txt)
    If Not n Is Nothing Then
        Dim a As SldWorks.Annotation
        Set a = n.GetAnnotation
        a.SetPosition2 0.015, 0.06, 0
    End If
    swModel.ForceRebuild3 False
    MsgBox "Sheet set to A3 1:5. Add dimension lines by hand, then save and export PDF."
End Sub
