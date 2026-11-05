.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern ___sbh_find_block:near
extern __imp__HeapSize@12:byte
extern __lock:near
extern __try:near
extern hHeap:byte
extern sub_828cb7:near
extern unk_888480:byte
extern unk_c9c2f8:byte
public __msize
public loc_828c87
public loc_828c8a
public loc_828c99
public loc_828cac
.text segment byte public use32 'CODE'
__msize:
push 010h
push offset unk_888480
call near ptr __try
cmp dword ptr ds:[unk_c9c2f8], 3
jne short loc_828c99
push 4
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], 0
mov esi, dword ptr [ebp + 8]
push esi
call near ptr ___sbh_find_block
pop ecx
mov dword ptr [ebp - 01Ch], eax
test eax, eax
je short loc_828c87
mov esi, dword ptr [esi - 4]
sub esi, 9
mov dword ptr [ebp - 020h], esi
jmp short loc_828c8a
loc_828c87:
mov esi, dword ptr [ebp - 020h]
loc_828c8a:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_828cb7
cmp dword ptr [ebp - 01Ch], 0
jne short loc_828cac
loc_828c99:
push dword ptr [ebp + 8]
push 0
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapSize@12]
mov esi, eax
loc_828cac:
mov eax, esi
call near ptr __SEH_epilog
ret
mov esi, dword ptr [ebp - 020h]
.text ends
end
