.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public _rwD3D9RasterCtor
.text segment byte public use32 'CODE'
_rwD3D9RasterCtor:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov dword ptr [ecx + eax*1 + 01Ch], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
