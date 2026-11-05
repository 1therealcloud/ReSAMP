.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c51c:byte
public _sub_5421F0
.text segment byte public use32 'CODE'
_sub_5421F0:
fld dword ptr ds:[unk_b7c51c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
