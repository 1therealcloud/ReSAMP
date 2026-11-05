.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwResourcesEmptyArena:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __rwResHeapClose:near
extern __rwResHeapInit:near
extern unk_c9bc58:byte
extern unk_c9bc5c:byte
public _RwResourcesSetArenaSize
public loc_8080de
public loc_8080e9
public loc_808164
.text segment byte public use32 'CODE'
_RwResourcesSetArenaSize:
mov eax, dword ptr ds:[unk_c9bc5c]
sub esp, 8
test eax, eax
push esi
push edi
jne short loc_8080e9
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 0154h], eax
loc_8080de:
pop edi
mov eax, 1
pop esi
add esp, 8
ret
loc_8080e9:
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [esp + 014h]
lea esi, [edx + eax*1]
mov dword ptr [esi], edi
call near ptr _RwResourcesEmptyArena
mov ecx, dword ptr [esi + 0Ch]
push ecx
call near ptr __rwResHeapClose
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 03040Bh
push edi
call dword ptr [ecx + 0134h]
add esp, 010h
mov dword ptr [esi + 0Ch], eax
test eax, eax
push edi
jne short loc_808164
push 080000013h
mov dword ptr [esi], eax
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_808164:
push eax
call near ptr __rwResHeapInit
add esp, 8
test eax, eax
jne near ptr loc_8080de
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
push 0
push 0Ch
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
add esp, 8
ret
db 090h
.text ends
end
