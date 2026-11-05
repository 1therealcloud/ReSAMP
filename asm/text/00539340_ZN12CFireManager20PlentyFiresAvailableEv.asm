.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CFireManager20PlentyFiresAvailableEv
public loc_539344
public loc_53934f
public loc_53935b
.text segment byte public use32 'CODE'
_ZN12CFireManager20PlentyFiresAvailableEv:
xor edx, edx
xor eax, eax
loc_539344:
test byte ptr [ecx], 1
jne short loc_53934f
inc edx
cmp edx, 6
jge short loc_53935b
loc_53934f:
inc eax
add ecx, 028h
cmp eax, 03Ch
jl short loc_539344
xor al, al
ret
loc_53935b:
mov al, 1
ret
db 090h,090h
.text ends
end
