.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aClipMustBeFrom:byte
extern aInternalErrorM:byte
extern sub_7899a1:near
public sub_79d402
public loc_79d459
public loc_79d464
public loc_79d491
public loc_79d499
public loc_79d4a4
public loc_79d4d2
public loc_79d4d5
public loc_79d4ff
public loc_79d502
public loc_79d52b
public loc_79d532
public loc_79d54e
public loc_79d551
public loc_79d560
public loc_79d566
public loc_79d584
public loc_79d599
public loc_79d5b1
public loc_79d5b3
public loc_79d5cb
public loc_79d5e8
public loc_79d5fe
public loc_79d609
public loc_79d61f
public loc_79d624
.text segment byte public use32 'CODE'
sub_79d402:
push ebp
mov ebp, esp
sub esp, 028h
and dword ptr [ebp - 8], 0
push ebx
push esi
mov esi, dword ptr [ecx + 098h]
mov eax, dword ptr [esi]
push edi
mov edi, 0FFFFFFh
and eax, edi
cmp eax, 4
mov dword ptr [ebp - 0Ch], ecx
jne near ptr loc_79d609
cmp dword ptr [esi + 4], eax
jne near ptr loc_79d609
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [ecx + 014h]
mov dword ptr [ebp - 018h], edx
mov edx, dword ptr [edx + 0Ch]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [eax + 02Ch]
cmp edx, -1
je near ptr loc_79d5e8
mov esi, dword ptr [ecx + 018h]
mov ebx, dword ptr [esi + edx*4]
mov eax, dword ptr [eax + 0Ch]
xor edx, edx
loc_79d459:
cmp eax, edx
jne short loc_79d464
mov dword ptr [ebp - 8], 1
loc_79d464:
inc edx
cmp edx, 3
jb short loc_79d459
mov eax, dword ptr [ebx]
xor edx, edx
mov esi, eax
inc edx
and esi, edi
cmp dword ptr [ebx + 0Ch], edx
jne short loc_79d4a4
cmp eax, 010000001h
mov dword ptr [ebp - 8], edx
jne near ptr loc_79d566
mov eax, dword ptr [ebx + 8]
mov eax, dword ptr [eax]
mov edx, dword ptr [ebp - 018h]
push 3
pop esi
loc_79d491:
cmp eax, dword ptr [edx]
jne short loc_79d499
and dword ptr [ebp - 8], 0
loc_79d499:
add edx, 4
dec esi
jne short loc_79d491
jmp near ptr loc_79d560
loc_79d4a4:
and eax, 0FF000000h
cmp eax, 030000000h
je near ptr loc_79d560
mov eax, dword ptr [ebx + 4]
xor edx, edx
div esi
and dword ptr [ebp - 4], 0
mov dword ptr [ebp - 01Ch], eax
lea eax, [esi - 1]
test eax, eax
mov dword ptr [ebp - 028h], eax
jbe near ptr loc_79d551
jmp short loc_79d4d5
loc_79d4d2:
mov ecx, dword ptr [ebp - 0Ch]
loc_79d4d5:
and dword ptr [ebp - 024h], 0
cmp dword ptr [ebp - 01Ch], 0
jbe short loc_79d551
mov edx, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 4]
mov eax, esi
lea edi, [edx + edi*4]
shl eax, 2
lea edx, [eax + edx*1 - 4]
mov dword ptr [ebp - 014h], edx
mov edx, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 010h], edi
mov dword ptr [ebp - 020h], edx
jmp short loc_79d502
loc_79d4ff:
mov ecx, dword ptr [ebp - 0Ch]
loc_79d502:
mov edx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 014h]
mov edi, dword ptr [ebp - 014h]
mov edx, dword ptr [edx]
mov edi, dword ptr [edi]
mov edx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ecx + edi*4]
mov edi, dword ptr [edx + 0Ch]
cmp edi, dword ptr [ecx + 0Ch]
jne short loc_79d52b
mov edi, dword ptr [edx]
cmp edi, dword ptr [ecx]
jne short loc_79d52b
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [ecx + 8]
je short loc_79d532
loc_79d52b:
mov dword ptr [ebp - 024h], 1
loc_79d532:
add dword ptr [ebp - 010h], eax
add dword ptr [ebp - 014h], eax
dec dword ptr [ebp - 020h]
jne short loc_79d4ff
cmp dword ptr [ebp - 024h], 0
je short loc_79d54e
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 028h]
jb short loc_79d4d2
loc_79d54e:
mov ecx, dword ptr [ebp - 0Ch]
loc_79d551:
mov eax, dword ptr [ebp - 028h]
cmp dword ptr [ebp - 4], eax
jne short loc_79d560
mov dword ptr [ebp - 8], 1
loc_79d560:
cmp dword ptr [ebp - 8], 0
je short loc_79d584
loc_79d566:
mov eax, dword ptr [ecx + 030h]
and eax, 0FFh
push eax
mov eax, dword ptr [ecx + 098h]
push offset aClipMustBeFrom
push 011C0h
push dword ptr [eax + 034h]
jmp short loc_79d5fe
loc_79d584:
cmp dword ptr [ebx], 010000004h
jne short loc_79d5cb
mov edi, dword ptr [ebp - 018h]
xor edx, edx
inc edx
mov dword ptr [ebp - 028h], 4
loc_79d599:
mov esi, dword ptr [edi]
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [eax + esi*4]
mov esi, dword ptr [eax + 038h]
cmp esi, dword ptr [eax + 03Ch]
jne short loc_79d5b1
cmp esi, dword ptr [ecx + 094h]
je short loc_79d5b3
loc_79d5b1:
xor edx, edx
loc_79d5b3:
add edi, 4
dec dword ptr [ebp - 028h]
jne short loc_79d599
test edx, edx
mov esi, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 018h]
movsd
movsd
movsd
je short loc_79d5cb
and dword ptr [ebx], 0
loc_79d5cb:
mov eax, dword ptr [ecx + 098h]
mov dword ptr [eax + 4], 3
mov eax, dword ptr [ecx + 098h]
mov dword ptr [eax], 034000003h
xor eax, eax
jmp short loc_79d624
loc_79d5e8:
mov eax, dword ptr [ecx + 030h]
and eax, 0FFh
push eax
push offset aClipMustBeFrom
push 011C0h
push dword ptr [esi + 034h]
loc_79d5fe:
push ecx
call near ptr sub_7899a1
add esp, 014h
jmp short loc_79d61f
loc_79d609:
push offset aInternalErrorM
push 012D4h
push dword ptr [esi + 034h]
push ecx
call near ptr sub_7899a1
add esp, 010h
loc_79d61f:
mov eax, 080004005h
loc_79d624:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
