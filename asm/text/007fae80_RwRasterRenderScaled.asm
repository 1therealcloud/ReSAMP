.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RwRasterRenderScaled
.text segment byte public use32 'CODE'
_RwRasterRenderScaled:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push 0
push eax
push esi
call dword ptr [ecx + 090h]
add esp, 0Ch
mov eax, esi
pop esi
ret
.text ends
end
