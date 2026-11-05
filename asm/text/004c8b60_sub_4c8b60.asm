.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial:near
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
public sub_4c8b60
public loc_4c8b91
public loc_4c8ba0
public loc_4c8ba6
public loc_4c8bc3
public loc_4c8bc4
.text segment byte public use32 'CODE'
sub_4c8b60:
push ebp
push esi
mov esi, dword ptr [esp + 0Ch]
mov ebp, dword ptr [esi + 018h]
push edi
mov edi, dword ptr [ebp + 054h]
push esi
add edi, 010h
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
add esp, 4
test ah, 020h
jne short loc_4c8bc4
mov eax, dword ptr [ebp + 054h]
push ebx
xor ebx, ebx
cmp word ptr [eax + 4], bx
jbe short loc_4c8bc3
mov esi, dword ptr [esp + 018h]
add edi, 8
loc_4c8b91:
mov eax, dword ptr [esi + 4]
test eax, eax
mov edx, dword ptr [edi]
jle short loc_4c8ba6
mov ecx, dword ptr [esi]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4c8ba0:
add ecx, 4
dec eax
jne short loc_4c8ba0
loc_4c8ba6:
push edx
push esi
call near ptr _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial
mov ecx, dword ptr [ebp + 054h]
movzx edx, word ptr [ecx + 4]
add esp, 8
add edi, 0Ch
inc ebx
cmp ebx, edx
jl short loc_4c8b91
mov esi, dword ptr [esp + 014h]
loc_4c8bc3:
pop ebx
loc_4c8bc4:
pop edi
mov eax, esi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
