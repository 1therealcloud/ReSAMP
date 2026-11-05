.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _ZN14CCarFXRenderer16ms_aDirtTexturesE:byte
public _ZN14CCarFXRenderer9RemapDirtEP17CVehicleModelInfoj
public loc_5d5dc6
public loc_5d5ddd
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer9RemapDirtEP17CVehicleModelInfoj:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
add esi, 0230h
mov edi, 010h
loc_5d5dc6:
mov eax, dword ptr [esi]
test eax, eax
je short loc_5d5ddd
mov ecx, dword ptr [ebx*4 + _ZN14CCarFXRenderer16ms_aDirtTexturesE]
push ecx
push eax
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
loc_5d5ddd:
add esi, 4
dec edi
jne short loc_5d5dc6
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
