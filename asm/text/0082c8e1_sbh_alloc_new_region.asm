.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HeapAlloc:byte
extern HeapFree:byte
extern HeapReAlloc:byte
extern VirtualAlloc:byte
extern hHeap:byte
extern unk_c9c2dc:byte
extern unk_c9c2e0:byte
extern unk_c9c2ec:byte
public ___sbh_alloc_new_region
public loc_82c916
public loc_82c927
public loc_82c94e
public loc_82c952
public loc_82c97e
public loc_82c995
.text segment byte public use32 'CODE'
___sbh_alloc_new_region:
mov eax, dword ptr ds:[unk_c9c2dc]
mov ecx, dword ptr ds:[unk_c9c2ec]
push edi
xor edi, edi
cmp eax, ecx
jne short loc_82c927
lea eax, [ecx + ecx*4 + 050h]
shl eax, 2
push eax
push dword ptr ds:[unk_c9c2e0]
push edi
push dword ptr ds:[hHeap]
call dword ptr ds:[HeapReAlloc]
cmp eax, edi
jne short loc_82c916
xor eax, eax
pop edi
ret
loc_82c916:
add dword ptr ds:[unk_c9c2ec], 010h
mov dword ptr ds:[unk_c9c2e0], eax
mov eax, dword ptr ds:[unk_c9c2dc]
loc_82c927:
mov ecx, dword ptr ds:[unk_c9c2e0]
push esi
push 041C4h
push 8
push dword ptr ds:[hHeap]
lea eax, [eax + eax*4]
lea esi, [ecx + eax*4]
call dword ptr ds:[HeapAlloc]
cmp eax, edi
mov dword ptr [esi + 010h], eax
jne short loc_82c952
loc_82c94e:
xor eax, eax
jmp short loc_82c995
loc_82c952:
push 4
push 02000h
push 0100000h
push edi
call dword ptr ds:[VirtualAlloc]
cmp eax, edi
mov dword ptr [esi + 0Ch], eax
jne short loc_82c97e
push dword ptr [esi + 010h]
push edi
push dword ptr ds:[hHeap]
call dword ptr ds:[HeapFree]
jmp short loc_82c94e
loc_82c97e:
or dword ptr [esi + 8], 0FFFFFFFFh
mov dword ptr [esi], edi
mov dword ptr [esi + 4], edi
inc dword ptr ds:[unk_c9c2dc]
mov eax, dword ptr [esi + 010h]
or dword ptr [eax], 0FFFFFFFFh
mov eax, esi
loc_82c995:
pop esi
pop edi
ret
.text ends
end
