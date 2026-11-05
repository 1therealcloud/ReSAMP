.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_:near
extern _Z8_rwerroriz:near
public __rwStringStreamFindAndRead
public loc_80a543
public loc_80a5a6
public loc_80a5d6
public loc_80a622
public loc_80a62a
public loc_80a637
public loc_80a63f
public loc_80a64b
public loc_80a675
public loc_80a67e
public loc_80a684
public loc_80a693
public loc_80a6e7
public loc_80a6ef
public loc_80a6f5
public loc_80a704
public loc_80a729
public loc_80a735
public loc_80a73b
public loc_80a748
.text segment byte public use32 'CODE'
__rwStringStreamFindAndRead:
sub esp, 09Ch
lea eax, [esp + 0Ch]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
lea edx, [esp + 018h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0B0h]
push edi
push 0
push eax
push ecx
push edx
push esi
call near ptr _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_
add esp, 014h
test eax, eax
je near ptr loc_80a62a
loc_80a543:
mov eax, dword ptr [esp + 01Ch]
cmp eax, 034000h
jb short loc_80a5a6
cmp eax, 036003h
ja short loc_80a5a6
mov eax, dword ptr [esp + 028h]
cmp eax, 2
je short loc_80a5d6
cmp eax, 013h
je near ptr loc_80a693
mov eax, dword ptr [esp + 010h]
push eax
push esi
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
test eax, eax
je near ptr loc_80a62a
lea ecx, [esp + 01Ch]
push 0
lea edx, [esp + 014h]
push ecx
lea eax, [esp + 030h]
push edx
push eax
push esi
call near ptr _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_
add esp, 014h
test eax, eax
jne short loc_80a543
pop edi
pop esi
pop ebp
pop ebx
add esp, 09Ch
ret
loc_80a5a6:
push 080000004h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 09Ch
ret
loc_80a5d6:
mov eax, dword ptr [esp + 0B0h]
mov ebp, dword ptr [esp + 010h]
test eax, eax
mov dword ptr [esp + 014h], eax
jne short loc_80a637
mov edx, dword ptr ds:[_RwEngineInstance]
push 030002h
push ebp
call dword ptr [edx + 0134h]
add esp, 8
mov dword ptr [esp + 014h], eax
test eax, eax
jne short loc_80a637
push ebp
push 080000013h
mov dword ptr [esp + 028h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 02Ch], eax
lea eax, [esp + 028h]
push eax
loc_80a622:
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
loc_80a62a:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 09Ch
ret
loc_80a637:
mov ebx, dword ptr [esp + 014h]
test ebp, ebp
jbe short loc_80a684
loc_80a63f:
cmp ebp, 040h
mov esi, 040h
ja short loc_80a64b
mov esi, ebp
loc_80a64b:
mov edx, dword ptr [esp + 0B4h]
lea ecx, [esp + 02Ch]
push esi
push ecx
push edx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, esi
jne short loc_80a62a
sub ebp, esi
test esi, esi
jbe short loc_80a67e
lea ecx, [esp + 02Ch]
mov eax, ebx
sub ecx, ebx
mov edi, esi
loc_80a675:
mov dl, byte ptr [ecx + eax*1]
mov byte ptr [eax], dl
inc eax
dec edi
jne short loc_80a675
loc_80a67e:
add ebx, esi
test ebp, ebp
ja short loc_80a63f
loc_80a684:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 09Ch
ret
loc_80a693:
mov eax, dword ptr [esp + 0B0h]
mov edi, dword ptr [esp + 010h]
test eax, eax
mov ebp, eax
mov dword ptr [esp + 014h], 0
jne short loc_80a6ef
mov eax, dword ptr ds:[_RwEngineInstance]
push 030002h
push edi
call dword ptr [eax + 0134h]
mov ebp, eax
add esp, 8
test ebp, ebp
jne short loc_80a6e7
push edi
push 080000013h
mov dword ptr [esp + 028h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 028h]
mov dword ptr [esp + 02Ch], eax
push ecx
jmp near ptr loc_80a622
loc_80a6e7:
mov dword ptr [esp + 014h], 1
loc_80a6ef:
test edi, edi
mov ebx, ebp
jbe short loc_80a73b
loc_80a6f5:
cmp edi, 080h
mov esi, 080h
ja short loc_80a704
mov esi, edi
loc_80a704:
mov eax, dword ptr [esp + 0B4h]
lea edx, [esp + 02Ch]
push esi
push edx
push eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, esi
jne short loc_80a748
sub edi, esi
mov eax, 0
shr esi, 1
je short loc_80a735
loc_80a729:
mov cl, byte ptr [esp + eax*2 + 02Ch]
mov byte ptr [eax + ebx*1], cl
inc eax
cmp eax, esi
jb short loc_80a729
loc_80a735:
add ebx, esi
test edi, edi
ja short loc_80a6f5
loc_80a73b:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 09Ch
ret
loc_80a748:
mov eax, dword ptr [esp + 014h]
test eax, eax
je near ptr loc_80a62a
mov edx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [edx + 0138h]
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 09Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
