.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CVehicle20ClearGettingOutFlagsEh
.text segment byte public use32 'CODE'
_ZN8CVehicle20ClearGettingOutFlagsEh:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 0487h]
not al
and dl, al
mov byte ptr [ecx + 0487h], dl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
