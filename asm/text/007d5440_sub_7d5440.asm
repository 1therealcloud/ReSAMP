.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5440
public loc_7d5475
.text segment byte public use32 'CODE'
sub_7d5440:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d5475
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d5475
test byte ptr [eax + 8], 8
je short loc_7d5475
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d5475
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 010h]
xor ecx, ecx
mov cx, word ptr [eax + 014h]
mov eax, 8
mov dword ptr [edx], ecx
ret
loc_7d5475:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
