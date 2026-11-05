.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e7530:near
public sub_7d3e70
public loc_7d3e83
.text segment byte public use32 'CODE'
sub_7d3e70:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 06Ch], 040h
jne short loc_7d3e83
mov dword ptr [esp + 4], eax
jmp near ptr sub_7e7530
loc_7d3e83:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
