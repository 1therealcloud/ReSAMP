.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba1768:byte
public _ZN7CEntity15PruneReferencesEv
public loc_571aa0
public loc_571ac3
public loc_571ac7
public loc_571acc
.text segment byte public use32 'CODE'
_ZN7CEntity15PruneReferencesEv:
mov eax, dword ptr [ecx + 024h]
test eax, eax
lea edx, [ecx + 024h]
push esi
mov esi, edx
je short loc_571acc
push ebx
mov edi, edi
loc_571aa0:
mov edx, dword ptr [eax + 4]
cmp dword ptr [edx], ecx
je short loc_571ac3
mov edx, dword ptr [eax]
mov dword ptr [esi], edx
mov ebx, dword ptr ds:[unk_ba1768]
mov dword ptr [eax], ebx
mov dword ptr ds:[unk_ba1768], eax
mov dword ptr [eax + 4], 0
mov eax, edx
jmp short loc_571ac7
loc_571ac3:
mov esi, eax
mov eax, dword ptr [eax]
loc_571ac7:
test eax, eax
jne short loc_571aa0
pop ebx
loc_571acc:
pop esi
ret
db 090h,090h
.text ends
end
