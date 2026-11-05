.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __rwResHeapInit:near
extern unk_c9bc58:byte
extern unk_c9bc5c:byte
public __rwResourcesOpen
public loc_807cf7
public loc_807d3e
public loc_807d45
.text segment byte public use32 'CODE'
__rwResourcesOpen:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 010h
mov dword ptr ds:[unk_c9bc58], ecx
push esi
push edi
mov edi, dword ptr [eax + 0154h]
lea esi, [eax + ecx*1]
test edi, edi
jbe near ptr loc_807d3e
push 04040Bh
push edi
call dword ptr [eax + 0134h]
add esp, 8
mov dword ptr [esi + 0Ch], eax
test eax, eax
push edi
jne short loc_807cf7
push 080000013h
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 014h], eax
lea eax, [esp + 010h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
add esp, 010h
ret
loc_807cf7:
push eax
call near ptr __rwResHeapInit
add esp, 8
test eax, eax
jne short loc_807d45
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
push 0
push 0Ch
mov dword ptr [esp + 01Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 020h], eax
lea eax, [esp + 01Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
add esp, 010h
ret
loc_807d3e:
mov dword ptr [esi + 0Ch], 0
loc_807d45:
lea eax, [esi + 010h]
lea ecx, [esi + 018h]
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 01Ch], ecx
mov dword ptr [eax], eax
mov dword ptr [ecx], ecx
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi], edi
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov eax, dword ptr ds:[unk_c9bc5c]
inc eax
pop edi
mov dword ptr ds:[unk_c9bc5c], eax
mov eax, dword ptr [esp + 018h]
pop esi
add esp, 010h
ret
.text ends
end
