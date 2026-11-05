.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern taxiLightFlag:byte
public CAutomobile__SetAllTaxiLights
.text segment byte public use32 'CODE'
CAutomobile__SetAllTaxiLights:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[taxiLightFlag], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
