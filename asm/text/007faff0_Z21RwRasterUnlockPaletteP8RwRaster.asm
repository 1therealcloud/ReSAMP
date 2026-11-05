.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z21RwRasterUnlockPaletteP8RwRaster
.text segment byte public use32 'CODE'
_Z21RwRasterUnlockPaletteP8RwRaster:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push 0
push esi
push 0
call dword ptr [eax + 0A8h]
mov al, byte ptr [esi + 022h]
add esp, 0Ch
and al, 0E7h
mov byte ptr [esi + 022h], al
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
