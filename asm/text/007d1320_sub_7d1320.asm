.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1320
public loc_7d1334
.text segment byte public use32 'CODE'
sub_7d1320:
mov eax, dword ptr [esp + 4]
mov ecx, 010h
cmp byte ptr [eax + 0127h], cl
jne short loc_7d1334
or dword ptr [eax + 070h], ecx
loc_7d1334:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
