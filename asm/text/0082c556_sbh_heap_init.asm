.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__HeapAlloc@12:byte
extern hHeap:byte
extern unk_c9c2d8:byte
extern unk_c9c2dc:byte
extern unk_c9c2e0:byte
extern unk_c9c2e4:byte
extern unk_c9c2e8:byte
extern unk_c9c2ec:byte
public ___sbh_heap_init
public loc_82c573
.text segment byte public use32 'CODE'
___sbh_heap_init:
push 0140h
push 0
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapAlloc@12]
test eax, eax
mov dword ptr ds:[unk_c9c2e0], eax
jne short loc_82c573
ret
loc_82c573:
mov ecx, dword ptr [esp + 4]
and dword ptr ds:[unk_c9c2d8], 0
and dword ptr ds:[unk_c9c2dc], 0
mov dword ptr ds:[unk_c9c2e8], eax
xor eax, eax
mov dword ptr ds:[unk_c9c2e4], ecx
mov dword ptr ds:[unk_c9c2ec], 010h
inc eax
ret
.text ends
end
