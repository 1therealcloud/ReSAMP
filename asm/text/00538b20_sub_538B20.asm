.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_863a3c:byte
public _sub_538B20
.text segment byte public use32 'CODE'
_sub_538B20:
fld dword ptr ds:[unk_863a3c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
