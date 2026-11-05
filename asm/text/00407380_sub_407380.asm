.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CRenderer18ms_lowLodDistScaleE:byte
public _sub_407380
.text segment byte public use32 'CODE'
_sub_407380:
fld dword ptr ds:[_ZN9CRenderer18ms_lowLodDistScaleE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
