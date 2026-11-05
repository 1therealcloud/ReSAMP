.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d55b0
public loc_7d55d0
.text segment byte public use32 'CODE'
sub_7d55b0:
mov eax, dword ptr [esp + 4]
test eax, eax
mov eax, dword ptr [esp + 8]
je short loc_7d55d0
test eax, eax
je short loc_7d55d0
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d55d0
mov edx, dword ptr [eax + 0BCh]
mov dword ptr [ecx], edx
loc_7d55d0:
mov eax, dword ptr [eax + 0C0h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
