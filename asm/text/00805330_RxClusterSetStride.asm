.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxClusterSetStride
.text segment byte public use32 'CODE'
_RxClusterSetStride:
mov eax, dword ptr [esp + 4]
mov cx, word ptr [esp + 8]
mov word ptr [eax + 2], cx
ret
db 090h,090h
.text ends
end
