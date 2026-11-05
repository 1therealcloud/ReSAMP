.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_616C50
public loc_616c6c
public loc_616c88
public loc_616ca1
.text segment byte public use32 'CODE'
_sub_616C50:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_616c6c
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 07Ch], eax
mov dword ptr [ecx + 088h], edx
ret 0Ch
loc_616c6c:
cmp eax, 1
jne short loc_616c88
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 080h], eax
mov dword ptr [ecx + 08Ch], edx
ret 0Ch
loc_616c88:
cmp eax, 2
jne short loc_616ca1
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 084h], eax
mov dword ptr [ecx + 090h], edx
loc_616ca1:
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
