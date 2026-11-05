.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Scene:byte
extern _Z28RemoveExtraDirectionalLightsP7RpWorld:near
public _ZN12CPointLights27RemoveLightsAffectingObjectEv
.text segment byte public use32 'CODE'
_ZN12CPointLights27RemoveLightsAffectingObjectEv:
mov eax, dword ptr ds:[Scene]
push eax
call near ptr _Z28RemoveExtraDirectionalLightsP7RpWorld
pop ecx
ret
db 090h,090h,090h
.text ends
end
