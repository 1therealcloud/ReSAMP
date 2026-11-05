.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public __rwD3D9TextureHasAlpha
public loc_4c9eb6
.text segment byte public use32 'CODE'
__rwD3D9TextureHasAlpha:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
test eax, eax
je short loc_4c9eb6
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
movzx eax, byte ptr [eax + ecx*1 + 8]
ret
loc_4c9eb6:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
