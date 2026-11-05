.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_809410
public loc_80941e
.text segment byte public use32 'CODE'
sub_809410:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_80941e
mov eax, dword ptr [eax]
ret
loc_80941e:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
