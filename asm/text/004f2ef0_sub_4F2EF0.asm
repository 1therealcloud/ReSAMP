.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F2EF0
public loc_4f2ef7
.text segment byte public use32 'CODE'
_sub_4F2EF0:
mov eax, dword ptr [esp + 4]
lea edx, [eax + 1]
loc_4f2ef7:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_4f2ef7
sub eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
