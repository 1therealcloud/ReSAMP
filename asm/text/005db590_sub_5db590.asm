.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5db590
public loc_5db5b1
public loc_5db5bd
public loc_5db5c9
public loc_5db5e5
.text segment byte public use32 'CODE'
sub_5db590:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 050h]
test ecx, ecx
jne short loc_5db5b1
mov ecx, dword ptr [eax + 04Ch]
test ecx, ecx
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], ecx
je short loc_5db5c9
mov dword ptr [ecx + 050h], 0
jmp short loc_5db5c9
loc_5db5b1:
mov edx, dword ptr [eax + 04Ch]
test edx, edx
jne short loc_5db5bd
mov dword ptr [ecx + 04Ch], edx
jmp short loc_5db5c9
loc_5db5bd:
mov dword ptr [edx + 050h], ecx
mov ecx, dword ptr [eax + 050h]
mov edx, dword ptr [eax + 04Ch]
mov dword ptr [ecx + 04Ch], edx
loc_5db5c9:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax + 04Ch], edx
mov dword ptr [eax + 050h], 0
mov dword ptr [ecx], eax
mov ecx, dword ptr [eax + 04Ch]
test ecx, ecx
je short loc_5db5e5
mov dword ptr [ecx + 050h], eax
loc_5db5e5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
