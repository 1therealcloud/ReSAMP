.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _ZN14CCarFXRenderer16ms_aDirtTexturesE:byte
extern aVehiclegrunge2:byte
public _ZN14CCarFXRenderer19MaterialRemapDirtCBEP10RpMaterialPv
public loc_5d5d8b
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer19MaterialRemapDirtCBEP10RpMaterialPv:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
test eax, eax
je short loc_5d5d8b
add eax, 010h
push offset aVehiclegrunge2
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0114h]
add esp, 8
test eax, eax
jne short loc_5d5d8b
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx*4 + _ZN14CCarFXRenderer16ms_aDirtTexturesE]
push edx
push esi
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
loc_5d5d8b:
mov eax, esi
pop esi
ret
db 090h
.text ends
end
