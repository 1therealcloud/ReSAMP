.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern ___sbh_alloc_block:near
extern __imp__HeapAlloc@12:byte
extern __lock:near
extern __try:near
extern hHeap:byte
extern sub_824222:near
extern unk_888048:byte
extern unk_c9c2e4:byte
extern unk_c9c2f8:byte
public __heap_alloc
public loc_8241f6
public loc_8241fb
public loc_82420a
public loc_824219
.text segment byte public use32 'CODE'
__heap_alloc:
push 0Ch
push offset unk_888048
call near ptr __try
mov esi, dword ptr [ebp + 8]
cmp dword ptr ds:[unk_c9c2f8], 3
jne short loc_8241f6
cmp esi, dword ptr ds:[unk_c9c2e4]
ja short loc_8241f6
push 4
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], 0
push esi
call near ptr ___sbh_alloc_block
pop ecx
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_824222
mov eax, dword ptr [ebp - 01Ch]
test eax, eax
jne short loc_824219
loc_8241f6:
test esi, esi
jne short loc_8241fb
inc esi
loc_8241fb:
cmp dword ptr ds:[unk_c9c2f8], 1
je short loc_82420a
add esi, 0Fh
and esi, 0FFFFFFF0h
loc_82420a:
push esi
push 0
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapAlloc@12]
loc_824219:
call near ptr __SEH_epilog
ret
mov esi, dword ptr [ebp + 8]
.text ends
end
