.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpHAnimKeyFrameStreamGetSize
.text segment byte public use32 'CODE'
_RpHAnimKeyFrameStreamGetSize:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 4]
lea eax, [eax + eax*8]
shl eax, 2
ret
db 090h,090h
.text ends
end
