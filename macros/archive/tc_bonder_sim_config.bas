' TC bonder v2.1 - complete the SIM configuration of tc_bonder_assy (needs user run).
' How to run: open cad\tc_bonder_assy.SLDASM, Tools > Macro > New... (save anywhere as .swp),
'   paste this whole module over the generated code, then Run (F5).
' What it does (design doc section 11, PROGRESS D26):
'   1. activates configuration "SIM"
'   2. suppresses every top-level component except base_plate-1 and lower_stage_assy-1
'      (COMSOL scope: pillar + thermal stack + base plate)
'   3. components that own a "SIM" configuration (heater_block_low, base_plate) are set to use it
'      (stored in the assembly only)
'   4. re-activates "FAB"
' Files: opens and saves NO part file. It does not save the assembly either: check the SIM
'   configuration, then save tc_bonder_assy.SLDASM yourself.
' Settings: none changed.
' Cosmetic threads are left as they are (no geometry, not exported to STEP).
Option Explicit

Sub main()
    Dim swApp As SldWorks.SldWorks
    Dim swModel As SldWorks.ModelDoc2
    Dim swAssy As SldWorks.AssemblyDoc
    Set swApp = Application.SldWorks
    Set swModel = swApp.ActiveDoc
    If swModel Is Nothing Then MsgBox "Open tc_bonder_assy.SLDASM first.": Exit Sub
    If swModel.GetType <> swDocASSEMBLY Then MsgBox "The active document is not an assembly.": Exit Sub

    If Not swModel.ShowConfiguration2("SIM") Then MsgBox "Configuration SIM not found.": Exit Sub
    Set swAssy = swModel

    Dim comps As Variant, i As Long, c As SldWorks.Component2, nm As String, kept As String
    comps = swAssy.GetComponents(True)
    For i = 0 To UBound(comps)
        Set c = comps(i)
        nm = LCase(c.Name2)
        If nm <> "base_plate-1" And nm <> "lower_stage_assy-1" Then
            c.SetSuppression2 swComponentSuppressed
        Else
            kept = kept & c.Name2 & vbLf
        End If
    Next i

    comps = swAssy.GetComponents(False)
    For i = 0 To UBound(comps)
        Set c = comps(i)
        If Not c.IsSuppressed Then
            If HasConfig(c.GetModelDoc2, "SIM") Then c.ReferencedConfiguration = "SIM"
        End If
    Next i

    swModel.ForceRebuild3 False
    swModel.ShowConfiguration2 "FAB"
    MsgBox "SIM configuration updated (components kept:" & vbLf & kept & ")." & vbLf & _
           "Check it, then save the assembly."
End Sub

Private Function HasConfig(doc As SldWorks.ModelDoc2, cfg As String) As Boolean
    HasConfig = False
    If doc Is Nothing Then Exit Function
    Dim names As Variant, k As Long
    names = doc.GetConfigurationNames
    If IsEmpty(names) Then Exit Function
    For k = 0 To UBound(names)
        If names(k) = cfg Then HasConfig = True
    Next k
End Function
