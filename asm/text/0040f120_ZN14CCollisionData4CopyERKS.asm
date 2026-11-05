.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ColBox__copyFrom:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern sub_407ad0:near
public _ZN14CCollisionData4CopyERKS_
public loc_40f146
public loc_40f14f
public loc_40f169
public loc_40f181
public loc_40f18b
public loc_40f1a8
public loc_40f1c2
public loc_40f1ce
public loc_40f1e1
public loc_40f1f4
public loc_40f20c
public loc_40f21b
public loc_40f23a
public loc_40f244
public loc_40f257
public loc_40f26c
public loc_40f27a
public loc_40f297
public loc_40f2d3
public loc_40f2d8
public loc_40f2f2
public loc_40f306
public loc_40f30e
public loc_40f32c
public loc_40f349
public loc_40f35c
public loc_40f364
public loc_40f370
public loc_40f37c
public loc_40f389
public loc_40f396
public loc_40f39c
public loc_40f3ad
public loc_40f3ce
public loc_40f3ea
public loc_40f408
public loc_40f41d
public loc_40f425
public loc_40f442
public loc_40f444
public loc_40f464
public loc_40f470
public loc_40f47d
public loc_40f48a
public loc_40f490
public loc_40f4a1
public loc_40f4c4
public loc_40f4e0
public loc_40f4fb
public loc_40f50f
public loc_40f518
public loc_40f534
public loc_40f543
public loc_40f559
public loc_40f56c
.text segment byte public use32 'CODE'
_ZN14CCollisionData4CopyERKS_:
push ebx
mov ebx, dword ptr [esp + 8]
mov ax, word ptr [ebx]
test ax, ax
push ebp
push esi
push edi
mov ebp, ecx
jne short loc_40f14f
mov word ptr [ebp], ax
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_40f146
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f146:
mov dword ptr [ebp + 8], 0
jmp short loc_40f1a8
loc_40f14f:
cmp word ptr [ebp], ax
je short loc_40f181
mov word ptr [ebp], ax
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_40f169
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f169:
movsx eax, word ptr [ebp]
lea eax, [eax + eax*4]
shl eax, 2
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [ebp + 8], eax
loc_40f181:
xor edx, edx
cmp word ptr [ebp], dx
jbe short loc_40f1a8
xor eax, eax
loc_40f18b:
mov esi, dword ptr [ebx + 8]
mov edi, dword ptr [ebp + 8]
add esi, eax
add edi, eax
mov ecx, 5
rep movsd
movsx ecx, word ptr [ebp]
inc edx
add eax, 014h
cmp edx, ecx
jb short loc_40f18b
loc_40f1a8:
mov al, byte ptr [ebx + 6]
test al, al
jne short loc_40f1ce
mov byte ptr [ebp + 6], al
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_40f1c2
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f1c2:
mov dword ptr [ebp + 010h], 0
jmp near ptr loc_40f297
loc_40f1ce:
test byte ptr [ebx + 7], 1
mov cl, byte ptr [ebp + 6]
je short loc_40f23a
cmp cl, al
jne short loc_40f1e1
test byte ptr [ebp + 7], 1
jne short loc_40f20c
loc_40f1e1:
mov byte ptr [ebp + 6], al
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_40f1f4
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f1f4:
movsx eax, byte ptr [ebp + 6]
lea edx, [eax + eax*8]
shl edx, 2
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [ebp + 010h], eax
loc_40f20c:
mov al, byte ptr [ebp + 6]
xor edx, edx
test al, al
jbe near ptr loc_40f297
xor eax, eax
loc_40f21b:
mov esi, dword ptr [ebx + 010h]
mov edi, dword ptr [ebp + 010h]
add esi, eax
add edi, eax
mov ecx, 9
rep movsd
movsx ecx, byte ptr [ebp + 6]
inc edx
add eax, 024h
cmp edx, ecx
jb short loc_40f21b
jmp short loc_40f297
loc_40f23a:
cmp cl, al
jne short loc_40f244
test byte ptr [ebp + 7], 1
je short loc_40f26c
loc_40f244:
mov byte ptr [ebp + 6], al
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_40f257
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f257:
movsx edx, byte ptr [ebp + 6]
shl edx, 5
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [ebp + 010h], eax
loc_40f26c:
mov al, byte ptr [ebp + 6]
xor edx, edx
test al, al
jbe short loc_40f297
xor eax, eax
lea esp, [esp]
loc_40f27a:
mov esi, dword ptr [ebx + 010h]
mov edi, dword ptr [ebp + 010h]
add esi, eax
add edi, eax
mov ecx, 8
rep movsd
movsx ecx, byte ptr [ebp + 6]
inc edx
add eax, 020h
cmp edx, ecx
jb short loc_40f27a
loc_40f297:
mov al, byte ptr [ebp + 7]
mov dl, byte ptr [ebx + 7]
xor dl, al
and dl, 1
xor al, dl
mov byte ptr [ebp + 7], al
mov cl, byte ptr [ebx + 7]
xor cl, al
and cl, 4
xor cl, al
mov byte ptr [ebp + 7], cl
mov ax, word ptr [ebx + 2]
xor esi, esi
cmp ax, si
jne short loc_40f2d8
mov eax, dword ptr [ebp + 0Ch]
cmp eax, esi
mov word ptr [ebp + 2], si
je short loc_40f2d3
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f2d3:
mov dword ptr [ebp + 0Ch], esi
jmp short loc_40f32c
loc_40f2d8:
cmp word ptr [ebp + 2], ax
je short loc_40f306
mov word ptr [ebp + 2], ax
mov eax, dword ptr [ebp + 0Ch]
cmp eax, esi
je short loc_40f2f2
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f2f2:
movsx edx, word ptr [ebp + 2]
imul edx, edx, 01Ch
push esi
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [ebp + 0Ch], eax
loc_40f306:
xor edi, edi
cmp word ptr [ebp + 2], si
jbe short loc_40f32c
loc_40f30e:
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
add eax, esi
push eax
add ecx, esi
call near ptr ColBox__copyFrom
movsx ecx, word ptr [ebp + 2]
inc edi
add esi, 01Ch
cmp edi, ecx
jb short loc_40f30e
xor esi, esi
loc_40f32c:
mov ax, word ptr [ebx + 4]
cmp ax, si
jne short loc_40f364
mov eax, dword ptr [ebp + 018h]
cmp eax, esi
mov word ptr [ebp + 4], si
je short loc_40f349
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f349:
mov eax, dword ptr [ebp + 014h]
cmp eax, esi
mov dword ptr [ebp + 018h], esi
je short loc_40f35c
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f35c:
mov dword ptr [ebp + 014h], esi
jmp near ptr loc_40f444
loc_40f364:
movsx ecx, ax
test ecx, ecx
jbe short loc_40f39c
mov eax, dword ptr [ebx + 018h]
mov edx, ecx
loc_40f370:
xor ecx, ecx
mov cx, word ptr [eax]
cmp cx, si
jbe short loc_40f37c
mov esi, ecx
loc_40f37c:
xor ecx, ecx
mov cx, word ptr [eax + 2]
cmp cx, si
jbe short loc_40f389
mov esi, ecx
loc_40f389:
xor ecx, ecx
mov cx, word ptr [eax + 4]
cmp cx, si
jbe short loc_40f396
mov esi, ecx
loc_40f396:
add eax, 8
dec edx
jne short loc_40f370
loc_40f39c:
mov eax, dword ptr [ebp + 014h]
inc esi
test eax, eax
je short loc_40f3ad
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f3ad:
test si, si
jbe short loc_40f3ea
movzx esi, si
lea edx, [esi + esi*2]
shl edx, 1
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
test esi, esi
mov dword ptr [ebp + 014h], eax
jbe short loc_40f3ea
xor eax, eax
loc_40f3ce:
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ebp + 014h]
add ecx, eax
mov edi, dword ptr [ecx]
add edx, eax
mov dword ptr [edx], edi
mov cx, word ptr [ecx + 4]
add eax, 6
dec esi
mov word ptr [edx + 4], cx
jne short loc_40f3ce
loc_40f3ea:
mov ax, word ptr [ebx + 4]
cmp word ptr [ebp + 4], ax
je short loc_40f41d
mov word ptr [ebp + 4], ax
mov eax, dword ptr [ebp + 018h]
test eax, eax
je short loc_40f408
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f408:
movsx edx, word ptr [ebp + 4]
shl edx, 3
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [ebp + 018h], eax
loc_40f41d:
xor eax, eax
cmp word ptr [ebp + 4], ax
jbe short loc_40f442
loc_40f425:
mov ecx, dword ptr [ebx + 018h]
mov esi, dword ptr [ecx + eax*8]
mov edx, dword ptr [ebp + 018h]
mov dword ptr [edx + eax*8], esi
mov ecx, dword ptr [ecx + eax*8 + 4]
mov dword ptr [edx + eax*8 + 4], ecx
movsx edx, word ptr [ebp + 4]
inc eax
cmp eax, edx
jb short loc_40f425
loc_40f442:
xor esi, esi
loc_40f444:
mov ecx, dword ptr [ebx + 020h]
cmp ecx, esi
je near ptr loc_40f543
test byte ptr [ebx + 7], 4
je near ptr loc_40f543
test ecx, ecx
jbe short loc_40f490
mov eax, dword ptr [ebx + 02Ch]
mov edx, ecx
lea ecx, [ecx]
loc_40f464:
xor ecx, ecx
mov cx, word ptr [eax]
cmp cx, si
jbe short loc_40f470
mov esi, ecx
loc_40f470:
xor ecx, ecx
mov cx, word ptr [eax + 2]
cmp cx, si
jbe short loc_40f47d
mov esi, ecx
loc_40f47d:
xor ecx, ecx
mov cx, word ptr [eax + 4]
cmp cx, si
jbe short loc_40f48a
mov esi, ecx
loc_40f48a:
add eax, 8
dec edx
jne short loc_40f464
loc_40f490:
mov eax, dword ptr [ebp + 028h]
inc esi
test eax, eax
je short loc_40f4a1
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f4a1:
test si, si
jbe short loc_40f4e0
movzx esi, si
lea eax, [esi + esi*2]
shl eax, 1
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
test esi, esi
mov dword ptr [ebp + 028h], eax
jbe short loc_40f4e0
xor eax, eax
mov edi, edi
loc_40f4c4:
mov ecx, dword ptr [ebx + 028h]
mov edx, dword ptr [ebp + 028h]
add ecx, eax
mov edi, dword ptr [ecx]
add edx, eax
mov dword ptr [edx], edi
mov cx, word ptr [ecx + 4]
add eax, 6
dec esi
mov word ptr [edx + 4], cx
jne short loc_40f4c4
loc_40f4e0:
mov eax, dword ptr [ebx + 020h]
cmp dword ptr [ebp + 020h], eax
je short loc_40f50f
mov dword ptr [ebp + 020h], eax
mov eax, dword ptr [ebp + 02Ch]
test eax, eax
je short loc_40f4fb
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f4fb:
mov edx, dword ptr [ebp + 020h]
shl edx, 3
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [ebp + 02Ch], eax
loc_40f50f:
mov ecx, dword ptr [ebp + 020h]
xor eax, eax
test ecx, ecx
jbe short loc_40f534
loc_40f518:
mov ecx, dword ptr [ebx + 02Ch]
mov esi, dword ptr [ecx + eax*8]
mov edx, dword ptr [ebp + 02Ch]
mov dword ptr [edx + eax*8], esi
mov ecx, dword ptr [ecx + eax*8 + 4]
mov dword ptr [edx + eax*8 + 4], ecx
mov ecx, dword ptr [ebp + 020h]
inc eax
cmp eax, ecx
jb short loc_40f518
loc_40f534:
mov edx, dword ptr [ebx + 024h]
pop edi
pop esi
mov dword ptr [ebp + 024h], edx
mov eax, ebp
pop ebp
pop ebx
ret 4
loc_40f543:
mov eax, dword ptr [ebp + 02Ch]
cmp eax, esi
mov dword ptr [ebp + 020h], esi
mov dword ptr [ebp + 024h], esi
je short loc_40f559
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f559:
mov eax, dword ptr [ebp + 028h]
cmp eax, esi
mov dword ptr [ebp + 02Ch], esi
je short loc_40f56c
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40f56c:
pop edi
mov dword ptr [ebp + 028h], esi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 4
db 0E9h,0D9h,015h,0FFh,0FFh ; jmp 0x400b56
jmp near ptr sub_407ad0+89
jmp short _ZN14CCollisionData4CopyERKS_+1018
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
