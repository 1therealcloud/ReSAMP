.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial:near
public _sub_4C8B30
public loc_4c8b40
public loc_4c8b46
.text segment byte public use32 'CODE'
_sub_4C8B30:
push ecx
mov eax, dword ptr [edx + 4]
test eax, eax
jle short loc_4c8b46
mov ecx, dword ptr [esi]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr [edx]
loc_4c8b40:
add ecx, 4
dec eax
jne short loc_4c8b40
loc_4c8b46:
push esi
push edx
call near ptr _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial
xor eax, eax
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
