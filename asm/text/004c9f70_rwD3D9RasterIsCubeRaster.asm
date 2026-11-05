.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public __rwD3D9RasterIsCubeRaster
.text segment byte public use32 'CODE'
__rwD3D9RasterIsCubeRaster:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
movzx eax, byte ptr [ecx + eax*1 + 9]
and eax, 0Fh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
