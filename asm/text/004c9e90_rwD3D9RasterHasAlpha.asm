.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public __rwD3D9RasterHasAlpha
.text segment byte public use32 'CODE'
__rwD3D9RasterHasAlpha:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
movzx eax, byte ptr [ecx + eax*1 + 8]
ret
.text ends
end
