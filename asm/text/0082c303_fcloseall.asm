.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __imp__DeleteCriticalSection@4:byte
extern __lock:near
extern __try:near
extern _fclose:near
extern _free:near
extern sub_82c395:near
extern unk_88bed8:byte
extern unk_c9c418:byte
extern unk_c9d420:byte
public __fcloseall
public loc_82c322
public loc_82c353
public loc_82c380
public loc_82c383
.text segment byte public use32 'CODE'
__fcloseall:
push 010h
push offset unk_88bed8
call near ptr __try
xor ebx, ebx
mov dword ptr [ebp - 01Ch], ebx
push 1
call near ptr __lock
pop ecx
mov dword ptr [ebp - 4], ebx
push 3
pop edi
loc_82c322:
mov dword ptr [ebp - 020h], edi
cmp edi, dword ptr ds:[unk_c9d420]
jge short loc_82c383
mov esi, edi
shl esi, 2
mov eax, dword ptr ds:[unk_c9c418]
mov eax, dword ptr [esi + eax*1]
cmp eax, ebx
je short loc_82c380
test byte ptr [eax + 0Ch], 083h
je short loc_82c353
push eax
call near ptr _fclose
pop ecx
cmp eax, -1
je short loc_82c353
inc dword ptr [ebp - 01Ch]
loc_82c353:
cmp edi, 014h
jl short loc_82c380
mov eax, dword ptr ds:[unk_c9c418]
mov eax, dword ptr [esi + eax*1]
add eax, 020h
push eax
call dword ptr ds:[__imp__DeleteCriticalSection@4]
mov eax, dword ptr ds:[unk_c9c418]
push dword ptr [esi + eax*1]
call near ptr _free
pop ecx
mov eax, dword ptr ds:[unk_c9c418]
mov dword ptr [esi + eax*1], ebx
loc_82c380:
inc edi
jmp short loc_82c322
loc_82c383:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82c395
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
