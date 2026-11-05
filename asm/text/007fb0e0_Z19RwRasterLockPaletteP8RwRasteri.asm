.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z19RwRasterLockPaletteP8RwRasteri
.text segment byte public use32 'CODE'
_Z19RwRasterLockPaletteP8RwRasteri:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 0Ch]
push ecx
push edx
call dword ptr [eax + 0A4h]
mov ecx, dword ptr [esp + 014h]
add esp, 0Ch
neg eax
sbb eax, eax
and eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
