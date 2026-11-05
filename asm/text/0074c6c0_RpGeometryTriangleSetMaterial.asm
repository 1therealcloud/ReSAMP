.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial:near
extern _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial:near
public _RpGeometryTriangleSetMaterial
public loc_74c6f4
public loc_74c702
.text segment byte public use32 'CODE'
_RpGeometryTriangleSetMaterial:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 018h]
test edi, edi
je short loc_74c702
lea esi, [ebx + 020h]
push edi
push esi
call near ptr _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial
add esp, 8
test eax, eax
jge short loc_74c6f4
push edi
push esi
call near ptr _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial
add esp, 8
test eax, eax
jge short loc_74c6f4
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_74c6f4:
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
mov word ptr [ecx + 6], ax
mov eax, ebx
pop ebx
ret
loc_74c702:
mov edx, dword ptr [esp + 014h]
pop edi
mov eax, ebx
pop esi
mov word ptr [edx + 6], 0FFFFh
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
