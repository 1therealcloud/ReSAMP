.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw12ms_fFarClipZE:byte
public _sub_420BD0
.text segment byte public use32 'CODE'
_sub_420BD0:
fld dword ptr ds:[_ZN5CDraw12ms_fFarClipZE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
