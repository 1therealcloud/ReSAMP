.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwD3D9RasterSubRaster
.text segment byte public use32 'CODE'
__rwD3D9RasterSubRaster:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 018h]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 014h], edx
mov dl, byte ptr [ecx + 020h]
mov byte ptr [eax + 020h], dl
mov cl, byte ptr [ecx + 023h]
mov byte ptr [eax + 023h], cl
mov dword ptr [eax + 4], 0
mov eax, 1
ret
db 090h,090h,090h
.text ends
end
