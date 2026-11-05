.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba1768:byte
public _ZN7CEntity17ResolveReferencesEv
public loc_571a50
public loc_571a59
public loc_571a5f
public loc_571a70
public loc_571a79
public loc_571a8c
.text segment byte public use32 'CODE'
_ZN7CEntity17ResolveReferencesEv:
mov eax, dword ptr [ecx + 024h]
push esi
xor esi, esi
cmp eax, esi
je short loc_571a5f
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_571a50:
mov edx, dword ptr [eax + 4]
cmp dword ptr [edx], ecx
jne short loc_571a59
mov dword ptr [edx], esi
loc_571a59:
mov eax, dword ptr [eax]
cmp eax, esi
jne short loc_571a50
loc_571a5f:
mov eax, dword ptr [ecx + 024h]
cmp eax, esi
je short loc_571a8c
mov dword ptr [eax + 4], esi
cmp dword ptr [eax], esi
je short loc_571a79
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_571a70:
mov eax, dword ptr [eax]
mov dword ptr [eax + 4], esi
cmp dword ptr [eax], esi
jne short loc_571a70
loc_571a79:
mov edx, dword ptr ds:[unk_ba1768]
mov dword ptr [eax], edx
mov eax, dword ptr [ecx + 024h]
mov dword ptr ds:[unk_ba1768], eax
mov dword ptr [ecx + 024h], esi
loc_571a8c:
pop esi
ret
db 090h,090h
.text ends
end
