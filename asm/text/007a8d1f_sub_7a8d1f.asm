.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a8d1f
public loc_7a8d45
public loc_7a8d4c
public loc_7a8d7a
public loc_7a8d85
.text segment byte public use32 'CODE'
sub_7a8d1f:
push 010h
pop eax
mov dword ptr [ecx + 06Ch], eax
mov dword ptr [ecx + 080h], eax
mov eax, dword ptr [ecx + 030h]
and eax, 0FFFFh
mov edx, 0200h
cmp eax, edx
jbe short loc_7a8d45
mov dword ptr [ecx + 070h], 020h
jmp short loc_7a8d4c
loc_7a8d45:
mov dword ptr [ecx + 070h], 0Ch
loc_7a8d4c:
push esi
mov esi, dword ptr [ecx + 070h]
mov dword ptr [ecx + 0128h], esi
xor esi, esi
cmp eax, edx
mov dword ptr [ecx + 07Ch], esi
mov dword ptr [ecx + 088h], esi
mov dword ptr [ecx + 08Ch], esi
lea eax, [ecx + 090h]
jae short loc_7a8d7a
or byte ptr [eax + 2], 080h
mov dword ptr [ecx + 074h], esi
jmp short loc_7a8d85
loc_7a8d7a:
and byte ptr [eax + 2], 07Fh
mov dword ptr [ecx + 074h], 1
loc_7a8d85:
mov dword ptr [ecx + 078h], 02000h
mov ecx, dword ptr [eax]
and ecx, 0FAAEFFC0h
or ecx, 040h
mov dword ptr [eax], ecx
xor eax, eax
pop esi
ret
.text ends
end
