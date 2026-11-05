.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpMaterialStreamRead:near
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern _Z10RwErrorSetP7RwError:near
extern _Z17RpMaterialDestroyP10RpMaterial:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial:near
extern _Z8_rwerroriz:near
public __rpMaterialListStreamRead
public loc_74e67a
public loc_74e6d8
public loc_74e6f0
public loc_74e701
public loc_74e70a
public loc_74e767
public loc_74e784
public loc_74e78e
public loc_74e7a7
public loc_74e7a9
public loc_74e81a
public loc_74e832
public loc_74e848
public loc_74e858
public loc_74e861
public loc_74e883
public loc_74e8c1
public loc_74e8db
public loc_74e8f9
public loc_74e911
public loc_74e91e
public loc_74e929
public loc_74e939
public loc_74e95c
.text segment byte public use32 'CODE'
__rpMaterialListStreamRead:
sub esp, 014h
lea eax, [esp + 4]
lea ecx, [esp + 8]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
push edi
push eax
push ecx
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74e95c
mov eax, dword ptr [esp + 014h]
cmp eax, 034000h
jb near ptr loc_74e939
cmp eax, 036003h
ja near ptr loc_74e939
lea edx, [esp + 010h]
push 4
push edx
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_74e95c
mov esi, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 010h]
xor edi, edi
cmp eax, edi
mov dword ptr [esi + 8], edi
mov dword ptr [esi], edi
mov dword ptr [esi + 4], edi
jne short loc_74e67a
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_74e67a:
cmp eax, edi
mov ebp, eax
jle near ptr loc_74e70a
lea ebx, [eax*4]
mov eax, dword ptr ds:[_RwEngineInstance]
push 01030008h
push ebx
call dword ptr [eax + 0134h]
add esp, 8
cmp eax, edi
jne short loc_74e701
push ebx
push 080000013h
mov dword ptr [esp + 024h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
mov ebx, dword ptr [esi]
add esp, 0Ch
cmp ebx, edi
je near ptr loc_74e929
mov ebp, dword ptr [esi + 4]
test ebp, ebp
jle short loc_74e6f0
loc_74e6d8:
mov edx, dword ptr [ebx + edi*4]
push edx
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
mov dword ptr [ebx + edi*4], 0
inc edi
cmp edi, ebp
jl short loc_74e6d8
loc_74e6f0:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
jmp near ptr loc_74e91e
loc_74e701:
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 8], ebp
loc_74e70a:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax*4]
push 010501h
push ecx
call dword ptr [edx + 0134h]
mov edx, dword ptr [esp + 030h]
mov ebx, eax
mov eax, dword ptr [esp + 018h]
lea ecx, [eax*4]
push ecx
push ebx
push edx
call near ptr _RwStreamReadInt32
add esp, 014h
test eax, eax
jne short loc_74e784
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
mov ebx, dword ptr [esi]
add esp, 4
cmp ebx, edi
je near ptr loc_74e929
mov ebp, dword ptr [esi + 4]
test ebp, ebp
jle near ptr loc_74e911
loc_74e767:
mov ecx, dword ptr [ebx + edi*4]
push ecx
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
mov dword ptr [ebx + edi*4], 0
inc edi
cmp edi, ebp
jl short loc_74e767
jmp near ptr loc_74e911
loc_74e784:
mov eax, dword ptr [esp + 010h]
xor ebp, ebp
cmp eax, edi
jg short loc_74e7a9
loc_74e78e:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
add esp, 4
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_74e7a7:
xor edi, edi
loc_74e7a9:
mov eax, dword ptr [ebx + ebp*4]
cmp eax, edi
jge near ptr loc_74e858
mov ecx, dword ptr [esp + 028h]
lea eax, [esp + 014h]
push eax
push edi
push 7
push ecx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74e8db
mov eax, dword ptr [esp + 014h]
cmp eax, 034000h
jb near ptr loc_74e883
cmp eax, 036003h
ja near ptr loc_74e883
mov edx, dword ptr [esp + 028h]
push edx
call near ptr _RpMaterialStreamRead
mov edi, eax
add esp, 4
test edi, edi
jne short loc_74e861
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
mov ebx, dword ptr [esi]
add esp, 4
test ebx, ebx
je short loc_74e848
mov ebp, dword ptr [esi + 4]
test ebp, ebp
jle short loc_74e832
loc_74e81a:
mov ecx, dword ptr [ebx + edi*4]
push ecx
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
mov dword ptr [ebx + edi*4], 0
inc edi
cmp edi, ebp
jl short loc_74e81a
loc_74e832:
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr [esi], 0
loc_74e848:
xor eax, eax
pop edi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_74e858:
mov ecx, dword ptr [esi]
mov edi, dword ptr [ecx + eax*4]
inc word ptr [edi + 018h]
loc_74e861:
push edi
push esi
call near ptr _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial
push edi
call near ptr _Z17RpMaterialDestroyP10RpMaterial
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
inc ebp
cmp ebp, eax
jl near ptr loc_74e7a7
jmp near ptr loc_74e78e
loc_74e883:
push 080000004h
mov dword ptr [esp + 020h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
mov ebx, dword ptr [esi]
add esp, 0Ch
cmp ebx, edi
je short loc_74e929
mov ebp, dword ptr [esi + 4]
xor edi, edi
test ebp, ebp
jle short loc_74e911
loc_74e8c1:
mov ecx, dword ptr [ebx + edi*4]
push ecx
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
mov dword ptr [ebx + edi*4], 0
inc edi
cmp edi, ebp
jl short loc_74e8c1
jmp short loc_74e911
loc_74e8db:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
mov ebx, dword ptr [esi]
add esp, 4
cmp ebx, edi
je short loc_74e929
mov ebp, dword ptr [esi + 4]
xor edi, edi
test ebp, ebp
jle short loc_74e911
loc_74e8f9:
mov ecx, dword ptr [ebx + edi*4]
push ecx
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
mov dword ptr [ebx + edi*4], 0
inc edi
cmp edi, ebp
jl short loc_74e8f9
loc_74e911:
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [edx + 0138h]
loc_74e91e:
add esp, 4
mov dword ptr [esi], 0
xor edi, edi
loc_74e929:
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 8], edi
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 014h
ret
loc_74e939:
push 080000004h
mov dword ptr [esp + 020h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_74e95c:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
