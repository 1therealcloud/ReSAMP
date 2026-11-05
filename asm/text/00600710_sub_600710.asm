.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_600710
public loc_600714
public loc_600724
.text segment byte public use32 'CODE'
_sub_600710:
xor al, al
xor edx, edx
loc_600714:
cmp dword ptr [ecx + edx*4], 0C8h
jne short loc_600724
inc edx
cmp edx, 6
jl short loc_600714
ret
loc_600724:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
