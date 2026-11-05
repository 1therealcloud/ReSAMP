.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___heap_select:near
extern ___sbh_heap_init:near
extern __imp__HeapCreate@12:byte
extern __imp__HeapDestroy@4:byte
extern hHeap:byte
extern unk_c9c2f8:byte
public __heap_init
public loc_82c4bb
public loc_82c4be
.text segment byte public use32 'CODE'
__heap_init:
xor eax, eax
cmp dword ptr [esp + 4], eax
push 0
sete al
push 01000h
push eax
call dword ptr ds:[__imp__HeapCreate@12]
test eax, eax
mov dword ptr ds:[hHeap], eax
je short loc_82c4bb
call near ptr ___heap_select
cmp eax, 3
mov dword ptr ds:[unk_c9c2f8], eax
jne short loc_82c4be
push 03F8h
call near ptr ___sbh_heap_init
test eax, eax
pop ecx
jne short loc_82c4be
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapDestroy@4]
loc_82c4bb:
xor eax, eax
ret
loc_82c4be:
xor eax, eax
inc eax
ret
.text ends
end
