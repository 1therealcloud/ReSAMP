.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public __rwD3D9CubeRasterSelectFace
.text segment byte public use32 'CODE'
__rwD3D9CubeRasterSelectFace:
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov eax, dword ptr [esp + 4]
mov dl, byte ptr [ecx + eax*1 + 9]
lea eax, [ecx + eax*1 + 9]
mov cl, byte ptr [esp + 8]
and dl, 0Fh
shl cl, 4
or dl, cl
mov byte ptr [eax], dl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
