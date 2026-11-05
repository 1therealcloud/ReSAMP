.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c4f0:byte
public _GetFarClip
.text segment byte public use32 'CODE'
_GetFarClip:
fld dword ptr ds:[unk_b7c4f0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
