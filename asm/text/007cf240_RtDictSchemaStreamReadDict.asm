.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
extern __rwSListCreate:near
extern __rwSListDestroy:near
extern __rwSListDestroyEndEntries:near
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
extern __rwSListGetEntry:near
extern __rwSListGetNewEntry:near
extern __rwSListGetNumEntries:near
public _RtDictSchemaStreamReadDict
public loc_7cf26c
public loc_7cf288
public loc_7cf2a7
public loc_7cf2f6
public loc_7cf33e
public loc_7cf3a5
public loc_7cf3b1
public loc_7cf3ca
public loc_7cf3d8
public loc_7cf3f5
public loc_7cf402
public loc_7cf428
public loc_7cf445
public loc_7cf457
public loc_7cf479
.text segment byte public use32 'CODE'
_RtDictSchemaStreamReadDict:
sub esp, 010h
db 08Dh,044h,024h,00h ; lea eax, [esp]
lea ecx, [esp + 4]
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
push esi
push edi
push eax
push ecx
push 1
push ebp
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_7cf26c
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7cf26c:
mov ebx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 010h]
cmp edx, dword ptr [ebx + 0Ch]
jae short loc_7cf288
push ebp
call dword ptr [ebx + 02Ch]
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7cf288:
mov eax, dword ptr [esp + 014h]
lea ecx, [esp + 028h]
push eax
push ecx
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
test eax, eax
jne short loc_7cf2a7
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7cf2a7:
mov edx, dword ptr [ebx + 4]
mov eax, dword ptr ds:[_RwEngineInstance]
or edx, 030000h
push edx
push 8
call dword ptr [eax + 0134h]
mov esi, eax
add esp, 8
test esi, esi
jne short loc_7cf2f6
push 8
push 080000013h
mov dword ptr [esp + 020h], 01BFh
call near ptr _Z8_rwerroriz
lea ecx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7cf2f6:
mov edx, dword ptr [ebx + 4]
or edx, 030000h
push edx
push 4
call near ptr __rwSListCreate
add esp, 8
mov dword ptr [esi + 4], eax
test eax, eax
je near ptr loc_7cf3b1
mov dword ptr [esi], ebx
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx + 010h]
or eax, 030000h
push eax
push ecx
call near ptr __rwSListGetNewEntry
add esp, 8
test eax, eax
je short loc_7cf3a5
mov dword ptr [eax], esi
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_7cf479
loc_7cf33e:
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [ebx + 8]
dec ecx
lea edx, [esp + 014h]
mov dword ptr [esp + 028h], ecx
lea ecx, [esp + 010h]
push ecx
push edx
push eax
push ebp
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_7cf3ca
push ebp
call dword ptr [ebx + 028h]
mov edi, eax
add esp, 4
test edi, edi
je short loc_7cf3ca
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
mov edx, dword ptr [ecx + 4]
or edx, 030000h
push edx
push eax
call near ptr __rwSListGetNewEntry
mov dword ptr [eax], edi
mov ecx, dword ptr [esi]
push edi
call dword ptr [ecx + 018h]
push edi
call dword ptr [ebx + 01Ch]
mov eax, dword ptr [esp + 038h]
add esp, 010h
test eax, eax
jne short loc_7cf33e
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7cf3a5:
mov edx, dword ptr [esi + 4]
push edx
call near ptr __rwSListDestroy
add esp, 4
loc_7cf3b1:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7cf3ca:
mov eax, dword ptr [esi]
cmp esi, dword ptr [eax + 014h]
jne short loc_7cf3d8
mov dword ptr [eax + 014h], 0
loc_7cf3d8:
mov ebx, dword ptr [esi]
mov edx, dword ptr [ebx + 010h]
push edx
call near ptr __rwSListGetBegin
mov edi, eax
mov eax, dword ptr [ebx + 010h]
push eax
call near ptr __rwSListGetEnd
add esp, 8
cmp edi, eax
je short loc_7cf428
loc_7cf3f5:
cmp esi, dword ptr [edi]
je short loc_7cf402
add edi, 4
cmp edi, eax
jne short loc_7cf3f5
jmp short loc_7cf428
loc_7cf402:
mov ecx, dword ptr [ebx + 010h]
push ecx
call near ptr __rwSListGetNumEntries
mov edx, dword ptr [ebx + 010h]
dec eax
push eax
push edx
call near ptr __rwSListGetEntry
mov eax, dword ptr [eax]
push 1
mov dword ptr [edi], eax
mov ecx, dword ptr [ebx + 010h]
push ecx
call near ptr __rwSListDestroyEndEntries
add esp, 014h
loc_7cf428:
mov edx, dword ptr [esi + 4]
push edx
call near ptr __rwSListGetEnd
mov ebx, eax
mov eax, dword ptr [esi + 4]
push eax
call near ptr __rwSListGetBegin
mov edi, eax
add esp, 8
cmp edi, ebx
je short loc_7cf457
loc_7cf445:
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi]
push eax
add edi, 4
call dword ptr [ecx + 01Ch]
add esp, 4
cmp edi, ebx
jne short loc_7cf445
loc_7cf457:
mov edx, dword ptr [esi + 4]
push edx
call near ptr __rwSListDestroy
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7cf479:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
