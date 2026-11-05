.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c4ce:byte
public _sub_53D570
.text segment byte public use32 'CODE'
_sub_53D570:
mov ax, word ptr [esp + 4]
mov word ptr ds:[unk_b7c4ce], ax
ret
db 090h,090h,090h,090h
.text ends
end
