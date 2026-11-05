.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___sbh_alloc_new_group:near
extern ___sbh_alloc_new_region:near
extern unk_c9c2d8:byte
extern unk_c9c2dc:byte
extern unk_c9c2e0:byte
extern unk_c9c2e8:byte
extern unk_c9c2f0:byte
public ___sbh_alloc_block
public loc_82d1ff
public loc_82d20c
public loc_82d21a
public loc_82d22e
public loc_82d233
public loc_82d23c
public loc_82d24d
public loc_82d254
public loc_82d25c
public loc_82d283
public loc_82d29f
public loc_82d2b6
public loc_82d2b9
public loc_82d2e4
public loc_82d2f0
public loc_82d2f5
public loc_82d2fe
public loc_82d307
public loc_82d30e
public loc_82d320
public loc_82d338
public loc_82d33f
public loc_82d342
public loc_82d363
public loc_82d3a3
public loc_82d3cc
public loc_82d3cf
public loc_82d42e
public loc_82d440
public loc_82d453
public loc_82d469
public loc_82d46c
public loc_82d478
public loc_82d47b
public loc_82d4b1
public loc_82d4b9
.text segment byte public use32 'CODE'
___sbh_alloc_block:
push ebp
mov ebp, esp
sub esp, 014h
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr ds:[unk_c9c2dc]
mov edx, dword ptr ds:[unk_c9c2e0]
add ecx, 017h
and ecx, 0FFFFFFF0h
push ebx
mov dword ptr [ebp - 010h], ecx
sar ecx, 4
push esi
lea eax, [eax + eax*4]
push edi
dec ecx
cmp ecx, 020h
lea edi, [edx + eax*4]
mov dword ptr [ebp - 4], edi
jge short loc_82d1ff
or esi, 0FFFFFFFFh
shr esi, cl
or dword ptr [ebp - 8], 0FFFFFFFFh
jmp short loc_82d20c
loc_82d1ff:
add ecx, -020h
or eax, 0FFFFFFFFh
xor esi, esi
shr eax, cl
mov dword ptr [ebp - 8], eax
loc_82d20c:
mov eax, dword ptr ds:[unk_c9c2e8]
mov ebx, eax
mov dword ptr [ebp - 0Ch], esi
cmp ebx, edi
jmp short loc_82d22e
loc_82d21a:
mov ecx, dword ptr [ebx + 4]
mov edi, dword ptr [ebx]
and ecx, dword ptr [ebp - 8]
and edi, esi
or ecx, edi
jne short loc_82d233
add ebx, 014h
cmp ebx, dword ptr [ebp - 4]
loc_82d22e:
mov dword ptr [ebp + 8], ebx
jb short loc_82d21a
loc_82d233:
cmp ebx, dword ptr [ebp - 4]
jne short loc_82d25c
mov ebx, edx
jmp short loc_82d24d
loc_82d23c:
mov ecx, dword ptr [ebx + 4]
mov edi, dword ptr [ebx]
and ecx, dword ptr [ebp - 8]
and edi, esi
or ecx, edi
jne short loc_82d254
add ebx, 014h
loc_82d24d:
cmp ebx, eax
mov dword ptr [ebp + 8], ebx
jb short loc_82d23c
loc_82d254:
cmp ebx, eax
je near ptr loc_82d2f0
loc_82d25c:
mov dword ptr ds:[unk_c9c2e8], ebx
mov eax, dword ptr [ebx + 010h]
mov edx, dword ptr [eax]
cmp edx, -1
mov dword ptr [ebp - 4], edx
je short loc_82d283
mov ecx, dword ptr [eax + edx*4 + 0C4h]
mov edi, dword ptr [eax + edx*4 + 044h]
and ecx, dword ptr [ebp - 8]
and edi, esi
or ecx, edi
jne short loc_82d2b9
loc_82d283:
mov edx, dword ptr [eax + 0C4h]
and edx, dword ptr [ebp - 8]
and dword ptr [ebp - 4], 0
lea ecx, [eax + 044h]
mov esi, dword ptr [ecx]
and esi, dword ptr [ebp - 0Ch]
or edx, esi
mov esi, dword ptr [ebp - 0Ch]
jne short loc_82d2b6
loc_82d29f:
mov edx, dword ptr [ecx + 084h]
and edx, dword ptr [ebp - 8]
inc dword ptr [ebp - 4]
add ecx, 4
mov edi, dword ptr [ecx]
and edi, esi
or edx, edi
je short loc_82d29f
loc_82d2b6:
mov edx, dword ptr [ebp - 4]
loc_82d2b9:
mov ecx, edx
imul ecx, ecx, 0204h
lea ecx, [ecx + eax*1 + 0144h]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [eax + edx*4 + 044h]
xor edi, edi
and ecx, esi
jne short loc_82d342
mov ecx, dword ptr [eax + edx*4 + 0C4h]
and ecx, dword ptr [ebp - 8]
push 020h
pop edi
jmp short loc_82d342
loc_82d2e4:
cmp dword ptr [ebx + 8], 0
jne short loc_82d2f5
add ebx, 014h
mov dword ptr [ebp + 8], ebx
loc_82d2f0:
cmp ebx, dword ptr [ebp - 4]
jb short loc_82d2e4
loc_82d2f5:
cmp ebx, dword ptr [ebp - 4]
jne short loc_82d320
mov ebx, edx
jmp short loc_82d307
loc_82d2fe:
cmp dword ptr [ebx + 8], 0
jne short loc_82d30e
add ebx, 014h
loc_82d307:
cmp ebx, eax
mov dword ptr [ebp + 8], ebx
jb short loc_82d2fe
loc_82d30e:
cmp ebx, eax
jne short loc_82d320
call near ptr ___sbh_alloc_new_region
mov ebx, eax
test ebx, ebx
mov dword ptr [ebp + 8], ebx
je short loc_82d338
loc_82d320:
push ebx
call near ptr ___sbh_alloc_new_group
pop ecx
mov ecx, dword ptr [ebx + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebx + 010h]
cmp dword ptr [eax], -1
jne near ptr loc_82d25c
loc_82d338:
xor eax, eax
jmp near ptr loc_82d4b9
loc_82d33f:
shl ecx, 1
inc edi
loc_82d342:
test ecx, ecx
jge short loc_82d33f
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ecx + edi*8 + 4]
mov ecx, dword ptr [edx]
sub ecx, dword ptr [ebp - 010h]
mov esi, ecx
sar esi, 4
dec esi
cmp esi, 03Fh
mov dword ptr [ebp - 8], ecx
jle short loc_82d363
push 03Fh
pop esi
loc_82d363:
cmp esi, edi
je near ptr loc_82d46c
mov ecx, dword ptr [edx + 4]
cmp ecx, dword ptr [edx + 8]
jne short loc_82d3cf
cmp edi, 020h
mov ebx, 080000000h
jge short loc_82d3a3
mov ecx, edi
shr ebx, cl
mov ecx, dword ptr [ebp - 4]
lea edi, [eax + edi*1 + 4]
not ebx
mov dword ptr [ebp - 014h], ebx
and ebx, dword ptr [eax + ecx*4 + 044h]
mov dword ptr [eax + ecx*4 + 044h], ebx
dec byte ptr [edi]
jne short loc_82d3cc
mov ecx, dword ptr [ebp - 014h]
mov ebx, dword ptr [ebp + 8]
and dword ptr [ebx], ecx
jmp short loc_82d3cf
loc_82d3a3:
lea ecx, [edi - 020h]
shr ebx, cl
mov ecx, dword ptr [ebp - 4]
lea ecx, [eax + ecx*4 + 0C4h]
lea edi, [eax + edi*1 + 4]
not ebx
and dword ptr [ecx], ebx
dec byte ptr [edi]
mov dword ptr [ebp - 014h], ebx
jne short loc_82d3cc
mov ebx, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 014h]
and dword ptr [ebx + 4], ecx
jmp short loc_82d3cf
loc_82d3cc:
mov ebx, dword ptr [ebp + 8]
loc_82d3cf:
cmp dword ptr [ebp - 8], 0
mov ecx, dword ptr [edx + 8]
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov ecx, dword ptr [edx + 4]
mov edi, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edi
je near ptr loc_82d478
mov ecx, dword ptr [ebp - 0Ch]
lea ecx, [ecx + esi*8]
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 8], ecx
mov dword ptr [edx + 4], edi
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr [edx + 4]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [edx + 4]
cmp ecx, dword ptr [edx + 8]
jne short loc_82d469
mov cl, byte ptr [esi + eax*1 + 4]
mov byte ptr [ebp + 0Bh], cl
inc cl
cmp esi, 020h
mov byte ptr [esi + eax*1 + 4], cl
jge short loc_82d440
cmp byte ptr [ebp + 0Bh], 0
jne short loc_82d42e
mov edi, 080000000h
mov ecx, esi
shr edi, cl
or dword ptr [ebx], edi
loc_82d42e:
mov ecx, esi
mov edi, 080000000h
shr edi, cl
mov ecx, dword ptr [ebp - 4]
or dword ptr [eax + ecx*4 + 044h], edi
jmp short loc_82d469
loc_82d440:
cmp byte ptr [ebp + 0Bh], 0
jne short loc_82d453
lea ecx, [esi - 020h]
mov edi, 080000000h
shr edi, cl
or dword ptr [ebx + 4], edi
loc_82d453:
mov ecx, dword ptr [ebp - 4]
lea edi, [eax + ecx*4 + 0C4h]
lea ecx, [esi - 020h]
mov esi, 080000000h
shr esi, cl
or dword ptr [edi], esi
loc_82d469:
mov ecx, dword ptr [ebp - 8]
loc_82d46c:
test ecx, ecx
je short loc_82d47b
mov dword ptr [edx], ecx
mov dword ptr [ecx + edx*1 - 4], ecx
jmp short loc_82d47b
loc_82d478:
mov ecx, dword ptr [ebp - 8]
loc_82d47b:
mov esi, dword ptr [ebp - 010h]
add edx, ecx
lea ecx, [esi + 1]
mov dword ptr [edx], ecx
mov dword ptr [edx + esi*1 - 4], ecx
mov esi, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [esi]
test ecx, ecx
lea edi, [ecx + 1]
mov dword ptr [esi], edi
jne short loc_82d4b1
cmp ebx, dword ptr ds:[unk_c9c2d8]
jne short loc_82d4b1
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr ds:[unk_c9c2f0]
jne short loc_82d4b1
and dword ptr ds:[unk_c9c2d8], 0
loc_82d4b1:
mov ecx, dword ptr [ebp - 4]
mov dword ptr [eax], ecx
lea eax, [edx + 4]
loc_82d4b9:
pop edi
pop esi
pop ebx
leave
ret
db 0CCh,0CCh
.text ends
end
