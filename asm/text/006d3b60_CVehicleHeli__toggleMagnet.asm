.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CVehicleHeli__toggleMagnet
.text segment byte public use32 'CODE'
_CVehicleHeli__toggleMagnet:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 04A8h]
shl al, 5
xor al, dl
and al, 060h
xor dl, al
mov byte ptr [ecx + 04A8h], dl
ret 4
db 090h,090h,090h,090h
.text ends
end
