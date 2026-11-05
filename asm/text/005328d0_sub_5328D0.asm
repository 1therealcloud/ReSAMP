.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5328D0
public loc_5328df
.text segment byte public use32 'CODE'
_sub_5328D0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5328df
or byte ptr [ecx + 012h], 020h
ret 4
loc_5328df:
and byte ptr [ecx + 012h], 0DFh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
