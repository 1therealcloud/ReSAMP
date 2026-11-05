.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CBike3FixEv
.text segment byte public use32 'CODE'
_ZN5CBike3FixEv:
and byte ptr [ecx + 042Ah], 0FEh
and byte ptr [ecx + 0614h], 0BFh
xor al, al
mov byte ptr [ecx + 065Ch], al
mov byte ptr [ecx + 065Dh], al
ret
db 090h,090h,090h
.text ends
end
