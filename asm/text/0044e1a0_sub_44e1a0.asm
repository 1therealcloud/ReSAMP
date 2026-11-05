.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern loc_407be8:near
public sub_44e1a0
public loc_44e1bf
public loc_44e1f1
public loc_44e216
public loc_44e23f
public loc_44e26e
public loc_44e294
public loc_44e2aa
public loc_44e2b5
public loc_44e2e1
public loc_44e35a
public loc_44e369
public loc_44e392
public loc_44e396
public loc_44e3be
public loc_44e43f
.text segment byte public use32 'CODE'
sub_44e1a0:
sub esp, 020h
push ebx
push ebp
push esi
push edi
mov edi, ecx
xor ebx, ebx
lea ebp, [edi + 0904h]
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 014h], ebp
lea ecx, [ecx]
loc_44e1bf:
mov eax, dword ptr [ebp + 02C44h]
cmp eax, dword ptr [esp + 034h]
jne near ptr loc_44e43f
lea ecx, [edi + 02544h]
mov dword ptr [ebp + 02C44h], 0FFFFFFFFh
mov dword ptr [esp + 020h], 0551h
mov dword ptr [esp + 01Ch], ecx
lea esi, [edi + 0804h]
loc_44e1f1:
cmp dword ptr [esi], ebx
je near ptr loc_44e3be
mov ecx, dword ptr [esi + 08C0h]
cmp ecx, dword ptr [esi + 07A0h]
mov dword ptr [esp + 028h], ecx
jge near ptr loc_44e3be
imul ecx, ecx, 01Ch
mov dword ptr [esp + 02Ch], ecx
loc_44e216:
mov eax, dword ptr [esi]
movsx edx, word ptr [ecx + eax*1 + 010h]
add eax, ecx
cmp edx, dword ptr [esi + 0C20h]
jl near ptr loc_44e396
mov cl, byte ptr [eax + 018h]
xor bl, bl
xor edi, edi
test cl, 0Fh
mov byte ptr [esp + 013h], bl
jbe near ptr loc_44e396
loc_44e23f:
movsx ecx, word ptr [eax + 010h]
mov edx, dword ptr [esi + 0240h]
add ecx, edi
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [esp + 024h]
movzx ebp, cx
add edx, 040h
cmp ebp, edx
jne short loc_44e2aa
xor edx, edx
mov dl, byte ptr [eax + 018h]
mov ecx, edi
and edx, 0Fh
dec edx
cmp edi, edx
jge short loc_44e294
lea esp, [esp]
loc_44e26e:
movsx edx, word ptr [eax + 010h]
mov ebx, dword ptr [esp + 018h]
add edx, ecx
mov ebp, dword ptr [ebx + edx*4 + 0A48h]
mov dword ptr [ebx + edx*4 + 0A44h], ebp
xor edx, edx
mov dl, byte ptr [eax + 018h]
inc ecx
and edx, 0Fh
dec edx
cmp ecx, edx
jl short loc_44e26e
loc_44e294:
mov cl, byte ptr [eax + 018h]
mov dl, cl
dec dl
xor dl, cl
and dl, 0Fh
xor dl, cl
mov byte ptr [eax + 018h], dl
dec edi
mov bl, 1
jmp short loc_44e2b5
loc_44e2aa:
cmp cx, 040h
jb short loc_44e2b5
mov byte ptr [esp + 013h], 1
loc_44e2b5:
xor ecx, ecx
mov cl, byte ptr [eax + 018h]
inc edi
mov ebp, 0FFFFh
and ecx, 0Fh
cmp edi, ecx
jl near ptr loc_44e23f
test bl, bl
je near ptr loc_44e392
mov cl, byte ptr [esp + 013h]
test cl, cl
jne near ptr loc_44e392
xor ecx, ecx
loc_44e2e1:
movsx edx, word ptr [eax + 010h]
mov edi, dword ptr [esi + 0240h]
add edx, ecx
mov word ptr [edi + edx*4], bp
movsx edx, word ptr [eax + 010h]
mov edi, dword ptr [esi + 0240h]
add edx, ecx
mov word ptr [edi + edx*4 + 4], bp
movsx edx, word ptr [eax + 010h]
mov edi, dword ptr [esi + 0240h]
add edx, ecx
mov word ptr [edi + edx*4 + 8], bp
movsx edx, word ptr [eax + 010h]
mov edi, dword ptr [esi + 0240h]
add edx, ecx
mov word ptr [edi + edx*4 + 0Ch], bp
movsx edx, word ptr [eax + 010h]
mov edi, dword ptr [esi + 0240h]
add edx, ecx
mov word ptr [edi + edx*4 + 010h], bp
movsx edx, word ptr [eax + 010h]
mov edi, dword ptr [esi + 0240h]
add edx, ecx
add ecx, 6
cmp ecx, 0Ch
mov word ptr [edi + edx*4 + 014h], bp
jl short loc_44e2e1
movsx edi, word ptr [eax + 010h]
mov edx, dword ptr [esp + 01Ch]
xor ecx, ecx
lea ebx, [ebx]
loc_44e35a:
cmp dword ptr [edx], edi
je short loc_44e369
inc ecx
add edx, 4
cmp ecx, 010h
jl short loc_44e35a
jmp short loc_44e392
loc_44e369:
mov edi, dword ptr [esp + 020h]
mov ebx, dword ptr [esp + 018h]
lea edx, [ecx + edi*1]
mov bp, word ptr [ebx + edx*4]
lea edx, [ebx + edx*4]
mov word ptr [eax + 010h], bp
add edi, ecx
mov dword ptr [edx], 0FFFFFFFFh
mov dword ptr [ebx + edi*4 + 01000h], 0FFFFFFFFh
loc_44e392:
mov ebp, dword ptr [esp + 014h]
loc_44e396:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esi + 07A0h]
inc eax
add ecx, 01Ch
cmp eax, edx
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], ecx
jl near ptr loc_44e216
mov edi, dword ptr [esp + 018h]
xor ebx, ebx
loc_44e3be:
add dword ptr [esp + 01Ch], 040h
mov eax, dword ptr [esp + 020h]
add eax, 010h
add esi, 4
cmp eax, 0951h
mov dword ptr [esp + 020h], eax
jl near ptr loc_44e1f1
mov eax, dword ptr [ebp]
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
mov ecx, dword ptr [ebp + 0240h]
push ecx
mov dword ptr [ebp], ebx
call near ptr _ZN10CMemoryMgr4FreeEPv
mov edx, dword ptr [ebp + 0360h]
push edx
mov dword ptr [ebp + 0240h], ebx
call near ptr _ZN10CMemoryMgr4FreeEPv
mov eax, dword ptr [ebp + 0480h]
push eax
mov dword ptr [ebp + 0360h], ebx
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 010h
mov dword ptr [ebp + 0480h], ebx
mov dword ptr [ebp + 07A0h], ebx
mov dword ptr [ebp + 08C0h], ebx
mov dword ptr [ebp + 09E0h], ebx
mov dword ptr [ebp + 0B00h], ebx
mov dword ptr [ebp + 0C20h], ebx
loc_44e43f:
mov eax, dword ptr [esp + 024h]
inc eax
add ebp, 4
cmp eax, 8
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 014h], ebp
jl near ptr loc_44e1bf
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
jmp near ptr loc_407be8
db 0C7h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
