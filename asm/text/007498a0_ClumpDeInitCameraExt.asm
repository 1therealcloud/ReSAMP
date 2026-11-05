.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ClumpDeInitCameraExt
.text segment byte public use32 'CODE'
_ClumpDeInitCameraExt:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
