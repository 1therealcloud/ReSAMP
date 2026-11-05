.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AmbientLightColourForFrame:byte
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern pAmbient:byte
extern pDirect:byte
public _Z36WorldReplaceScorchedLightsWithNormalP7RpWorld
.text segment byte public use32 'CODE'
_Z36WorldReplaceScorchedLightsWithNormalP7RpWorld:
mov eax, dword ptr ds:[pAmbient]
push offset AmbientLightColourForFrame
push eax
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov ecx, dword ptr ds:[pDirect]
add esp, 8
mov byte ptr [ecx + 2], 1
ret
db 090h,090h
.text ends
end
