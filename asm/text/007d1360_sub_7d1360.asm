.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1360
public loc_7d1374
.text segment byte public use32 'CODE'
sub_7d1360:
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + 0127h], 8
jae short loc_7d1374
or dword ptr [eax + 070h], 010000h
loc_7d1374:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
