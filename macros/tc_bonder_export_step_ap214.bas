' TC bonder v2.1 - export STEP AP214, one file per configuration (needs user run).
' How to run: open cad\tc_bonder_assy.SLDASM, Tools > Macro > New..., paste, Run (F5).
'   Run tc_bonder_sim_config.bas (and save the assembly) first, otherwise the SIM export is skipped.
' Writes (overwrites only these two):
'   step\tc_bonder_assy_FAB.step  - configuration FAB, all components
'   step\tc_bonder_assy_SIM.step  - configuration SIM, only base_plate + lower_stage_assy
' The older step\tc_bonder_assy.step (AP203) is never touched.
' Setting: Tools > Options > Export > STEP version is switched to AP214 for the export and
'   ALWAYS restored to your previous value, also when an error occurs (error handler).
' The assembly is not saved; the originally active configuration is re-activated at the end.
Option Explicit

Sub main()
    Dim swApp As SldWorks.SldWorks
    Dim swModel As SldWorks.ModelDoc2
    Dim oldAp As Long, apChanged As Boolean
    Dim origCfg As String, msg As String

    On Error GoTo Fail
    Set swApp = Application.SldWorks
    Set swModel = swApp.ActiveDoc
    If swModel Is Nothing Then msg = "Open tc_bonder_assy.SLDASM first.": GoTo Cleanup
    If swModel.GetType <> swDocASSEMBLY Then msg = "The active document is not an assembly.": GoTo Cleanup

    origCfg = swModel.ConfigurationManager.ActiveConfiguration.Name

    Dim p As String, stepDir As String
    p = swModel.GetPathName
    If InStrRev(p, "\cad\") = 0 Then msg = "Assembly is not in a \cad\ folder: " & p: GoTo Cleanup
    stepDir = Left(p, InStrRev(p, "\cad\")) & "step\"

    oldAp = swApp.GetUserPreferenceIntegerValue(swStepAP)
    swApp.SetUserPreferenceIntegerValue swStepAP, 214
    apChanged = True

    ' --- FAB: all components ---
    msg = msg & ExportCfg(swModel, "FAB", stepDir & "tc_bonder_assy_FAB.step", False) & vbLf

    ' --- SIM: only base_plate + lower_stage_assy ---
    msg = msg & ExportCfg(swModel, "SIM", stepDir & "tc_bonder_assy_SIM.step", True) & vbLf

Cleanup:
    On Error Resume Next
    If apChanged Then swApp.SetUserPreferenceIntegerValue swStepAP, oldAp
    If origCfg <> "" Then swModel.ShowConfiguration2 origCfg
    If apChanged Then msg = msg & "STEP setting restored to " & swApp.GetUserPreferenceIntegerValue(swStepAP) & "."
    On Error GoTo 0
    MsgBox msg
    Exit Sub

Fail:
    msg = msg & "ERROR " & Err.Number & ": " & Err.Description & vbLf
    Resume Cleanup
End Sub

' Activates cfg, optionally checks the SIM scope, and saves the STEP file. Returns a status line.
Private Function ExportCfg(swModel As SldWorks.ModelDoc2, cfg As String, outPath As String, _
                           checkSim As Boolean) As String
    If Not swModel.ShowConfiguration2(cfg) Then
        ExportCfg = cfg & ": configuration not found, skipped."
        Exit Function
    End If
    swModel.ForceRebuild3 False

    If checkSim Then
        Dim swAssy As SldWorks.AssemblyDoc, comps As Variant, i As Long, c As SldWorks.Component2
        Dim active As String, nm As String
        Set swAssy = swModel
        comps = swAssy.GetComponents(True)
        For i = 0 To UBound(comps)
            Set c = comps(i)
            If Not c.IsSuppressed Then
                nm = LCase(c.Name2)
                If nm <> "base_plate-1" And nm <> "lower_stage_assy-1" Then active = active & c.Name2 & " "
            End If
        Next i
        If active <> "" Then
            ExportCfg = cfg & ": skipped - run tc_bonder_sim_config.bas first (still active: " & active & ")"
            Exit Function
        End If
    End If

    Dim errs As Long, warns As Long, ok As Boolean
    ok = swModel.Extension.SaveAs3(outPath, swSaveAsCurrentVersion, swSaveAsOptions_Silent, _
                                   Nothing, Nothing, errs, warns)
    If ok Then
        ExportCfg = cfg & ": written " & outPath & " (warnings " & warns & ")"
    Else
        ExportCfg = cfg & ": FAILED " & outPath & " (errors " & errs & ", warnings " & warns & ")"
    End If
End Function
