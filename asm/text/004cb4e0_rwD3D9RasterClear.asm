.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9RasterClearGeneric:near
extern __RwD3D9CurrentRasterTarget:byte
public __rwD3D9RasterClear
.text segment byte public use32 'CODE'
__rwD3D9RasterClear:
sub esp, 010h
xor eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [esp + 4], eax
mov eax, dword ptr ds:[__RwD3D9CurrentRasterTarget]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 010h]
mov eax, dword ptr [esp + 01Ch]
push esi
push eax
lea esi, [esp + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
call near ptr _D3D9RasterClearGeneric
add esp, 4
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
