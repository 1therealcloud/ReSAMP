.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_73A2E0
.text segment byte public use32 'CODE'
_sub_73A2E0:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 025h]
shl al, 4
xor al, dl
and al, 010h
xor dl, al
mov byte ptr [ecx + 025h], dl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
