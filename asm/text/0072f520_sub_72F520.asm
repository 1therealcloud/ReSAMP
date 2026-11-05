.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87b7c:byte
extern unk_c87bc4:byte
public _sub_72F520
.text segment byte public use32 'CODE'
_sub_72F520:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[unk_c87b7c], al
mov byte ptr ds:[unk_c87bc4], al
ret
db 090h
.text ends
end
