.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _sub_72FEF0
public loc_72ff00
public loc_72ff14
public loc_72ff39
.text segment byte public use32 'CODE'
_sub_72FEF0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
push edi
xor edi, edi
test eax, eax
jle short loc_72ff14
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72ff00:
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi + 014h]
inc edi
cmp edi, eax
jl short loc_72ff00
loc_72ff14:
mov eax, dword ptr [esi + 018h]
test eax, eax
mov dword ptr [esi + 014h], 0
mov dword ptr [esi + 010h], 0
je short loc_72ff39
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 018h], 0
loc_72ff39:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
