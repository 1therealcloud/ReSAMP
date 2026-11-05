.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _StrLwr
public loc_80a3e0
public loc_80a3f1
public loc_80a3f9
.text segment byte public use32 'CODE'
_StrLwr:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_80a3f9
mov cl, byte ptr [eax]
mov edx, eax
test cl, cl
je short loc_80a3f9
loc_80a3e0:
mov cl, byte ptr [edx]
cmp cl, 041h
jl short loc_80a3f1
cmp cl, 05Ah
jg short loc_80a3f1
add cl, 020h
mov byte ptr [edx], cl
loc_80a3f1:
mov cl, byte ptr [edx + 1]
inc edx
test cl, cl
jne short loc_80a3e0
loc_80a3f9:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
