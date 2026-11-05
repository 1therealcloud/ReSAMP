.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _StrUpr
public loc_80a3b0
public loc_80a3c1
public loc_80a3c9
.text segment byte public use32 'CODE'
_StrUpr:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_80a3c9
mov cl, byte ptr [eax]
mov edx, eax
test cl, cl
je short loc_80a3c9
loc_80a3b0:
mov cl, byte ptr [edx]
cmp cl, 061h
jl short loc_80a3c1
cmp cl, 07Ah
jg short loc_80a3c1
sub cl, 020h
mov byte ptr [edx], cl
loc_80a3c1:
mov cl, byte ptr [edx + 1]
inc edx
test cl, cl
jne short loc_80a3b0
loc_80a3c9:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
