.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__HeapDestroy@4:byte
extern __imp__HeapFree@12:byte
extern __imp__VirtualFree@12:byte
extern hHeap:byte
extern unk_c9c2dc:byte
extern unk_c9c2e0:byte
extern unk_c9c2f8:byte
public __heap_term
public loc_82c4ee
public loc_82c522
public loc_82c534
.text segment byte public use32 'CODE'
__heap_term:
cmp dword ptr ds:[unk_c9c2f8], 3
jne short loc_82c534
push ebx
xor ebx, ebx
cmp dword ptr ds:[unk_c9c2dc], ebx
push ebp
mov ebp, dword ptr ds:[__imp__HeapFree@12]
jle short loc_82c522
push esi
mov esi, dword ptr ds:[unk_c9c2e0]
push edi
mov edi, dword ptr ds:[__imp__VirtualFree@12]
add esi, 0Ch
loc_82c4ee:
push 04000h
push 0100000h
push dword ptr [esi]
call edi
push 08000h
push 0
push dword ptr [esi]
call edi
push dword ptr [esi + 4]
push 0
push dword ptr ds:[hHeap]
call ebp
add esi, 014h
inc ebx
cmp ebx, dword ptr ds:[unk_c9c2dc]
jl short loc_82c4ee
pop edi
pop esi
loc_82c522:
push dword ptr ds:[unk_c9c2e0]
push 0
push dword ptr ds:[hHeap]
call ebp
pop ebp
pop ebx
loc_82c534:
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapDestroy@4]
ret
.text ends
end
