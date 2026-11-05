.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c8897a:byte
public _sub_736920
.text segment byte public use32 'CODE'
_sub_736920:
movzx eax, byte ptr [esp + 4]
imul eax, eax, 07Ch
mov al, byte ptr [eax + unk_c8897a]
ret
db 090h
.text ends
end
