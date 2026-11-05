.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_c0fcb5:byte
public _sub_611B80
.text segment byte public use32 'CODE'
_sub_611B80:
mov al, byte ptr ds:[unk_c0fcb5]
fld dword ptr ds:[fOne]
ret
db 090h,090h,090h,090h
.text ends
end
