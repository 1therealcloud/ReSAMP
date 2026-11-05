.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern _RwStreamReadReal:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c97900:byte
extern unk_c9b920:byte
public _RtAnimAnimationStreamRead
public loc_7cd247
public loc_7cd25b
public loc_7cd277
public loc_7cd28c
public loc_7cd298
public loc_7cd2c2
public loc_7cd2dd
public loc_7cd2f9
public loc_7cd315
public loc_7cd329
public loc_7cd333
public loc_7cd358
public loc_7cd364
public loc_7cd38e
public loc_7cd3eb
public loc_7cd3f2
.text segment byte public use32 'CODE'
_RtAnimAnimationStreamRead:
sub esp, 020h
lea eax, [esp + 4]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 034h]
push 4
push eax
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd247
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7cd247:
cmp dword ptr [esp + 014h], 0100h
je short loc_7cd25b
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 020h
ret
loc_7cd25b:
lea ecx, [esp + 010h]
push 4
push ecx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd277
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7cd277:
mov edx, dword ptr ds:[unk_c97900]
xor eax, eax
test edx, edx
jle short loc_7cd298
mov esi, dword ptr [esp + 010h]
mov ecx, offset unk_c9b920
loc_7cd28c:
cmp dword ptr [ecx], esi
je short loc_7cd2c2
inc eax
add ecx, 030h
cmp eax, edx
jl short loc_7cd28c
loc_7cd298:
push 2
mov dword ptr [esp + 02Ch], 01B7h
call near ptr _Z8_rwerroriz
lea edx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7cd2c2:
lea eax, [eax + eax*2]
shl eax, 4
add eax, offset unk_c9b920
test eax, eax
mov dword ptr [esp + 028h], eax
jne short loc_7cd2dd
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7cd2dd:
lea eax, [esp + 020h]
push 4
push eax
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd2f9
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7cd2f9:
lea ecx, [esp + 01Ch]
push 4
push ecx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd315
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7cd315:
lea edx, [esp + 018h]
push 4
push edx
push edi
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
jne short loc_7cd333
loc_7cd329:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 020h
ret
loc_7cd333:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr ds:[unk_c97900]
mov ebp, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], eax
xor eax, eax
test edx, edx
jle short loc_7cd364
mov esi, dword ptr [esp + 010h]
mov ecx, offset unk_c9b920
loc_7cd358:
cmp dword ptr [ecx], esi
je short loc_7cd38e
inc eax
add ecx, 030h
cmp eax, edx
jl short loc_7cd358
loc_7cd364:
push 2
mov dword ptr [esp + 02Ch], 01B7h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7cd38e:
lea edi, [eax + eax*2]
shl edi, 4
add edi, offset unk_c9b920
test edi, edi
je short loc_7cd329
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edi + 02Ch]
imul edx, ebx
push 03001Bh
lea ecx, [edx + eax*1 + 018h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0134h]
mov esi, eax
mov eax, dword ptr [esp + 02Ch]
add esp, 8
mov dword ptr [esi + 0Ch], eax
lea eax, [esi + 018h]
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebp
mov dword ptr [esi], edi
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr [edi + 02Ch]
test ecx, ecx
jle short loc_7cd3eb
mov ecx, dword ptr [edi + 8]
imul ecx, ebx
add ecx, eax
mov dword ptr [esi + 014h], ecx
jmp short loc_7cd3f2
loc_7cd3eb:
mov dword ptr [esi + 014h], 0
loc_7cd3f2:
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 028h]
push esi
push edx
call dword ptr [eax + 020h]
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h
.text ends
end
