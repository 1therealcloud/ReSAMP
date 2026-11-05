.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern _RwStreamReadReal:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
extern unk_c97900:byte
extern unk_c9b920:byte
public _RtAnimAnimationRead
public loc_7ccf54
public loc_7ccf6c
public loc_7ccf8a
public loc_7ccf9b
public loc_7ccfb6
public loc_7ccfcb
public loc_7ccfd7
public loc_7ccffe
public loc_7cd018
public loc_7cd033
public loc_7cd04e
public loc_7cd069
public loc_7cd08e
public loc_7cd09e
public loc_7cd0c2
public loc_7cd11c
public loc_7cd130
public loc_7cd145
public loc_7cd14e
.text segment byte public use32 'CODE'
_RtAnimAnimationRead:
sub esp, 020h
mov eax, dword ptr [esp + 024h]
push edi
push eax
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov edi, eax
add esp, 0Ch
test edi, edi
mov dword ptr [esp + 028h], edi
jne short loc_7ccf54
pop edi
add esp, 020h
ret
loc_7ccf54:
push 0
push 0
push 01Bh
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_7ccf6c
pop edi
add esp, 020h
ret
loc_7ccf6c:
push ebx
push ebp
push esi
lea ecx, [esp + 014h]
push 4
push ecx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7ccf8a
xor esi, esi
jmp near ptr loc_7cd130
loc_7ccf8a:
cmp dword ptr [esp + 014h], 0100h
je short loc_7ccf9b
xor esi, esi
jmp near ptr loc_7cd130
loc_7ccf9b:
lea edx, [esp + 010h]
push 4
push edx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7ccfb6
xor esi, esi
jmp near ptr loc_7cd130
loc_7ccfb6:
mov edx, dword ptr ds:[unk_c97900]
xor eax, eax
test edx, edx
jle short loc_7ccfd7
mov esi, dword ptr [esp + 010h]
mov ecx, offset unk_c9b920
loc_7ccfcb:
cmp dword ptr [ecx], esi
je short loc_7ccffe
inc eax
add ecx, 030h
cmp eax, edx
jl short loc_7ccfcb
loc_7ccfd7:
push 2
mov dword ptr [esp + 02Ch], 01B7h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 030h], eax
lea eax, [esp + 02Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor esi, esi
jmp near ptr loc_7cd130
loc_7ccffe:
lea eax, [eax + eax*2]
shl eax, 4
add eax, offset unk_c9b920
test eax, eax
mov dword ptr [esp + 028h], eax
jne short loc_7cd018
xor esi, esi
jmp near ptr loc_7cd130
loc_7cd018:
lea ecx, [esp + 020h]
push 4
push ecx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd033
xor esi, esi
jmp near ptr loc_7cd130
loc_7cd033:
lea edx, [esp + 01Ch]
push 4
push edx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd04e
xor esi, esi
jmp near ptr loc_7cd130
loc_7cd04e:
lea eax, [esp + 018h]
push 4
push eax
push edi
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
jne short loc_7cd069
xor esi, esi
jmp near ptr loc_7cd130
loc_7cd069:
mov edx, dword ptr ds:[unk_c97900]
mov ecx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 020h]
xor eax, eax
mov dword ptr [esp + 024h], ecx
test edx, edx
jle short loc_7cd09e
mov esi, dword ptr [esp + 010h]
mov ecx, offset unk_c9b920
loc_7cd08e:
cmp dword ptr [ecx], esi
je short loc_7cd0c2
inc eax
add ecx, 030h
cmp eax, edx
jl short loc_7cd08e
mov edi, dword ptr [esp + 034h]
loc_7cd09e:
push 2
mov dword ptr [esp + 02Ch], 01B7h
call near ptr _Z8_rwerroriz
lea edx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor esi, esi
jmp short loc_7cd130
loc_7cd0c2:
lea edi, [eax + eax*2]
shl edi, 4
add edi, offset unk_c9b920
test edi, edi
je short loc_7cd14e
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [edi + 02Ch]
imul eax, ebx
push 03001Bh
lea edx, [eax + ecx*1 + 018h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0134h]
mov ecx, dword ptr [esp + 02Ch]
mov esi, eax
add esp, 8
lea eax, [esi + 018h]
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 8], ebp
mov dword ptr [esi], edi
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr [edi + 02Ch]
test ecx, ecx
jle short loc_7cd145
mov edx, dword ptr [edi + 8]
imul edx, ebx
add edx, eax
mov dword ptr [esi + 014h], edx
loc_7cd11c:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 028h]
push esi
push eax
call dword ptr [ecx + 020h]
mov edi, dword ptr [esp + 03Ch]
add esp, 8
loc_7cd130:
push 0
push edi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
mov eax, esi
pop esi
pop ebp
pop ebx
pop edi
add esp, 020h
ret
loc_7cd145:
mov dword ptr [esi + 014h], 0
jmp short loc_7cd11c
loc_7cd14e:
mov edi, dword ptr [esp + 034h]
xor esi, esi
jmp short loc_7cd130
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
