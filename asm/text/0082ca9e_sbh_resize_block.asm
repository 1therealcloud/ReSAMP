.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___sbh_resize_block
public loc_82cb13
public loc_82cb3f
public loc_82cb5e
public loc_82cb98
public loc_82cbe4
public loc_82cbec
public loc_82cc02
public loc_82cc0c
public loc_82cc15
public loc_82cc27
public loc_82cc2a
public loc_82cc39
public loc_82cc40
public loc_82cc6b
public loc_82cc84
public loc_82ccaf
public loc_82cccb
public loc_82ccce
public loc_82ccf5
public loc_82cd3b
public loc_82cd43
public loc_82cd59
public loc_82cd63
public loc_82cd6c
public loc_82cd75
public loc_82cd78
.text segment byte public use32 'CODE'
___sbh_resize_block:
push ebp
mov ebp, esp
sub esp, 0Ch
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + 010h]
push ebx
push esi
mov esi, dword ptr [ebp + 010h]
push edi
mov edi, dword ptr [ebp + 0Ch]
mov edx, edi
sub edx, dword ptr [ecx + 0Ch]
add esi, 017h
shr edx, 0Fh
mov ecx, edx
imul ecx, ecx, 0204h
lea ecx, [ecx + eax*1 + 0144h]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [edi - 4]
and esi, 0FFFFFFF0h
dec ecx
cmp esi, ecx
lea edi, [ecx + edi*1 - 4]
mov ebx, dword ptr [edi]
mov dword ptr [ebp + 010h], ecx
mov dword ptr [ebp - 4], ebx
jle near ptr loc_82cc40
test bl, 1
jne near ptr loc_82cc39
add ebx, ecx
cmp esi, ebx
jg near ptr loc_82cc39
mov ecx, dword ptr [ebp - 4]
sar ecx, 4
dec ecx
cmp ecx, 03Fh
mov dword ptr [ebp - 8], ecx
jbe short loc_82cb13
push 03Fh
pop ecx
mov dword ptr [ebp - 8], ecx
loc_82cb13:
mov ebx, dword ptr [edi + 4]
cmp ebx, dword ptr [edi + 8]
jne short loc_82cb5e
cmp ecx, 020h
mov ebx, 080000000h
jae short loc_82cb3f
shr ebx, cl
mov ecx, dword ptr [ebp - 8]
lea ecx, [ecx + eax*1 + 4]
not ebx
and dword ptr [eax + edx*4 + 044h], ebx
dec byte ptr [ecx]
jne short loc_82cb5e
mov ecx, dword ptr [ebp + 8]
and dword ptr [ecx], ebx
jmp short loc_82cb5e
loc_82cb3f:
add ecx, -020h
shr ebx, cl
mov ecx, dword ptr [ebp - 8]
lea ecx, [ecx + eax*1 + 4]
not ebx
and dword ptr [eax + edx*4 + 0C4h], ebx
dec byte ptr [ecx]
jne short loc_82cb5e
mov ecx, dword ptr [ebp + 8]
and dword ptr [ecx + 4], ebx
loc_82cb5e:
mov ecx, dword ptr [edi + 8]
mov ebx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], ebx
mov ecx, dword ptr [edi + 4]
mov edi, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edi
mov ecx, dword ptr [ebp + 010h]
sub ecx, esi
add dword ptr [ebp - 4], ecx
cmp dword ptr [ebp - 4], 0
jle near ptr loc_82cc27
mov edi, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
sar edi, 4
dec edi
cmp edi, 03Fh
lea ecx, [ecx + esi*1 - 4]
jbe short loc_82cb98
push 03Fh
pop edi
loc_82cb98:
mov ebx, dword ptr [ebp - 0Ch]
lea ebx, [ebx + edi*8]
mov dword ptr [ebp + 010h], ebx
mov ebx, dword ptr [ebx + 4]
mov dword ptr [ecx + 4], ebx
mov ebx, dword ptr [ebp + 010h]
mov dword ptr [ecx + 8], ebx
mov dword ptr [ebx + 4], ecx
mov ebx, dword ptr [ecx + 4]
mov dword ptr [ebx + 8], ecx
mov ebx, dword ptr [ecx + 4]
cmp ebx, dword ptr [ecx + 8]
jne short loc_82cc15
mov cl, byte ptr [edi + eax*1 + 4]
mov byte ptr [ebp + 013h], cl
inc cl
cmp edi, 020h
mov byte ptr [edi + eax*1 + 4], cl
jae short loc_82cbec
cmp byte ptr [ebp + 013h], 0
jne short loc_82cbe4
mov ecx, edi
mov ebx, 080000000h
shr ebx, cl
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx], ebx
loc_82cbe4:
lea eax, [eax + edx*4 + 044h]
mov ecx, edi
jmp short loc_82cc0c
loc_82cbec:
cmp byte ptr [ebp + 013h], 0
jne short loc_82cc02
lea ecx, [edi - 020h]
mov ebx, 080000000h
shr ebx, cl
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx + 4], ebx
loc_82cc02:
lea eax, [eax + edx*4 + 0C4h]
lea ecx, [edi - 020h]
loc_82cc0c:
mov edx, 080000000h
shr edx, cl
or dword ptr [eax], edx
loc_82cc15:
mov edx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
lea eax, [edx + esi*1 - 4]
mov dword ptr [eax], ecx
mov dword ptr [ecx + eax*1 - 4], ecx
jmp short loc_82cc2a
loc_82cc27:
mov edx, dword ptr [ebp + 0Ch]
loc_82cc2a:
lea eax, [esi + 1]
mov dword ptr [edx - 4], eax
mov dword ptr [edx + esi*1 - 8], eax
jmp near ptr loc_82cd75
loc_82cc39:
xor eax, eax
jmp near ptr loc_82cd78
loc_82cc40:
jge near ptr loc_82cd75
mov ebx, dword ptr [ebp + 0Ch]
sub dword ptr [ebp + 010h], esi
lea ecx, [esi + 1]
mov dword ptr [ebx - 4], ecx
lea ebx, [ebx + esi*1 - 4]
mov esi, dword ptr [ebp + 010h]
sar esi, 4
dec esi
cmp esi, 03Fh
mov dword ptr [ebp + 0Ch], ebx
mov dword ptr [ebx - 4], ecx
jbe short loc_82cc6b
push 03Fh
pop esi
loc_82cc6b:
test byte ptr [ebp - 4], 1
jne near ptr loc_82ccf5
mov esi, dword ptr [ebp - 4]
sar esi, 4
dec esi
cmp esi, 03Fh
jbe short loc_82cc84
push 03Fh
pop esi
loc_82cc84:
mov ecx, dword ptr [edi + 4]
cmp ecx, dword ptr [edi + 8]
jne short loc_82ccce
cmp esi, 020h
mov ebx, 080000000h
jae short loc_82ccaf
mov ecx, esi
shr ebx, cl
lea esi, [esi + eax*1 + 4]
not ebx
and dword ptr [eax + edx*4 + 044h], ebx
dec byte ptr [esi]
jne short loc_82cccb
mov ecx, dword ptr [ebp + 8]
and dword ptr [ecx], ebx
jmp short loc_82cccb
loc_82ccaf:
lea ecx, [esi - 020h]
shr ebx, cl
lea ecx, [esi + eax*1 + 4]
not ebx
and dword ptr [eax + edx*4 + 0C4h], ebx
dec byte ptr [ecx]
jne short loc_82cccb
mov ecx, dword ptr [ebp + 8]
and dword ptr [ecx + 4], ebx
loc_82cccb:
mov ebx, dword ptr [ebp + 0Ch]
loc_82ccce:
mov ecx, dword ptr [edi + 8]
mov esi, dword ptr [edi + 4]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [edi + 8]
mov ecx, dword ptr [edi + 4]
mov dword ptr [ecx + 8], esi
mov esi, dword ptr [ebp + 010h]
add esi, dword ptr [ebp - 4]
mov dword ptr [ebp + 010h], esi
sar esi, 4
dec esi
cmp esi, 03Fh
jbe short loc_82ccf5
push 03Fh
pop esi
loc_82ccf5:
mov ecx, dword ptr [ebp - 0Ch]
lea ecx, [ecx + esi*8]
mov edi, dword ptr [ecx + 4]
mov dword ptr [ebx + 8], ecx
mov dword ptr [ebx + 4], edi
mov dword ptr [ecx + 4], ebx
mov ecx, dword ptr [ebx + 4]
mov dword ptr [ecx + 8], ebx
mov ecx, dword ptr [ebx + 4]
cmp ecx, dword ptr [ebx + 8]
jne short loc_82cd6c
mov cl, byte ptr [esi + eax*1 + 4]
mov byte ptr [ebp + 0Fh], cl
inc cl
cmp esi, 020h
mov byte ptr [esi + eax*1 + 4], cl
jae short loc_82cd43
cmp byte ptr [ebp + 0Fh], 0
jne short loc_82cd3b
mov ecx, esi
mov edi, 080000000h
shr edi, cl
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx], edi
loc_82cd3b:
lea eax, [eax + edx*4 + 044h]
mov ecx, esi
jmp short loc_82cd63
loc_82cd43:
cmp byte ptr [ebp + 0Fh], 0
jne short loc_82cd59
lea ecx, [esi - 020h]
mov edi, 080000000h
shr edi, cl
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx + 4], edi
loc_82cd59:
lea eax, [eax + edx*4 + 0C4h]
lea ecx, [esi - 020h]
loc_82cd63:
mov edx, 080000000h
shr edx, cl
or dword ptr [eax], edx
loc_82cd6c:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebx], eax
mov dword ptr [eax + ebx*1 - 4], eax
loc_82cd75:
xor eax, eax
inc eax
loc_82cd78:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
