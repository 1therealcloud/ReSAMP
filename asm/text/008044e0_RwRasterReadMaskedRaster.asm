.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwImageReadMaskedImage:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
public _RwRasterReadMaskedRaster
public loc_8044fd
public loc_804525
public loc_804542
.text segment byte public use32 'CODE'
_RwRasterReadMaskedRaster:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push esi
push edi
push eax
push ecx
call near ptr _RwImageReadMaskedImage
mov esi, eax
add esp, 8
test esi, esi
jne short loc_8044fd
pop edi
pop esi
ret
loc_8044fd:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 4]
push 0
push 0
push ecx
push eax
call near ptr _Z14RwRasterCreateiiii
mov edi, eax
add esp, 010h
test edi, edi
jne short loc_804525
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
xor eax, eax
pop edi
pop esi
ret
loc_804525:
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push esi
push edi
call dword ptr [edx + 064h]
add esp, 0Ch
test eax, eax
je short loc_804542
test byte ptr [esi], 2
je short loc_804542
or byte ptr [edi + 022h], 1
loc_804542:
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
mov eax, edi
pop edi
pop esi
ret
.text ends
end
