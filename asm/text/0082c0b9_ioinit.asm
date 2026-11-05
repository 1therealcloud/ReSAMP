.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtInitCritSecAndSpinCount:near
extern __imp__GetFileType@4:byte
extern __imp__GetStartupInfoA@4:byte
extern __imp__GetStdHandle@4:byte
extern __imp__SetHandleCount@4:byte
extern _malloc:near
extern unk_c9c2fc:byte
extern unk_c9c300:byte
extern unk_c9c304:byte
public __ioinit
public loc_82c0d5
public loc_82c0ec
public loc_82c10a
public loc_82c14b
public loc_82c158
public loc_82c174
public loc_82c18a
public loc_82c19b
public loc_82c1a1
public loc_82c1a7
public loc_82c1ca
public loc_82c206
public loc_82c211
public loc_82c213
public loc_82c231
public loc_82c236
public loc_82c240
public loc_82c26b
public loc_82c274
public loc_82c28d
public loc_82c293
public loc_82c297
public loc_82c2af
public loc_82c2b2
.text segment byte public use32 'CODE'
__ioinit:
sub esp, 048h
push ebx
mov ebx, 0480h
push ebx
call near ptr _malloc
test eax, eax
pop ecx
jne short loc_82c0d5
or eax, 0FFFFFFFFh
jmp near ptr loc_82c2b2
loc_82c0d5:
mov dword ptr ds:[unk_c9c300], eax
mov dword ptr ds:[unk_c9c2fc], 020h
lea ecx, [eax + 0480h]
jmp short loc_82c10a
loc_82c0ec:
and byte ptr [eax + 4], 0
or dword ptr [eax], 0FFFFFFFFh
and dword ptr [eax + 8], 0
mov byte ptr [eax + 5], 0Ah
mov ecx, dword ptr ds:[unk_c9c300]
add eax, 024h
add ecx, 0480h
loc_82c10a:
cmp eax, ecx
jb short loc_82c0ec
push ebp
push esi
push edi
lea eax, [esp + 014h]
push eax
call dword ptr ds:[__imp__GetStartupInfoA@4]
cmp word ptr [esp + 046h], 0
je near ptr loc_82c211
mov eax, dword ptr [esp + 048h]
test eax, eax
je near ptr loc_82c211
mov edi, dword ptr [eax]
lea ebp, [eax + 4]
lea eax, [edi + ebp*1]
mov dword ptr [esp + 010h], eax
mov eax, 0800h
cmp edi, eax
jl short loc_82c14b
mov edi, eax
loc_82c14b:
cmp dword ptr ds:[unk_c9c2fc], edi
jge short loc_82c1a1
mov esi, offset unk_c9c304
loc_82c158:
push ebx
call near ptr _malloc
test eax, eax
pop ecx
je short loc_82c19b
add dword ptr ds:[unk_c9c2fc], 020h
mov dword ptr [esi], eax
lea ecx, [eax + 0480h]
jmp short loc_82c18a
loc_82c174:
and byte ptr [eax + 4], 0
or dword ptr [eax], 0FFFFFFFFh
and dword ptr [eax + 8], 0
mov byte ptr [eax + 5], 0Ah
mov ecx, dword ptr [esi]
add eax, 024h
add ecx, ebx
loc_82c18a:
cmp eax, ecx
jb short loc_82c174
add esi, 4
cmp dword ptr ds:[unk_c9c2fc], edi
jl short loc_82c158
jmp short loc_82c1a1
loc_82c19b:
mov edi, dword ptr ds:[unk_c9c2fc]
loc_82c1a1:
xor ebx, ebx
test edi, edi
jle short loc_82c211
loc_82c1a7:
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax]
cmp eax, -1
je short loc_82c206
mov cl, byte ptr [ebp]
test cl, 1
je short loc_82c206
test cl, 8
jne short loc_82c1ca
push eax
call dword ptr ds:[__imp__GetFileType@4]
test eax, eax
je short loc_82c206
loc_82c1ca:
mov ecx, ebx
mov eax, ebx
and eax, 01Fh
lea eax, [eax + eax*8]
sar ecx, 5
mov ecx, dword ptr [ecx*4 + unk_c9c300]
lea esi, [ecx + eax*4]
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax]
mov dword ptr [esi], eax
mov al, byte ptr [ebp]
mov byte ptr [esi + 4], al
lea eax, [esi + 0Ch]
push 0FA0h
push eax
call near ptr ___crtInitCritSecAndSpinCount
test eax, eax
pop ecx
pop ecx
je short loc_82c231
inc dword ptr [esi + 8]
loc_82c206:
add dword ptr [esp + 010h], 4
inc ebx
inc ebp
cmp ebx, edi
jl short loc_82c1a7
loc_82c211:
xor ebx, ebx
loc_82c213:
mov ecx, dword ptr ds:[unk_c9c300]
lea eax, [ebx + ebx*8]
lea esi, [ecx + eax*4]
cmp dword ptr [esi], -1
jne short loc_82c293
test ebx, ebx
mov byte ptr [esi + 4], 081h
jne short loc_82c236
push -0Ah
pop eax
jmp short loc_82c240
loc_82c231:
or eax, 0FFFFFFFFh
jmp short loc_82c2af
loc_82c236:
mov eax, ebx
dec eax
neg eax
sbb eax, eax
add eax, -0Bh
loc_82c240:
push eax
call dword ptr ds:[__imp__GetStdHandle@4]
mov edi, eax
cmp edi, -1
je short loc_82c28d
push edi
call dword ptr ds:[__imp__GetFileType@4]
test eax, eax
je short loc_82c28d
and eax, 0FFh
cmp eax, 2
mov dword ptr [esi], edi
jne short loc_82c26b
or byte ptr [esi + 4], 040h
jmp short loc_82c274
loc_82c26b:
cmp eax, 3
jne short loc_82c274
or byte ptr [esi + 4], 8
loc_82c274:
lea eax, [esi + 0Ch]
push 0FA0h
push eax
call near ptr ___crtInitCritSecAndSpinCount
test eax, eax
pop ecx
pop ecx
je short loc_82c231
inc dword ptr [esi + 8]
jmp short loc_82c297
loc_82c28d:
or byte ptr [esi + 4], 040h
jmp short loc_82c297
loc_82c293:
or byte ptr [esi + 4], 080h
loc_82c297:
inc ebx
cmp ebx, 3
jl near ptr loc_82c213
push dword ptr ds:[unk_c9c2fc]
call dword ptr ds:[__imp__SetHandleCount@4]
xor eax, eax
loc_82c2af:
pop edi
pop esi
pop ebp
loc_82c2b2:
pop ebx
add esp, 048h
ret
.text ends
end
