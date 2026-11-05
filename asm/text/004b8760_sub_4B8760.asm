.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85b900:byte
public _sub_4B8760
.text segment byte public use32 'CODE'
_sub_4B8760:
fld dword ptr ds:[unk_85b900]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
