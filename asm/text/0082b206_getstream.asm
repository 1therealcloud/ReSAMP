.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern ___crtInitCritSecAndSpinCount:near
extern __imp__EnterCriticalSection@4:byte
extern __lock:near
extern __lock_file2:near
extern __mtinitlocknum:near
extern __try:near
extern __unlock_file2:near
extern _free:near
extern _malloc:near
extern sub_82b31f:near
extern unk_88be40:byte
extern unk_c9c418:byte
extern unk_c9d420:byte
public __getstream
public loc_82b226
public loc_82b263
public loc_82b28a
public loc_82b28d
public loc_82b291
public loc_82b2dd
public loc_82b2f2
public loc_82b2f5
public loc_82b30b
.text segment byte public use32 'CODE'
__getstream:
push 010h
push offset unk_88be40
call near ptr __try
xor ebx, ebx
xor edi, edi
mov dword ptr [ebp - 01Ch], edi
push 1
call near ptr __lock
pop ecx
mov dword ptr [ebp - 4], ebx
xor esi, esi
loc_82b226:
mov dword ptr [ebp - 020h], esi
cmp esi, dword ptr ds:[unk_c9d420]
jge near ptr loc_82b2f5
mov eax, dword ptr ds:[unk_c9c418]
mov eax, dword ptr [eax + esi*4]
cmp eax, ebx
je short loc_82b291
test byte ptr [eax + 0Ch], 083h
jne short loc_82b28a
cmp esi, 2
jle short loc_82b263
cmp esi, 014h
jge short loc_82b263
lea eax, [esi + 010h]
push eax
call near ptr __mtinitlocknum
pop ecx
test eax, eax
je near ptr loc_82b2f5
loc_82b263:
mov eax, dword ptr ds:[unk_c9c418]
push dword ptr [eax + esi*4]
push esi
call near ptr __lock_file2
pop ecx
pop ecx
mov eax, dword ptr ds:[unk_c9c418]
mov eax, dword ptr [eax + esi*4]
test byte ptr [eax + 0Ch], 083h
je short loc_82b28d
push eax
push esi
call near ptr __unlock_file2
pop ecx
pop ecx
loc_82b28a:
inc esi
jmp short loc_82b226
loc_82b28d:
mov edi, eax
jmp short loc_82b2f2
loc_82b291:
shl esi, 2
push 038h
call near ptr _malloc
pop ecx
mov ecx, dword ptr ds:[unk_c9c418]
mov dword ptr [esi + ecx*1], eax
mov eax, dword ptr ds:[unk_c9c418]
mov eax, dword ptr [esi + eax*1]
cmp eax, ebx
je short loc_82b2f5
push 0FA0h
add eax, 020h
push eax
call near ptr ___crtInitCritSecAndSpinCount
pop ecx
pop ecx
test eax, eax
mov eax, dword ptr ds:[unk_c9c418]
jne short loc_82b2dd
push dword ptr [esi + eax*1]
call near ptr _free
pop ecx
mov eax, dword ptr ds:[unk_c9c418]
mov dword ptr [esi + eax*1], ebx
jmp short loc_82b2f5
loc_82b2dd:
mov eax, dword ptr [esi + eax*1]
add eax, 020h
push eax
call dword ptr ds:[__imp__EnterCriticalSection@4]
mov eax, dword ptr ds:[unk_c9c418]
mov edi, dword ptr [esi + eax*1]
loc_82b2f2:
mov dword ptr [ebp - 01Ch], edi
loc_82b2f5:
cmp edi, ebx
je short loc_82b30b
mov dword ptr [edi + 4], ebx
mov dword ptr [edi + 0Ch], ebx
mov dword ptr [edi + 8], ebx
mov dword ptr [edi], ebx
mov dword ptr [edi + 01Ch], ebx
or dword ptr [edi + 010h], 0FFFFFFFFh
loc_82b30b:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82b31f
mov eax, edi
call near ptr __SEH_epilog
ret
mov edi, dword ptr [ebp - 01Ch]
.text ends
end
