.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17SetAmbientColoursv:near
extern _Z21DeActivateDirectionalv:near
extern _ZN12CPointLights27RemoveLightsAffectingObjectEv:near
public _ZN7CObject14RemoveLightingEb
public loc_553e26
public loc_553e30
.text segment byte public use32 'CODE'
_ZN7CObject14RemoveLightingEb:
mov al, byte ptr [esp + 4]
test al, al
je short loc_553e30
test dword ptr [ecx + 040h], 020000000h
jne short loc_553e26
call near ptr _ZN12CPointLights27RemoveLightsAffectingObjectEv
loc_553e26:
call near ptr _Z17SetAmbientColoursv
call near ptr _Z21DeActivateDirectionalv
loc_553e30:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
