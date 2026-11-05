.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b4d60
public loc_7b4d6c
.text segment byte public use32 'CODE'
sub_7b4d60:
mov eax, dword ptr [esp + 010h]
cmp eax, 4
jbe short loc_7b4d6c
push 4
pop eax
loc_7b4d6c:
mov edx, dword ptr [esp + 4]
or dword ptr [ecx + 018h], 0FFFFFFFFh
or dword ptr [ecx + 024h], 0FFFFFFFFh
or dword ptr [ecx + 028h], 0FFFFFFFFh
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 0Ch], eax
xor eax, eax
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 01Ch], eax
mov dword ptr [ecx + 020h], eax
mov dword ptr [ecx + 02Ch], eax
mov dword ptr [ecx + 030h], eax
ret 010h
.text ends
end
