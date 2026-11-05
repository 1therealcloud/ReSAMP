.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_407090
.text segment byte public use32 'CODE'
_sub_407090:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 6]
not al
and dl, al
mov byte ptr [ecx + 6], dl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
