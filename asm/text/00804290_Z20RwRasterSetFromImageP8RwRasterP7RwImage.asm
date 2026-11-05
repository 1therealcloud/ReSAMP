.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z20RwRasterSetFromImageP8RwRasterP7RwImage
public loc_8042b6
public loc_8042bb
.text segment byte public use32 'CODE'
_Z20RwRasterSetFromImageP8RwRasterP7RwImage:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
push 0
push edi
push esi
call dword ptr [eax + 064h]
add esp, 0Ch
test eax, eax
je short loc_8042bb
test byte ptr [edi], 2
je short loc_8042b6
or byte ptr [esi + 022h], 1
loc_8042b6:
mov eax, esi
pop edi
pop esi
ret
loc_8042bb:
pop edi
xor eax, eax
pop esi
ret
.text ends
end
