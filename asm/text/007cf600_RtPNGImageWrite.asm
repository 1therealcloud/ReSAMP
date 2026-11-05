.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PNGFlush:near
extern PNGFree:near
extern PNGMalloc:near
extern PNGWrite:near
extern _RwEngineInstance:byte
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern __setjmp3:near
extern a1_0_12:byte
extern png_create_info_struct:near
extern sub_7cffa0:near
extern sub_7d0250:near
extern sub_7d03b0:near
extern sub_7d06c0:near
extern sub_7d0a40:near
extern sub_7d1340:near
extern sub_7d1d60:near
extern sub_7d2130:near
extern sub_7d2630:near
extern sub_7d2c20:near
public RtPNGImageWrite
public loc_7cf68b
public loc_7cf6be
public loc_7cf6ee
public loc_7cf73c
public loc_7cf74e
public loc_7cf762
public loc_7cf7da
public loc_7cf80b
public loc_7cf833
public loc_7cf838
public loc_7cf894
public loc_7cf89d
public loc_7cf8a9
public loc_7cf8ba
public loc_7cf901
public loc_7cf92c
.text segment byte public use32 'CODE'
RtPNGImageWrite:
push ebp
mov ebp, esp
sub esp, 028h
mov eax, dword ptr [ebp + 0Ch]
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
xor esi, esi
push edi
cmp eax, esi
je near ptr loc_7cf92c
cmp ebx, esi
je near ptr loc_7cf92c
push eax
push 2
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov edi, eax
add esp, 0Ch
cmp edi, esi
mov dword ptr [ebp - 024h], edi
je near ptr loc_7cf894
mov dword ptr [ebp - 01Ch], esi
push offset PNGFree
mov dword ptr [ebp - 010h], esi
push offset PNGMalloc
mov dword ptr [ebp - 0Ch], esi
push esi
mov dword ptr [ebp - 018h], esi
push esi
mov dword ptr [ebp - 8], esi
push esi
mov dword ptr [ebp - 4], esi
push esi
mov dword ptr [ebp - 028h], esi
push offset a1_0_12
mov dword ptr [ebp - 014h], esi
call near ptr sub_7d03b0
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
add esp, 01Ch
cmp eax, esi
jne short loc_7cf68b
push esi
push edi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cf68b:
mov eax, dword ptr [ebp - 4]
push eax
call near ptr png_create_info_struct
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
add esp, 4
cmp eax, esi
push esi
jne short loc_7cf6be
push edi
call near ptr _Z13RwStreamCloseP8RwStreamPv
lea ecx, [ebp - 4]
push esi
push ecx
call near ptr sub_7d0a40
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cf6be:
mov edx, dword ptr [ebp - 4]
push edx
call near ptr __setjmp3
add esp, 8
test eax, eax
je short loc_7cf6ee
mov eax, dword ptr [ebp - 024h]
push esi
push eax
call near ptr _Z13RwStreamCloseP8RwStreamPv
lea ecx, [ebp - 4]
push esi
push ecx
call near ptr sub_7d0a40
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cf6ee:
mov edx, dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 4]
push offset PNGFlush
push offset PNGWrite
push edx
push eax
call near ptr sub_7d2c20
mov ebx, dword ptr [ebp + 8]
add esp, 010h
mov edi, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebx + 4]
mov edx, dword ptr [ebx + 8]
mov dword ptr [ebp - 028h], ecx
cmp edi, 4
mov dword ptr [ebp - 014h], edx
je short loc_7cf74e
mov eax, 8
cmp edi, eax
je short loc_7cf73c
cmp edi, 020h
jne short loc_7cf762
mov dword ptr [ebp - 01Ch], eax
mov dword ptr [ebp - 010h], 6
mov dword ptr [ebp - 0Ch], esi
jmp short loc_7cf762
loc_7cf73c:
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebx + 018h]
mov dword ptr [ebp - 010h], 3
mov dword ptr [ebp - 0Ch], eax
jmp short loc_7cf762
loc_7cf74e:
mov ecx, dword ptr [ebx + 018h]
mov dword ptr [ebp - 01Ch], 4
mov dword ptr [ebp - 010h], 3
mov dword ptr [ebp - 0Ch], ecx
loc_7cf762:
mov edx, dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [ebp - 014h]
push esi
push esi
push esi
push edx
mov edx, dword ptr [ebp - 028h]
push eax
mov eax, dword ptr [ebp - 8]
push ecx
mov ecx, dword ptr [ebp - 4]
push edx
push eax
push ecx
call near ptr sub_7d1d60
mov eax, dword ptr [ebp - 010h]
add esp, 024h
cmp eax, 3
jne near ptr loc_7cf833
mov esi, 1
mov ecx, edi
mov edx, dword ptr [ebp - 4]
push 03010Dh
shl esi, cl
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esi + esi*2]
push eax
call dword ptr [ecx + 0134h]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 03010Dh
push esi
call dword ptr [eax + 0134h]
mov edi, eax
add esp, 010h
xor eax, eax
test esi, esi
jle short loc_7cf80b
mov ecx, dword ptr [ebp - 020h]
add ecx, 2
loc_7cf7da:
mov edx, dword ptr [ebp - 0Ch]
inc eax
add ecx, 3
cmp eax, esi
mov dl, byte ptr [edx + eax*4 - 4]
mov byte ptr [ecx - 5], dl
mov edx, dword ptr [ebp - 0Ch]
mov dl, byte ptr [edx + eax*4 - 3]
mov byte ptr [ecx - 4], dl
mov edx, dword ptr [ebp - 0Ch]
mov dl, byte ptr [edx + eax*4 - 2]
mov byte ptr [ecx - 3], dl
mov edx, dword ptr [ebp - 0Ch]
mov dl, byte ptr [edx + eax*4 - 1]
mov byte ptr [edi + eax*1 - 1], dl
jl short loc_7cf7da
loc_7cf80b:
mov eax, dword ptr [ebp - 020h]
mov ecx, dword ptr [ebp - 8]
mov edx, dword ptr [ebp - 4]
push esi
push eax
push ecx
push edx
call near ptr sub_7d2130
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
push 0
push esi
push edi
push eax
push ecx
call near ptr sub_7d2630
add esp, 024h
jmp short loc_7cf838
loc_7cf833:
mov dword ptr [ebp - 020h], esi
xor edi, edi
loc_7cf838:
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 4]
push edx
push eax
call near ptr sub_7cffa0
mov ecx, dword ptr [ebp - 4]
push ecx
call near ptr sub_7d1340
mov eax, dword ptr [ebp - 014h]
mov edx, dword ptr [ebx + 014h]
mov esi, dword ptr [ebx + 010h]
push 03010Dh
shl eax, 2
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ebp - 028h], edx
call dword ptr [eax + 0134h]
mov dword ptr [ebp - 018h], eax
mov eax, dword ptr [ebp - 018h]
add esp, 014h
test eax, eax
jne short loc_7cf89d
lea ecx, [ebp - 4]
push 0
push ecx
call near ptr sub_7d0a40
mov edx, dword ptr [ebp - 024h]
push 0
push edx
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 010h
loc_7cf894:
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7cf89d:
mov ecx, dword ptr [ebp - 014h]
xor eax, eax
test ecx, ecx
jle short loc_7cf8ba
mov ecx, dword ptr [ebp - 028h]
loc_7cf8a9:
mov edx, dword ptr [ebp - 018h]
inc eax
mov dword ptr [edx + eax*4 - 4], ecx
mov edx, dword ptr [ebp - 014h]
add ecx, esi
cmp eax, edx
jl short loc_7cf8a9
loc_7cf8ba:
mov eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 4]
push eax
push ecx
call near ptr sub_7d06c0
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 4]
push edx
push eax
call near ptr sub_7d0250
mov eax, dword ptr [ebp - 020h]
add esp, 010h
test eax, eax
je short loc_7cf901
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [ebp - 4]
push eax
call dword ptr [edx + 0138h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ebp - 4]
push edi
call dword ptr [ecx + 0138h]
add esp, 8
loc_7cf901:
mov eax, dword ptr [ebp - 018h]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
lea eax, [ebp - 8]
lea ecx, [ebp - 4]
push eax
push ecx
call near ptr sub_7d0a40
mov edx, dword ptr [ebp - 024h]
push 0
push edx
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 014h
loc_7cf92c:
pop edi
mov eax, ebx
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
