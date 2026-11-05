.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_710bc0
public loc_710be1
public loc_710bed
public loc_710bf9
public loc_710c15
.text segment byte public use32 'CODE'
sub_710bc0:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_710be1
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], ecx
je short loc_710bf9
mov dword ptr [ecx + 018h], 0
jmp short loc_710bf9
loc_710be1:
mov edx, dword ptr [eax + 014h]
test edx, edx
jne short loc_710bed
mov dword ptr [ecx + 014h], edx
jmp short loc_710bf9
loc_710bed:
mov dword ptr [edx + 018h], ecx
mov ecx, dword ptr [eax + 018h]
mov edx, dword ptr [eax + 014h]
mov dword ptr [ecx + 014h], edx
loc_710bf9:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 018h], 0
mov dword ptr [ecx], eax
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_710c15
mov dword ptr [ecx + 018h], eax
loc_710c15:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
