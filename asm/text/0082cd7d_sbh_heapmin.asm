.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__HeapFree@12:byte
extern __imp__VirtualFree@12:byte
extern _memmove:near
extern hHeap:byte
extern unk_c9c2d8:byte
extern unk_c9c2dc:byte
extern unk_c9c2e0:byte
extern unk_c9c2f0:byte
public ___sbh_heapmin
public loc_82cdf4
public loc_82ce46
public loc_82ce4d
.text segment byte public use32 'CODE'
___sbh_heapmin:
mov eax, dword ptr ds:[unk_c9c2d8]
test eax, eax
je near ptr loc_82ce4d
mov ecx, dword ptr ds:[unk_c9c2f0]
push 04000h
shl ecx, 0Fh
add ecx, dword ptr [eax + 0Ch]
push 08000h
push ecx
call dword ptr ds:[__imp__VirtualFree@12]
mov ecx, dword ptr ds:[unk_c9c2f0]
mov eax, dword ptr ds:[unk_c9c2d8]
mov edx, 080000000h
shr edx, cl
or dword ptr [eax + 8], edx
mov eax, dword ptr ds:[unk_c9c2d8]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr ds:[unk_c9c2f0]
and dword ptr [eax + ecx*4 + 0C4h], 0
mov eax, dword ptr ds:[unk_c9c2d8]
mov eax, dword ptr [eax + 010h]
dec byte ptr [eax + 043h]
mov eax, dword ptr ds:[unk_c9c2d8]
mov ecx, dword ptr [eax + 010h]
cmp byte ptr [ecx + 043h], 0
jne short loc_82cdf4
and dword ptr [eax + 4], 0FFFFFFFEh
mov eax, dword ptr ds:[unk_c9c2d8]
loc_82cdf4:
cmp dword ptr [eax + 8], -1
jne short loc_82ce46
cmp dword ptr ds:[unk_c9c2dc], 1
jle short loc_82ce46
push dword ptr [eax + 010h]
push 0
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapFree@12]
mov eax, dword ptr ds:[unk_c9c2dc]
mov edx, dword ptr ds:[unk_c9c2e0]
lea eax, [eax + eax*4]
shl eax, 2
mov ecx, eax
mov eax, dword ptr ds:[unk_c9c2d8]
sub ecx, eax
lea ecx, [ecx + edx*1 - 014h]
push ecx
lea ecx, [eax + 014h]
push ecx
push eax
call near ptr _memmove
add esp, 0Ch
dec dword ptr ds:[unk_c9c2dc]
loc_82ce46:
and dword ptr ds:[unk_c9c2d8], 0
loc_82ce4d:
ret
.text ends
end
