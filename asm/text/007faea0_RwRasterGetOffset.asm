.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwRasterGetOffset
.text segment byte public use32 'CODE'
_RwRasterGetOffset:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov cx, word ptr [eax + 01Ch]
mov word ptr [edx], cx
mov edx, dword ptr [esp + 0Ch]
mov cx, word ptr [eax + 01Eh]
mov word ptr [edx], cx
ret
db 090h,090h,090h,090h,090h
.text ends
end
