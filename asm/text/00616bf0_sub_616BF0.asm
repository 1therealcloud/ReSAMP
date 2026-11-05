.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_616BF0
public loc_616c10
public loc_616c30
public loc_616c4d
.text segment byte public use32 'CODE'
_sub_616BF0:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_616c10
mov eax, dword ptr [ecx + 07Ch]
mov edx, dword ptr [esp + 8]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 088h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
ret 0Ch
loc_616c10:
cmp eax, 1
jne short loc_616c30
mov edx, dword ptr [ecx + 080h]
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], edx
mov ecx, dword ptr [ecx + 08Ch]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edx], ecx
ret 0Ch
loc_616c30:
cmp eax, 2
jne short loc_616c4d
mov eax, dword ptr [ecx + 084h]
mov edx, dword ptr [esp + 8]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 090h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
loc_616c4d:
ret 0Ch
.text ends
end
