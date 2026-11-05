.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___sbh_alloc_block:near
extern __callnewh:near
extern __imp__HeapAlloc@12:byte
extern __lock:near
extern __try:near
extern _memset:near
extern hHeap:byte
extern sub_8244c0:near
extern unk_888068:byte
extern unk_c9adcc:byte
extern unk_c9c2e4:byte
extern unk_c9c2f8:byte
public _calloc
public loc_824431
public loc_82448b
public loc_82448f
public loc_8244a0
.text segment byte public use32 'CODE'
_calloc:
push 010h
push offset unk_888068
call near ptr __try
mov esi, dword ptr [ebp + 8]
imul esi, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 01Ch], esi
test esi, esi
jne short loc_824431
inc esi
loc_824431:
xor edi, edi
mov dword ptr [ebp - 020h], edi
cmp esi, -020h
ja short loc_8244a0
cmp dword ptr ds:[unk_c9c2f8], 3
jne short loc_82448b
add esi, 0Fh
and esi, 0FFFFFFF0h
mov dword ptr [ebp + 0Ch], esi
mov ebx, dword ptr [ebp - 01Ch]
cmp ebx, dword ptr ds:[unk_c9c2e4]
ja short loc_82448b
push 4
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], edi
push ebx
call near ptr ___sbh_alloc_block
pop ecx
mov dword ptr [ebp - 020h], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8244c0
mov edi, dword ptr [ebp - 020h]
test edi, edi
je short loc_82448f
push dword ptr [ebp - 01Ch]
push 0
push edi
call near ptr _memset
add esp, 0Ch
loc_82448b:
test edi, edi
db 075h,03Ah ; jne 0x8244c9
loc_82448f:
push esi
push 8
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapAlloc@12]
mov edi, eax
loc_8244a0:
test edi, edi
db 075h,025h ; jne 0x8244c9
cmp dword ptr ds:[unk_c9adcc], edi
db 074h,01Dh ; je 0x8244c9
push esi
call near ptr __callnewh
pop ecx
test eax, eax
jne near ptr loc_824431
db 0EBh,0Eh ; jmp 0x8244cb
mov esi, dword ptr [ebp + 0Ch]
.text ends
end
