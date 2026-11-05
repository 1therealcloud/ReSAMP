.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17SetAmbientColoursv:near
extern _Z21DeActivateDirectionalv:near
extern _ZN12CPointLights27RemoveLightsAffectingObjectEv:near
public _ZN15CCutsceneObject14RemoveLightingEb
public loc_5533fe
.text segment byte public use32 'CODE'
_ZN15CCutsceneObject14RemoveLightingEb:
test dword ptr [ecx + 040h], 020000000h
jne short loc_5533fe
call near ptr _ZN12CPointLights27RemoveLightsAffectingObjectEv
loc_5533fe:
call near ptr _Z17SetAmbientColoursv
call near ptr _Z21DeActivateDirectionalv
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
