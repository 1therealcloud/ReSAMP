.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9CurrentRasterTarget:byte
public __rwD3D9SetRasterContext
.text segment byte public use32 'CODE'
__rwD3D9SetRasterContext:
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[__RwD3D9CurrentRasterTarget], eax
mov eax, 1
ret
db 090h
.text ends
end
