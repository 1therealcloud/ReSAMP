.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c524:byte
public _sub_700C30
.text segment byte public use32 'CODE'
_sub_700C30:
fld dword ptr ds:[unk_b7c524]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
