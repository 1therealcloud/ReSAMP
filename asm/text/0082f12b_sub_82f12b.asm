.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __store_num:near
extern __store_str:near
extern lpMultiByteStr:byte
extern sub_82f36b:near
extern sub_835932:near
public sub_82f12b
public loc_82f17c
public loc_82f186
public loc_82f190
public loc_82f19b
public loc_82f1a7
public loc_82f1b0
public loc_82f1b4
public loc_82f1be
public loc_82f1eb
public loc_82f1ec
public loc_82f1f6
public loc_82f202
public loc_82f207
public loc_82f20a
public loc_82f218
public loc_82f22d
public loc_82f236
public loc_82f267
public loc_82f274
public loc_82f284
public loc_82f286
public loc_82f2a3
public loc_82f2ad
public loc_82f2bc
public loc_82f2ca
public loc_82f2cd
public loc_82f2ce
public loc_82f2d1
public loc_82f2d8
public loc_82f2ef
public loc_82f308
public loc_82f318
public loc_82f326
public loc_82f336
public loc_82f33a
public loc_82f348
public loc_82f35f
public loc_82f365
.text segment byte public use32 'CODE'
sub_82f12b:
push ebp
mov ebp, esp
movsx eax, al
cmp eax, 05Ah
push esi
push edi
mov edi, ecx
mov esi, edx
jg near ptr loc_82f236
je near ptr loc_82f2ef
cmp eax, 04Dh
jg short loc_82f1be
je short loc_82f1b4
sub eax, 025h
je short loc_82f1a7
sub eax, 01Ch
je short loc_82f19b
dec eax
je short loc_82f186
sub eax, 6
je short loc_82f17c
dec eax
jne short loc_82f1b0
mov eax, dword ptr [esi + 8]
cdq
push 0Ch
pop ecx
idiv ecx
mov eax, edx
test eax, eax
jne near ptr loc_82f2ce
push ecx
pop eax
jmp near ptr loc_82f2ce
loc_82f17c:
push dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 8]
push 2
jmp short loc_82f1eb
loc_82f186:
mov edx, dword ptr [esi + 010h]
mov esi, dword ptr [ebp + 0Ch]
mov edx, dword ptr [esi + edx*4 + 068h]
loc_82f190:
mov ecx, edi
pop edi
mov eax, ebx
pop esi
jmp near ptr loc_82f365
loc_82f19b:
mov edx, dword ptr [esi + 018h]
mov esi, dword ptr [ebp + 0Ch]
mov edx, dword ptr [esi + edx*4 + 01Ch]
jmp short loc_82f190
loc_82f1a7:
mov eax, dword ptr [edi]
mov byte ptr [eax], 025h
inc dword ptr [edi]
dec dword ptr [ebx]
loc_82f1b0:
pop edi
pop esi
pop ebp
ret
loc_82f1b4:
push dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 4]
push 2
jmp short loc_82f1eb
loc_82f1be:
sub eax, 053h
je short loc_82f22d
dec eax
dec eax
je short loc_82f207
dec eax
dec eax
je short loc_82f1f6
dec eax
je near ptr loc_82f2a3
dec eax
jne short loc_82f1b0
mov eax, dword ptr [esi + 014h]
cdq
push 064h
pop ecx
idiv ecx
push dword ptr [ebp + 010h]
push 4
add eax, 013h
imul eax, eax, 064h
add eax, edx
loc_82f1eb:
pop edx
loc_82f1ec:
mov ecx, ebx
call near ptr __store_num
pop ecx
jmp short loc_82f1b0
loc_82f1f6:
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_82f202
push 6
pop ecx
jmp short loc_82f20a
loc_82f202:
lea ecx, [eax - 1]
jmp short loc_82f20a
loc_82f207:
mov ecx, dword ptr [esi + 018h]
loc_82f20a:
mov esi, dword ptr [esi + 01Ch]
cmp esi, ecx
jge short loc_82f218
xor eax, eax
jmp near ptr loc_82f2ce
loc_82f218:
mov eax, esi
push 7
cdq
pop esi
idiv esi
cmp edx, ecx
jl near ptr loc_82f2ce
jmp near ptr loc_82f2cd
loc_82f22d:
push dword ptr [ebp + 010h]
mov eax, dword ptr [esi]
push 2
jmp short loc_82f1eb
loc_82f236:
cmp eax, 06Dh
jg near ptr loc_82f2d8
je near ptr loc_82f2ca
sub eax, 061h
je short loc_82f2bc
dec eax
je short loc_82f2ad
dec eax
je short loc_82f274
dec eax
je short loc_82f267
sub eax, 6
jne near ptr loc_82f1b0
push dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 01Ch]
inc eax
push 3
jmp short loc_82f1eb
loc_82f267:
push dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 0Ch]
push 2
jmp near ptr loc_82f1eb
loc_82f274:
cmp dword ptr [ebp + 010h], 0
push dword ptr [ebp + 0Ch]
push ebx
push edi
push esi
je short loc_82f284
push 1
jmp short loc_82f286
loc_82f284:
push 0
loc_82f286:
push dword ptr [ebp + 8]
call near ptr sub_82f36b
add esp, 018h
cmp dword ptr [ebx], 0
je near ptr loc_82f1b0
mov eax, dword ptr [edi]
mov byte ptr [eax], 020h
inc dword ptr [edi]
dec dword ptr [ebx]
loc_82f2a3:
push dword ptr [ebp + 0Ch]
push ebx
push edi
push esi
push 2
jmp short loc_82f326
loc_82f2ad:
mov edx, dword ptr [esi + 010h]
mov esi, dword ptr [ebp + 0Ch]
mov edx, dword ptr [esi + edx*4 + 038h]
jmp near ptr loc_82f190
loc_82f2bc:
mov edx, dword ptr [esi + 018h]
mov esi, dword ptr [ebp + 0Ch]
mov edx, dword ptr [esi + edx*4]
jmp near ptr loc_82f190
loc_82f2ca:
mov eax, dword ptr [esi + 010h]
loc_82f2cd:
inc eax
loc_82f2ce:
push dword ptr [ebp + 010h]
loc_82f2d1:
push 2
jmp near ptr loc_82f1eb
loc_82f2d8:
sub eax, 070h
je short loc_82f348
sub eax, 7
je short loc_82f33a
dec eax
je short loc_82f318
dec eax
je short loc_82f308
dec eax
jne near ptr loc_82f1b0
loc_82f2ef:
call near ptr sub_835932
xor edx, edx
cmp dword ptr [esi + 020h], edx
setne dl
mov edx, dword ptr [edx*4 + lpMultiByteStr]
jmp near ptr loc_82f190
loc_82f308:
push dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 014h]
cdq
push 064h
pop ecx
idiv ecx
mov eax, edx
jmp short loc_82f2d1
loc_82f318:
cmp dword ptr [ebp + 010h], 0
push dword ptr [ebp + 0Ch]
push ebx
push edi
push esi
je short loc_82f336
push 1
loc_82f326:
push dword ptr [ebp + 8]
call near ptr sub_82f36b
add esp, 018h
jmp near ptr loc_82f1b0
loc_82f336:
push 0
jmp short loc_82f326
loc_82f33a:
push dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 018h]
xor edx, edx
inc edx
jmp near ptr loc_82f1ec
loc_82f348:
cmp dword ptr [esi + 8], 0Bh
mov edx, dword ptr [ebp + 0Ch]
mov ecx, edi
pop edi
mov eax, ebx
pop esi
jg short loc_82f35f
mov edx, dword ptr [edx + 098h]
jmp short loc_82f365
loc_82f35f:
mov edx, dword ptr [edx + 09Ch]
loc_82f365:
pop ebp
jmp near ptr __store_str
.text ends
end
