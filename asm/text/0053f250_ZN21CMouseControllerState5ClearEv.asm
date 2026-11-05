.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CMouseControllerState5ClearEv
.text segment byte public use32 'CODE'
_ZN21CMouseControllerState5ClearEv:
xor al, al
mov byte ptr [ecx], al
mov byte ptr [ecx + 1], al
mov byte ptr [ecx + 2], al
mov byte ptr [ecx + 3], al
mov byte ptr [ecx + 4], al
mov byte ptr [ecx + 5], al
mov byte ptr [ecx + 6], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
