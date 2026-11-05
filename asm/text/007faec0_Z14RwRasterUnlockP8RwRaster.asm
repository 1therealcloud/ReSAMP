.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z14RwRasterUnlockP8RwRaster
.text segment byte public use32 'CODE'
_Z14RwRasterUnlockP8RwRaster:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push 0
push esi
push 0
call dword ptr [eax + 088h]
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
