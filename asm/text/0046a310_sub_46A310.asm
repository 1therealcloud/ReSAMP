.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_46A310
.text segment byte public use32 'CODE'
_sub_46A310:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 042Ah]
shl al, 5
xor al, dl
and al, 020h
xor dl, al
mov byte ptr [ecx + 042Ah], dl
ret 4
db 090h,090h,090h,090h
.text ends
end
