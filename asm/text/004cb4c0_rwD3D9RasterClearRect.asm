.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9RasterClearGeneric:near
public __rwD3D9RasterClearRect
.text segment byte public use32 'CODE'
__rwD3D9RasterClearRect:
mov eax, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
push eax
call near ptr _D3D9RasterClearGeneric
add esp, 4
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
