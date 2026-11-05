.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN7CObject20DeleteAllTempObjectsEv
public loc_5a18d0
public loc_5a18fe
public loc_5a190b
.text segment byte public use32 'CODE'
_ZN7CObject20DeleteAllTempObjectsEv:
push ecx
push ebp
mov ebp, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov eax, dword ptr [ebp + 8]
push edi
xor edi, edi
test eax, eax
mov dword ptr [esp + 8], eax
jle short loc_5a190b
push ebx
push esi
xor ebx, ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5a18d0:
mov ecx, dword ptr [ebp + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_5a18fe
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_5a18fe
cmp byte ptr [esi + 013Ch], 3
jne short loc_5a18fe
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
mov eax, dword ptr [esp + 010h]
loc_5a18fe:
inc edi
add ebx, 019Ch
cmp edi, eax
jl short loc_5a18d0
pop esi
pop ebx
loc_5a190b:
pop edi
pop ebp
pop ecx
ret
db 090h
.text ends
end
