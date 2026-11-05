.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public __rwD3D9RasterRemoveAlphaFlag
.text segment byte public use32 'CODE'
__rwD3D9RasterRemoveAlphaFlag:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov byte ptr [ecx + eax*1 + 8], 0
ret
.text ends
end
