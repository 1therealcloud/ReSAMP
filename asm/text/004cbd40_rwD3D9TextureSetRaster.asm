.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwD3D9TextureSetRaster
.text segment byte public use32 'CODE'
__rwD3D9TextureSetRaster:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx], eax
mov eax, 1
ret
.text ends
end
