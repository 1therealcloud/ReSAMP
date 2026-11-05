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
extern unk_c9c2e8:byte
extern unk_c9c2f0:byte
public ___sbh_free_block
public loc_82c62c
public loc_82c657
public loc_82c673
public loc_82c676
public loc_82c694
public loc_82c6a2
public loc_82c6c7
public loc_82c6d9
public loc_82c709
public loc_82c723
public loc_82c73b
public loc_82c740
public loc_82c743
public loc_82c751
public loc_82c797
public loc_82c7a8
public loc_82c7be
public loc_82c7d1
public loc_82c85f
public loc_82c8c4
public loc_82c8ce
public loc_82c8dc
public loc_82c8dd
.text segment byte public use32 'CODE'
___sbh_free_block:
push ebp
mov ebp, esp
sub esp, 010h
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + 010h]
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
mov edi, esi
sub edi, dword ptr [ecx + 0Ch]
add esi, -4
shr edi, 0Fh
mov ecx, edi
imul ecx, ecx, 0204h
lea ecx, [ecx + eax*1 + 0144h]
mov dword ptr [ebp - 010h], ecx
mov ecx, dword ptr [esi]
dec ecx
test cl, 1
mov dword ptr [ebp - 4], ecx
jne near ptr loc_82c8dd
push ebx
lea ebx, [ecx + esi*1]
mov edx, dword ptr [ebx]
mov dword ptr [ebp - 0Ch], edx
mov edx, dword ptr [esi - 4]
mov dword ptr [ebp - 8], edx
mov edx, dword ptr [ebp - 0Ch]
test dl, 1
mov dword ptr [ebp + 0Ch], ebx
jne short loc_82c694
sar edx, 4
dec edx
cmp edx, 03Fh
jbe short loc_82c62c
push 03Fh
pop edx
loc_82c62c:
mov ecx, dword ptr [ebx + 4]
cmp ecx, dword ptr [ebx + 8]
jne short loc_82c676
cmp edx, 020h
mov ebx, 080000000h
jae short loc_82c657
mov ecx, edx
shr ebx, cl
lea ecx, [edx + eax*1 + 4]
not ebx
and dword ptr [eax + edi*4 + 044h], ebx
dec byte ptr [ecx]
jne short loc_82c673
mov ecx, dword ptr [ebp + 8]
and dword ptr [ecx], ebx
jmp short loc_82c673
loc_82c657:
lea ecx, [edx - 020h]
shr ebx, cl
lea ecx, [edx + eax*1 + 4]
not ebx
and dword ptr [eax + edi*4 + 0C4h], ebx
dec byte ptr [ecx]
jne short loc_82c673
mov ecx, dword ptr [ebp + 8]
and dword ptr [ecx + 4], ebx
loc_82c673:
mov ebx, dword ptr [ebp + 0Ch]
loc_82c676:
mov edx, dword ptr [ebx + 8]
mov ebx, dword ptr [ebx + 4]
mov ecx, dword ptr [ebp - 4]
add ecx, dword ptr [ebp - 0Ch]
mov dword ptr [edx + 4], ebx
mov edx, dword ptr [ebp + 0Ch]
mov ebx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ebx + 8], edx
mov dword ptr [ebp - 4], ecx
loc_82c694:
mov edx, ecx
sar edx, 4
dec edx
cmp edx, 03Fh
jbe short loc_82c6a2
push 03Fh
pop edx
loc_82c6a2:
mov ebx, dword ptr [ebp - 8]
and ebx, 1
mov dword ptr [ebp - 0Ch], ebx
jne near ptr loc_82c740
sub esi, dword ptr [ebp - 8]
mov ebx, dword ptr [ebp - 8]
sar ebx, 4
push 03Fh
mov dword ptr [ebp + 0Ch], esi
dec ebx
pop esi
cmp ebx, esi
jbe short loc_82c6c7
mov ebx, esi
loc_82c6c7:
add ecx, dword ptr [ebp - 8]
mov edx, ecx
sar edx, 4
dec edx
cmp edx, esi
mov dword ptr [ebp - 4], ecx
jbe short loc_82c6d9
mov edx, esi
loc_82c6d9:
cmp ebx, edx
je short loc_82c73b
mov ecx, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ecx + 4]
cmp esi, dword ptr [ecx + 8]
jne short loc_82c723
cmp ebx, 020h
mov esi, 080000000h
jae short loc_82c709
mov ecx, ebx
shr esi, cl
not esi
and dword ptr [eax + edi*4 + 044h], esi
dec byte ptr [ebx + eax*1 + 4]
jne short loc_82c723
mov ecx, dword ptr [ebp + 8]
and dword ptr [ecx], esi
jmp short loc_82c723
loc_82c709:
lea ecx, [ebx - 020h]
shr esi, cl
not esi
and dword ptr [eax + edi*4 + 0C4h], esi
dec byte ptr [ebx + eax*1 + 4]
jne short loc_82c723
mov ecx, dword ptr [ebp + 8]
and dword ptr [ecx + 4], esi
loc_82c723:
mov ecx, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [esi + 4], ecx
mov ecx, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esi + 8], ecx
loc_82c73b:
mov esi, dword ptr [ebp + 0Ch]
jmp short loc_82c743
loc_82c740:
mov ebx, dword ptr [ebp + 8]
loc_82c743:
cmp dword ptr [ebp - 0Ch], 0
jne short loc_82c751
cmp ebx, edx
je near ptr loc_82c7d1
loc_82c751:
mov ecx, dword ptr [ebp - 010h]
lea ecx, [ecx + edx*8]
mov ebx, dword ptr [ecx + 4]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 4], ebx
mov dword ptr [ecx + 4], esi
mov ecx, dword ptr [esi + 4]
mov dword ptr [ecx + 8], esi
mov ecx, dword ptr [esi + 4]
cmp ecx, dword ptr [esi + 8]
jne short loc_82c7d1
mov cl, byte ptr [edx + eax*1 + 4]
mov byte ptr [ebp + 0Fh], cl
inc cl
cmp edx, 020h
mov byte ptr [edx + eax*1 + 4], cl
jae short loc_82c7a8
cmp byte ptr [ebp + 0Fh], 0
jne short loc_82c797
mov ecx, edx
mov ebx, 080000000h
shr ebx, cl
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx], ebx
loc_82c797:
mov ebx, 080000000h
mov ecx, edx
shr ebx, cl
lea eax, [eax + edi*4 + 044h]
or dword ptr [eax], ebx
jmp short loc_82c7d1
loc_82c7a8:
cmp byte ptr [ebp + 0Fh], 0
jne short loc_82c7be
lea ecx, [edx - 020h]
mov ebx, 080000000h
shr ebx, cl
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx + 4], ebx
loc_82c7be:
lea ecx, [edx - 020h]
mov edx, 080000000h
shr edx, cl
lea eax, [eax + edi*4 + 0C4h]
or dword ptr [eax], edx
loc_82c7d1:
mov eax, dword ptr [ebp - 4]
mov dword ptr [esi], eax
mov dword ptr [eax + esi*1 - 4], eax
mov eax, dword ptr [ebp - 010h]
dec dword ptr [eax]
jne near ptr loc_82c8dc
mov eax, dword ptr ds:[unk_c9c2d8]
test eax, eax
je near ptr loc_82c8ce
mov ecx, dword ptr ds:[unk_c9c2f0]
mov esi, dword ptr ds:[__imp__VirtualFree@12]
push 04000h
shl ecx, 0Fh
add ecx, dword ptr [eax + 0Ch]
mov ebx, 08000h
push ebx
push ecx
call esi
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
jne short loc_82c85f
and dword ptr [eax + 4], 0FFFFFFFEh
mov eax, dword ptr ds:[unk_c9c2d8]
loc_82c85f:
cmp dword ptr [eax + 8], -1
jne short loc_82c8ce
push ebx
push 0
push dword ptr [eax + 0Ch]
call esi
mov eax, dword ptr ds:[unk_c9c2d8]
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
mov eax, dword ptr [ebp + 8]
add esp, 0Ch
dec dword ptr ds:[unk_c9c2dc]
cmp eax, dword ptr ds:[unk_c9c2d8]
jbe short loc_82c8c4
sub dword ptr [ebp + 8], 014h
loc_82c8c4:
mov eax, dword ptr ds:[unk_c9c2e0]
mov dword ptr ds:[unk_c9c2e8], eax
loc_82c8ce:
mov eax, dword ptr [ebp + 8]
mov dword ptr ds:[unk_c9c2d8], eax
mov dword ptr ds:[unk_c9c2f0], edi
loc_82c8dc:
pop ebx
loc_82c8dd:
pop edi
pop esi
leave
ret
.text ends
end
