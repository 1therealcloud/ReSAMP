.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d54b0
public loc_7d54d4
public loc_7d54e1
public loc_7d54e5
public loc_7d54f3
.text segment byte public use32 'CODE'
sub_7d54b0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d54e5
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d54e5
mov ecx, dword ptr [eax + 030h]
test ecx, ecx
jle short loc_7d54e5
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d54d4
mov edx, dword ptr [eax + 038h]
mov dword ptr [ecx], edx
loc_7d54d4:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_7d54e1
mov edx, dword ptr [eax + 030h]
mov dword ptr [ecx], edx
loc_7d54e1:
mov eax, dword ptr [eax + 030h]
ret
loc_7d54e5:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_7d54f3
mov dword ptr [eax], 0
loc_7d54f3:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
