.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _cameraMinVisibleCoord:byte
public _sub_420BC0
.text segment byte public use32 'CODE'
_sub_420BC0:
fld dword ptr ds:[_cameraMinVisibleCoord]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
