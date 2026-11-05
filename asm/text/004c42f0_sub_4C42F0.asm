.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C42F0
public loc_4c42ff
.text segment byte public use32 'CODE'
_sub_4C42F0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_4c42ff
or byte ptr [ecx + 012h], 1
ret 4
loc_4c42ff:
and byte ptr [ecx + 012h], 0FEh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
