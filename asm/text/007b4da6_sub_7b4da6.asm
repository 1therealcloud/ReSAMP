.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b4da6
public loc_7b4db5
public loc_7b4e03
.text segment byte public use32 'CODE'
sub_7b4da6:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_7b4db5
mov eax, 080004005h
jmp short loc_7b4e03
loc_7b4db5:
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [eax + 014h]
mov dword ptr [ecx + 014h], edx
mov edx, dword ptr [eax + 018h]
mov dword ptr [ecx + 018h], edx
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [ecx + 01Ch], edx
mov edx, dword ptr [eax + 020h]
mov dword ptr [ecx + 020h], edx
mov edx, dword ptr [eax + 024h]
mov dword ptr [ecx + 024h], edx
mov edx, dword ptr [eax + 028h]
mov dword ptr [ecx + 028h], edx
mov edx, dword ptr [eax + 02Ch]
mov dword ptr [ecx + 02Ch], edx
mov eax, dword ptr [eax + 030h]
mov dword ptr [ecx + 030h], eax
xor eax, eax
loc_7b4e03:
ret 4
.text ends
end
