.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d13b0
public loc_7d13cd
.text segment byte public use32 'CODE'
sub_7d13b0:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 0123h]
test cl, cl
je short loc_7d13cd
mov ecx, dword ptr [eax + 070h]
or ecx, 2
mov dword ptr [eax + 070h], ecx
mov eax, 7
ret
loc_7d13cd:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
