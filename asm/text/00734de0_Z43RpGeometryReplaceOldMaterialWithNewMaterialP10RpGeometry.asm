.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpMaterialDestroyP10RpMaterial:near
extern _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial:near
public _Z43RpGeometryReplaceOldMaterialWithNewMaterialP10RpGeometryP10RpMaterialS2_
public loc_734e01
public loc_734e31
public loc_734e42
.text segment byte public use32 'CODE'
_Z43RpGeometryReplaceOldMaterialWithNewMaterialP10RpGeometryP10RpMaterialS2_:
push ecx
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [eax + 054h]
movzx ecx, word ptr [ebx + 4]
xor al, al
test ecx, ecx
jle short loc_734e42
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
add ebx, 018h
mov dword ptr [esp + 010h], ecx
loc_734e01:
mov ecx, dword ptr [ebx]
cmp ecx, dword ptr [esp + 01Ch]
jne short loc_734e31
mov edi, dword ptr [esp + 018h]
push ecx
add edi, 020h
push edi
call near ptr _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial
mov ecx, dword ptr [ebx]
push ecx
mov ebp, eax
call near ptr _Z17RpMaterialDestroyP10RpMaterial
mov edx, dword ptr [edi]
mov dword ptr [edx + ebp*4], esi
add esp, 0Ch
mov dword ptr [ebx], esi
inc word ptr [esi + 018h]
mov al, 1
loc_734e31:
mov ecx, dword ptr [esp + 010h]
add ebx, 0Ch
dec ecx
mov dword ptr [esp + 010h], ecx
jne short loc_734e01
pop edi
pop esi
pop ebp
loc_734e42:
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
