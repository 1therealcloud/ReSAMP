.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_785538:near
public sub_7a4391
public loc_7a43aa
public loc_7a43bc
public loc_7a4450
public loc_7a4471
public loc_7a44b1
public loc_7a44c5
public loc_7a4500
public loc_7a4505
public loc_7a4519
public loc_7a451d
public loc_7a4522
public loc_7a4524
public loc_7a4571
public loc_7a4580
public loc_7a4582
public loc_7a459a
public loc_7a45b0
public loc_7a45b2
public loc_7a45b3
public loc_7a45b9
public loc_7a45be
.text segment byte public use32 'CODE'
sub_7a4391:
push ebp
mov ebp, esp
sub esp, 060h
push esi
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
mov esi, ecx
jne short loc_7a43aa
xor eax, eax
inc eax
jmp near ptr loc_7a45b3
loc_7a43aa:
mov ecx, edi
call near ptr sub_785538
test eax, eax
je short loc_7a43bc
xor eax, eax
jmp near ptr loc_7a45b3
loc_7a43bc:
mov ecx, dword ptr [edi]
mov eax, dword ptr [edi + 4]
and ecx, 0FFFFFFh
xor edx, edx
div ecx
push ebx
cmp eax, 1
mov dword ptr [ebp - 01Ch], eax
jbe near ptr loc_7a45b0
mov eax, dword ptr [esi + 058h]
and dword ptr [ebp + 8], 0
mov ebx, eax
mov eax, dword ptr [esi + 060h]
mov edx, eax
mov eax, dword ptr [esi + 054h]
shl eax, 2
shl ebx, 2
and dword ptr [ebp + ebx*1 - 040h], 0
shl edx, 2
and dword ptr [ebp + edx*1 - 040h], 0
and dword ptr [ebp + eax*1 - 040h], 0
mov dword ptr [ebp - 018h], eax
mov eax, dword ptr [esi + 068h]
shl eax, 2
and dword ptr [ebp + eax*1 - 040h], 0
mov dword ptr [ebp - 014h], eax
push 2
pop eax
mov dword ptr [ebp + ebx*1 - 060h], eax
mov dword ptr [ebp + edx*1 - 060h], 3
mov edx, dword ptr [ebp - 018h]
mov dword ptr [ebp + edx*1 - 060h], eax
mov eax, dword ptr [ebp - 014h]
xor ebx, ebx
cmp dword ptr [ebp - 01Ch], ebx
mov dword ptr [ebp + eax*1 - 060h], 1
mov dword ptr [ebp - 8], ebx
jbe near ptr loc_7a45b0
mov eax, dword ptr [edi + 8]
shl ecx, 2
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 014h], ecx
mov dword ptr [ebp - 018h], eax
loc_7a4450:
mov ecx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [ecx]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + edi*4]
and dword ptr [ebp - 4], 0
test ebx, ebx
mov dword ptr [ebp - 010h], eax
jbe short loc_7a44c5
mov eax, dword ptr [ebp - 020h]
mov dword ptr [ebp - 0Ch], eax
loc_7a4471:
mov edx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [eax]
cmp edi, edx
jne short loc_7a44b1
mov ebx, dword ptr [ecx + 4]
cmp ebx, dword ptr [eax + 4]
jne short loc_7a44b1
mov ebx, dword ptr [ecx + 8]
cmp ebx, dword ptr [eax + 8]
jne short loc_7a44b1
mov ebx, dword ptr [ebp - 010h]
test byte ptr [ebx + 4], 080h
je short loc_7a44c5
mov ebx, dword ptr [esi + 010h]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 4], 080h
je short loc_7a44c5
fld qword ptr [ecx + 010h]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_7a44c5
loc_7a44b1:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 0Ch]
add eax, dword ptr [ebp - 014h]
mov edx, dword ptr [ebp - 4]
cmp edx, dword ptr [ebp - 8]
mov dword ptr [ebp - 0Ch], eax
jb short loc_7a4471
loc_7a44c5:
mov ebx, dword ptr [ebp - 8]
cmp dword ptr [ebp - 4], ebx
jne near ptr loc_7a459a
mov eax, dword ptr [esi + 058h]
cmp edi, eax
jne short loc_7a4505
cmp byte ptr [ecx + 050h], 3
jne short loc_7a4524
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0101h
jne short loc_7a4500
inc dword ptr [ebp + 8]
cmp dword ptr [ebp + 8], 2
jbe short loc_7a4500
cmp dword ptr [ebp + 0Ch], 0
je near ptr loc_7a45b9
loc_7a4500:
mov eax, dword ptr [esi + 060h]
jmp short loc_7a4524
loc_7a4505:
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + 4]
test ah, 1
je short loc_7a4519
test al, 040h
jne short loc_7a451d
mov eax, dword ptr [esi + 054h]
jmp short loc_7a4524
loc_7a4519:
test al, 040h
je short loc_7a4522
loc_7a451d:
mov eax, dword ptr [esi + 068h]
jmp short loc_7a4524
loc_7a4522:
mov eax, edi
loc_7a4524:
mov ecx, dword ptr [ecx + 02Ch]
cmp ecx, -1
je short loc_7a4582
mov edx, dword ptr [esi + 060h]
cmp edi, edx
jne short loc_7a4582
mov edi, dword ptr [esi + 030h]
and edi, 0FFFFh
cmp edi, 0101h
jne short loc_7a4582
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
je short loc_7a4580
mov eax, dword ptr [eax]
and eax, 0FF000000h
cmp eax, 04C000000h
je short loc_7a4571
cmp eax, 044000000h
je short loc_7a4571
cmp eax, 048000000h
je short loc_7a4571
cmp eax, 040000000h
jne short loc_7a4580
loc_7a4571:
inc dword ptr [ebp + 8]
cmp dword ptr [ebp + 8], 2
jbe short loc_7a4580
cmp dword ptr [ebp + 0Ch], 0
je short loc_7a45b9
loc_7a4580:
mov eax, edx
loc_7a4582:
cmp eax, 8
jae short loc_7a459a
mov ecx, eax
shl ecx, 2
lea eax, [ebp + ecx*1 - 040h]
inc dword ptr [eax]
mov eax, dword ptr [eax]
cmp eax, dword ptr [ebp + ecx*1 - 060h]
ja short loc_7a45be
loc_7a459a:
mov eax, dword ptr [ebp - 018h]
add eax, dword ptr [ebp - 014h]
inc ebx
cmp ebx, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 018h], eax
jb near ptr loc_7a4450
loc_7a45b0:
xor eax, eax
loc_7a45b2:
pop ebx
loc_7a45b3:
pop edi
pop esi
leave
ret 8
loc_7a45b9:
xor eax, eax
inc eax
jmp short loc_7a45b2
loc_7a45be:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_7a45b9
mov dword ptr [eax], ebx
jmp short loc_7a45b9
.text ends
end
