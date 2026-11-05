.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetFileSize@8:byte
extern _streamHandles:byte
public _Z14GetGTA3ImgSizev
.text segment byte public use32 'CODE'
_Z14GetGTA3ImgSizev:
mov eax, dword ptr ds:[_streamHandles]
push 0
push eax
call dword ptr ds:[__imp__GetFileSize@8]
ret
db 090h
.text ends
end
