.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags:near
public _Z12DisableMatFxP10RpMaterialPv
.text segment byte public use32 'CODE'
_Z12DisableMatFxP10RpMaterialPv:
push esi
mov esi, dword ptr [esp + 8]
push 0
push esi
call near ptr _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
