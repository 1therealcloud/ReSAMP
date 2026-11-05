.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _BMPImageSetSpan:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z13RwImageCreateiii:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern _Z8_rwerroriz:near
public _RtBMPImageRead
public loc_7cdfb9
public loc_7cdfe3
public loc_7ce010
public loc_7ce04c
public loc_7ce07e
public loc_7ce0c7
public loc_7ce0cf
public loc_7ce0d7
public loc_7ce0e4
public loc_7ce0fc
public loc_7ce10e
public loc_7ce122
public loc_7ce129
public loc_7ce12e
public loc_7ce162
public loc_7ce1b5
public loc_7ce1ca
public loc_7ce1e8
public loc_7ce1ec
public loc_7ce208
public loc_7ce226
public loc_7ce25d
public loc_7ce27a
public loc_7ce29e
public loc_7ce2be
public loc_7ce342
public loc_7ce384
public loc_7ce386
public loc_7ce3e4
public loc_7ce452
public loc_7ce46b
public loc_7ce46f
public loc_7ce49b
public loc_7ce4c6
public loc_7ce4e5
public loc_7ce504
public loc_7ce531
public loc_7ce557
public loc_7ce566
public loc_7ce59e
.text segment byte public use32 'CODE'
_RtBMPImageRead:
sub esp, 0454h
mov eax, dword ptr [esp + 0458h]
push ebx
push ebp
push esi
push edi
push eax
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov ebp, eax
add esp, 0Ch
test ebp, ebp
mov dword ptr [esp + 024h], ebp
je near ptr loc_7ce0d7
lea ecx, [esp + 028h]
push 4
push ecx
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
je short loc_7cdfb9
push 0
push ebp
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7cdfb9:
mov edx, dword ptr [esp + 028h]
and edx, 0FFFFh
cmp edx, 04D42h
je short loc_7cdfe3
push 0
push ebp
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7cdfe3:
lea eax, [esp + 066h]
push 0Eh
push eax
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 0Eh
je short loc_7ce010
push 0
push ebp
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7ce010:
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 06Ch]
lea edx, [esp + 064h]
mov dword ptr [esp + 038h], ecx
lea esi, [eax - 4]
mov edi, eax
push esi
push edx
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, esi
je short loc_7ce04c
push 0
push ebp
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7ce04c:
add esi, 012h
cmp edi, 0Ch
mov dword ptr [esp + 014h], esi
jne short loc_7ce07e
movsx eax, word ptr [esp + 064h]
movsx ecx, word ptr [esp + 066h]
mov dx, word ptr [esp + 06Ah]
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 044h], ecx
mov word ptr [esp + 04Ah], dx
mov dword ptr [esp + 04Ch], 0
jmp short loc_7ce0fc
loc_7ce07e:
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 068h]
mov esi, dword ptr [esp + 080h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [esp + 044h], ecx
mov cx, word ptr [esp + 06Eh]
cmp eax, 2
mov word ptr [esp + 04Ah], cx
mov dword ptr [esp + 04Ch], eax
jne short loc_7ce0e4
push 080000009h
mov dword ptr [esp + 01Ch], 019Dh
call near ptr _Z8_rwerroriz
lea edx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push edx
loc_7ce0c7:
call near ptr _Z10RwErrorSetP7RwError
push 0
push ebp
loc_7ce0cf:
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 010h
loc_7ce0d7:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0454h
ret
loc_7ce0e4:
test esi, esi
jle short loc_7ce0fc
movsx eax, cx
mov edx, 1
mov ecx, eax
shl edx, cl
mov dword ptr [esp + 020h], eax
cmp esi, edx
jle short loc_7ce10e
loc_7ce0fc:
movsx ecx, word ptr [esp + 04Ah]
mov esi, 1
mov dword ptr [esp + 020h], ecx
shl esi, cl
mov eax, ecx
loc_7ce10e:
dec eax
je short loc_7ce129
sub eax, 3
je short loc_7ce129
sub eax, 4
je short loc_7ce122
mov eax, 020h
jmp short loc_7ce12e
loc_7ce122:
mov eax, 8
jmp short loc_7ce12e
loc_7ce129:
mov eax, 4
loc_7ce12e:
mov ecx, dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 048h]
push eax
push ecx
call near ptr _Z13RwImageCreateiii
mov ebx, eax
add esp, 0Ch
test ebx, ebx
mov dword ptr [esp + 010h], ebx
jne short loc_7ce162
push eax
push ebp
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7ce162:
push ebx
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
je near ptr loc_7ce208
cmp word ptr [esp + 04Ah], 8
jg short loc_7ce1ec
mov ebx, dword ptr [ebx + 018h]
cmp edi, 0Ch
jne near ptr loc_7ce226
lea edi, [esi + esi*2]
lea edx, [esp + 064h]
push edi
push edx
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
je short loc_7ce1b5
push 0
push ebp
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7ce1b5:
mov ecx, dword ptr [esp + 014h]
add ecx, edi
test esi, esi
mov dword ptr [esp + 014h], ecx
jle short loc_7ce1e8
lea ecx, [esp + 065h]
lea eax, [ebx + 2]
loc_7ce1ca:
mov dl, byte ptr [ecx + 1]
add ecx, 3
mov byte ptr [eax - 2], dl
mov dl, byte ptr [ecx - 3]
mov byte ptr [eax - 1], dl
mov dl, byte ptr [ecx - 4]
mov byte ptr [eax], dl
mov byte ptr [eax + 1], 0FFh
add eax, 4
dec esi
jne short loc_7ce1ca
loc_7ce1e8:
mov ebx, dword ptr [esp + 010h]
loc_7ce1ec:
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 014h]
sub eax, ecx
push eax
push ebp
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
test eax, eax
jne near ptr loc_7ce2be
loc_7ce208:
push ebx
call near ptr _Z14RwImageDestroyP7RwImage
push 0
push ebp
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7ce226:
cmp edi, 028h
jne short loc_7ce29e
lea edi, [esi*4]
lea eax, [esp + 064h]
push edi
push eax
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
je short loc_7ce25d
push 0
push ebp
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7ce25d:
mov ecx, dword ptr [esp + 014h]
add ecx, edi
mov dword ptr [esp + 014h], ecx
xor ecx, ecx
test esi, esi
jle near ptr loc_7ce1e8
lea edi, [esp + 064h]
lea eax, [ebx + 2]
sub edi, ebx
loc_7ce27a:
mov dl, byte ptr [edi + eax*1]
inc ecx
mov byte ptr [eax - 2], dl
mov dl, byte ptr [esp + ecx*4 + 061h]
mov byte ptr [eax - 1], dl
mov dl, byte ptr [esp + ecx*4 + 060h]
mov byte ptr [eax], dl
mov byte ptr [eax + 1], 0FFh
add eax, 4
cmp ecx, esi
jl short loc_7ce27a
jmp near ptr loc_7ce1e8
loc_7ce29e:
push 080000009h
mov dword ptr [esp + 01Ch], 019Dh
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 020h], eax
lea eax, [esp + 01Ch]
push eax
jmp near ptr loc_7ce0c7
loc_7ce2be:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
imul eax, dword ptr [esp + 040h]
add eax, 7
push 010000h
cdq
and edx, 7
add eax, edx
mov edi, eax
lea eax, [ecx + 7]
cdq
and edx, 7
mov ecx, dword ptr ds:[_RwEngineInstance]
add eax, edx
mov edx, dword ptr [esp + 044h]
mov ebx, eax
lea ebp, [edx + 7]
mov eax, ebp
sar ebx, 3
and al, 0F8h
imul eax, ebx
sar edi, 3
add edi, 3
push eax
and edi, 0FFFFFFFCh
call dword ptr [ecx + 0134h]
mov esi, eax
add esp, 8
test esi, esi
jne short loc_7ce342
and ebp, 0FFFFFFF8h
mov dword ptr [esp + 018h], 019Dh
imul ebp, ebx
push ebp
push 080000013h
call near ptr _Z8_rwerroriz
lea edx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
jmp near ptr loc_7ce531
loc_7ce342:
mov eax, dword ptr [esp + 04Ch]
test eax, eax
je near ptr loc_7ce557
mov cx, word ptr [esp + 04Ah]
cmp cx, 018h
je near ptr loc_7ce557
cmp cx, 020h
je near ptr loc_7ce557
cmp eax, 1
jne near ptr loc_7ce504
mov eax, dword ptr [esp + 044h]
mov dword ptr [esp + 014h], 0
test eax, eax
jle near ptr loc_7ce49b
loc_7ce384:
xor ebp, ebp
loc_7ce386:
mov ebx, dword ptr [esp + 024h]
lea edx, [esp + 018h]
push 2
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 2
jne near ptr loc_7ce4e5
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 019h]
test cl, cl
je short loc_7ce3e4
and eax, 0FFh
and ecx, 0FFh
mov bl, al
mov edx, ecx
mov bh, bl
lea edi, [esi + ebp*1]
mov eax, ebx
shl eax, 010h
mov ax, bx
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [esp + 018h]
and eax, 0FFh
add ebp, eax
jmp short loc_7ce386
loc_7ce3e4:
cmp al, 2
jbe short loc_7ce452
and eax, 0FFh
lea ecx, [esi + ebp*1]
mov edi, eax
push edi
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
jne near ptr loc_7ce4c6
mov eax, dword ptr [esp + 019h]
mov edx, eax
and edx, 0FFh
add ebp, edx
test al, 1
je near ptr loc_7ce386
lea eax, [esp + 018h]
push 1
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 1
je near ptr loc_7ce386
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
mov ecx, dword ptr [esp + 014h]
push ecx
call near ptr _Z14RwImageDestroyP7RwImage
push 0
push ebx
jmp near ptr loc_7ce0cf
loc_7ce452:
test al, al
je short loc_7ce46b
cmp al, 1
jne near ptr loc_7ce4e5
mov ebx, dword ptr [esp + 044h]
lea ecx, [ebx - 1]
mov dword ptr [esp + 014h], ecx
jmp short loc_7ce46f
loc_7ce46b:
mov ebx, dword ptr [esp + 044h]
loc_7ce46f:
mov edi, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 010h]
mov eax, ebx
sub eax, edi
push 1
push edx
dec eax
push esi
push eax
push ecx
call near ptr _BMPImageSetSpan
add esp, 014h
inc edi
cmp edi, ebx
mov dword ptr [esp + 014h], edi
jl near ptr loc_7ce384
loc_7ce49b:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 028h]
push 0
push eax
call near ptr _Z13RwStreamCloseP8RwStreamPv
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7ce4c6:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
mov edx, dword ptr [esp + 014h]
push edx
call near ptr _Z14RwImageDestroyP7RwImage
push 0
push ebx
jmp near ptr loc_7ce0cf
loc_7ce4e5:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _Z14RwImageDestroyP7RwImage
push 0
push ebx
jmp near ptr loc_7ce0cf
loc_7ce504:
push 080000009h
mov dword ptr [esp + 01Ch], 019Dh
call near ptr _Z8_rwerroriz
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
loc_7ce531:
mov eax, dword ptr [esp + 01Ch]
push eax
call near ptr _Z14RwImageDestroyP7RwImage
mov ecx, dword ptr [esp + 034h]
push 0
push ecx
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 018h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0454h
ret
loc_7ce557:
mov ebp, dword ptr [esp + 044h]
xor ebx, ebx
test ebp, ebp
jle near ptr loc_7ce49b
dec ebp
loc_7ce566:
mov edx, dword ptr [esp + 024h]
push edi
push esi
push edx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
jne short loc_7ce59e
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 010h]
push 0
push eax
push esi
push ebp
push ecx
call near ptr _BMPImageSetSpan
mov eax, dword ptr [esp + 058h]
add esp, 014h
inc ebx
dec ebp
cmp ebx, eax
jl short loc_7ce566
jmp near ptr loc_7ce49b
loc_7ce59e:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _Z14RwImageDestroyP7RwImage
mov ecx, dword ptr [esp + 02Ch]
push 0
push ecx
jmp near ptr loc_7ce0cf
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
