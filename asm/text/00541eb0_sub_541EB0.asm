.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_541EB0
public loc_541eb9
.text segment byte public use32 'CODE'
_sub_541EB0:
test byte ptr [ecx + 7], 1
je short loc_541eb9
xor eax, eax
ret
loc_541eb9:
movsx eax, byte ptr [ecx + 6]
ret
db 090h,090h
.text ends
end
