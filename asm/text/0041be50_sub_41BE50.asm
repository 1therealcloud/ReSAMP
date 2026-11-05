.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41BE50
public loc_41be59
.text segment byte public use32 'CODE'
_sub_41BE50:
test byte ptr [ecx + 01Eh], 7
jne short loc_41be59
xor eax, eax
ret
loc_41be59:
mov eax, 1
ret
db 090h
.text ends
end
