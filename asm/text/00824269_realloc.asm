.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___sbh_alloc_block:near
extern ___sbh_find_block:near
extern ___sbh_free_block:near
extern ___sbh_resize_block:near
extern __callnewh:near
extern __imp__HeapAlloc@12:byte
extern __imp__HeapReAlloc@16:byte
extern __lock:near
extern __try:near
extern _free:near
extern _malloc:near
extern hHeap:byte
extern loc_82440e:near
extern loc_824410:near
extern sub_8243d1:near
extern sub_8243da:near
extern sub_8266f0:near
extern unk_888058:byte
extern unk_c9adcc:byte
extern unk_c9c2e4:byte
extern unk_c9c2f8:byte
public _realloc
public loc_82428c
public loc_82429f
public loc_8242ac
public loc_8242f1
public loc_82430c
public loc_824329
public loc_824338
public loc_824363
public loc_824379
public loc_82438e
public loc_8243a9
.text segment byte public use32 'CODE'
_realloc:
push 014h
push offset unk_888058
call near ptr __try
mov edi, dword ptr [ebp + 8]
xor ebx, ebx
cmp edi, ebx
jne short loc_82428c
push dword ptr [ebp + 0Ch]
call near ptr _malloc
pop ecx
jmp near ptr loc_824410
loc_82428c:
mov esi, dword ptr [ebp + 0Ch]
cmp esi, ebx
jne short loc_82429f
push edi
call near ptr _free
pop ecx
jmp near ptr loc_82440e
loc_82429f:
cmp dword ptr ds:[unk_c9c2f8], 3
jne near ptr sub_8243da
loc_8242ac:
mov dword ptr [ebp - 01Ch], ebx
cmp esi, -020h
ja near ptr loc_8243a9
push 4
call near ptr __lock
pop ecx
mov dword ptr [ebp - 4], ebx
push edi
call near ptr ___sbh_find_block
pop ecx
mov dword ptr [ebp - 020h], eax
cmp eax, ebx
je near ptr loc_824379
cmp esi, dword ptr ds:[unk_c9c2e4]
ja short loc_824329
push esi
push edi
push eax
call near ptr ___sbh_resize_block
add esp, 0Ch
test eax, eax
je short loc_8242f1
mov dword ptr [ebp - 01Ch], edi
jmp short loc_824329
loc_8242f1:
push esi
call near ptr ___sbh_alloc_block
pop ecx
mov dword ptr [ebp - 01Ch], eax
cmp eax, ebx
je short loc_824329
mov eax, dword ptr [edi - 4]
dec eax
mov dword ptr [ebp - 024h], eax
cmp eax, esi
jb short loc_82430c
mov eax, esi
loc_82430c:
push eax
push edi
push dword ptr [ebp - 01Ch]
call near ptr sub_8266f0
push edi
call near ptr ___sbh_find_block
mov dword ptr [ebp - 020h], eax
push edi
push eax
call near ptr ___sbh_free_block
add esp, 018h
loc_824329:
cmp dword ptr [ebp - 01Ch], ebx
jne short loc_824379
cmp esi, ebx
jne short loc_824338
xor esi, esi
inc esi
mov dword ptr [ebp + 0Ch], esi
loc_824338:
add esi, 0Fh
and esi, 0FFFFFFF0h
mov dword ptr [ebp + 0Ch], esi
push esi
push ebx
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapAlloc@12]
mov dword ptr [ebp - 01Ch], eax
cmp eax, ebx
je short loc_824379
mov eax, dword ptr [edi - 4]
dec eax
mov dword ptr [ebp - 024h], eax
cmp eax, esi
jb short loc_824363
mov eax, esi
loc_824363:
push eax
push edi
push dword ptr [ebp - 01Ch]
call near ptr sub_8266f0
push edi
push dword ptr [ebp - 020h]
call near ptr ___sbh_free_block
add esp, 014h
loc_824379:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8243d1
cmp dword ptr [ebp - 020h], ebx
jne short loc_8243a9
cmp esi, ebx
jne short loc_82438e
xor esi, esi
inc esi
loc_82438e:
add esi, 0Fh
and esi, 0FFFFFFF0h
mov dword ptr [ebp + 0Ch], esi
push esi
push edi
push ebx
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapReAlloc@16]
mov dword ptr [ebp - 01Ch], eax
loc_8243a9:
mov eax, dword ptr [ebp - 01Ch]
cmp eax, ebx
db 075h,060h ; jne 0x824410
cmp dword ptr ds:[unk_c9adcc], ebx
db 074h,058h ; je 0x824410
push esi
call near ptr __callnewh
pop ecx
test eax, eax
jne near ptr loc_8242ac
db 0EBh,045h ; jmp 0x82440e
xor ebx, ebx
mov esi, dword ptr [ebp + 0Ch]
mov edi, dword ptr [ebp + 8]
.text ends
end
