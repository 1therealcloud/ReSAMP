.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79d271
public loc_79d2e4
public loc_79d324
.text segment byte public use32 'CODE'
sub_79d271:
mov eax, dword ptr [ecx + 090h]
and dword ptr [ecx + 074h], 0
push esi
mov esi, dword ptr [ecx + 030h]
push edi
push 2
pop edx
and eax, 0FFFFFFDEh
push 8
or eax, 0738968Ah
and esi, 0FFFFh
cmp esi, 0104h
pop edi
mov dword ptr [ecx + 06Ch], edx
mov dword ptr [ecx + 070h], 018h
mov dword ptr [ecx + 078h], edi
mov dword ptr [ecx + 084h], 1
mov dword ptr [ecx + 090h], eax
jne short loc_79d2e4
and dword ptr [ecx + 08Ch], 0
push 6
and eax, 0FFB8FFDBh
pop edx
or eax, 06890h
mov dword ptr [ecx + 07Ch], edx
mov dword ptr [ecx + 080h], edi
mov dword ptr [ecx + 088h], edx
mov dword ptr [ecx + 090h], eax
jmp short loc_79d324
loc_79d2e4:
mov dword ptr [ecx + 08Ch], edx
xor edx, edx
cmp esi, 0101h
sete dl
and eax, 0FFFE97FFh
push 4
pop edi
mov dword ptr [ecx + 07Ch], edi
mov dword ptr [ecx + 080h], 6
mov dword ptr [ecx + 088h], edi
and edx, 1
shl edx, 010h
or edx, eax
or edx, 08460014h
mov dword ptr [ecx + 090h], edx
loc_79d324:
pop edi
xor eax, eax
pop esi
ret
.text ends
end
