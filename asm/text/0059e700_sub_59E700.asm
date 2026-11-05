.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_59E700
public loc_59e705
public loc_59e716
.text segment byte public use32 'CODE'
_sub_59E700:
xor eax, eax
lea edx, [ecx + 1]
loc_59e705:
cmp byte ptr [edx], 0
je short loc_59e716
inc eax
add edx, 020h
cmp eax, 040h
jl short loc_59e705
xor eax, eax
ret
loc_59e716:
shl eax, 5
add eax, ecx
ret
db 090h,090h,090h,090h
.text ends
end
