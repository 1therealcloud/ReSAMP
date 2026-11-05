.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DB5F0
public loc_5db611
public loc_5db61d
public loc_5db629
public loc_5db645
.text segment byte public use32 'CODE'
_sub_5DB5F0:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
jne short loc_5db611
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], ecx
je short loc_5db629
mov dword ptr [ecx + 010h], 0
jmp short loc_5db629
loc_5db611:
mov edx, dword ptr [eax + 0Ch]
test edx, edx
jne short loc_5db61d
mov dword ptr [ecx + 0Ch], edx
jmp short loc_5db629
loc_5db61d:
mov dword ptr [edx + 010h], ecx
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], edx
loc_5db629:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax + 0Ch], edx
mov dword ptr [eax + 010h], 0
mov dword ptr [ecx], eax
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_5db645
mov dword ptr [ecx + 010h], eax
loc_5db645:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
