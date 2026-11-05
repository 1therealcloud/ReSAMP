.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1340
public loc_7d135d
.text segment byte public use32 'CODE'
sub_7d1340:
mov eax, dword ptr [esp + 4]
mov cl, 8
cmp byte ptr [eax + 0127h], cl
jae short loc_7d135d
mov edx, dword ptr [eax + 070h]
mov byte ptr [eax + 0128h], cl
or edx, 4
mov dword ptr [eax + 070h], edx
loc_7d135d:
ret
db 090h,090h
.text ends
end
