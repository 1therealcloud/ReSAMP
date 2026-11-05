.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_62F170
.text segment byte public use32 'CODE'
_sub_62F170:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx + 0244h], al
mov al, byte ptr [esp + 0Ch]
mov byte ptr [ecx + 0245h], dl
mov byte ptr [ecx + 0246h], al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
