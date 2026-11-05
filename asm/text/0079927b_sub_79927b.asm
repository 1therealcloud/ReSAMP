.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aArrayExpected:byte
extern aArrayIndexOutO:byte
extern aScalarExpected:byte
extern sub_781f55:near
extern sub_78283c:near
extern sub_783021:near
extern sub_783256:near
extern sub_7921dc:near
extern sub_79277d:near
extern sub_79280e:near
extern sub_7930de:near
extern sub_7931f4:near
extern sub_798e60:near
public sub_79927b
public loc_7992d7
public loc_7992d9
public loc_799314
public loc_79931c
public loc_799353
public loc_799355
public loc_799365
public loc_7993a1
public loc_7993a3
public loc_7993b1
public loc_7993cf
public loc_799425
public loc_799451
public loc_799453
public loc_799463
public loc_799470
public loc_79947d
public loc_799487
public loc_799495
public loc_79949d
public loc_79949f
.text segment byte public use32 'CODE'
sub_79927b:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 8]
push ebx
push esi
xor esi, esi
cmp eax, esi
push edi
mov dword ptr [ebp - 4], ecx
je near ptr loc_79949d
cmp dword ptr [eax + 4], 0Ch
jne near ptr loc_79949d
mov ebx, dword ptr [ebp + 0Ch]
cmp ebx, esi
je near ptr loc_79949d
cmp dword ptr [ebx + 4], 0Ch
jne near ptr loc_79949d
lea edi, [ebx + 030h]
push 050h
mov dword ptr [ebp + 0Ch], edi
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_7992d7
push edi
push 1
push esi
push esi
push 016h
push esi
mov ecx, eax
call near ptr sub_783021
mov edi, eax
jmp short loc_7992d9
loc_7992d7:
xor edi, edi
loc_7992d9:
cmp edi, esi
je near ptr loc_79949d
mov eax, dword ptr [ebp + 8]
mov esi, dword ptr [eax + 010h]
test esi, esi
mov eax, dword ptr [ebx + 010h]
mov dword ptr [ebp - 8], eax
je near ptr loc_79947d
mov eax, dword ptr [esi + 4]
cmp eax, 7
jne short loc_79931c
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_799314
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [edi + 010h], eax
je near ptr loc_799495
loc_799314:
mov esi, dword ptr [esi + 014h]
jmp near ptr loc_7993b1
loc_79931c:
cmp eax, 8
jne near ptr loc_79947d
cmp dword ptr [esi + 010h], 1
jne short loc_799365
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_799353
mov ecx, dword ptr [esi + 020h]
and ecx, 0200h
push ecx
push 1
push 1
push dword ptr [esi + 014h]
mov ecx, eax
push 0
call near ptr sub_78283c
jmp short loc_799355
loc_799353:
xor eax, eax
loc_799355:
test eax, eax
mov dword ptr [edi + 010h], eax
je near ptr loc_799495
mov esi, dword ptr [esi + 01Ch]
jmp short loc_7993b1
loc_799365:
cmp eax, 8
jne near ptr loc_79947d
cmp dword ptr [esi + 010h], 2
jne near ptr loc_79947d
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7993a1
mov ecx, dword ptr [esi + 020h]
and ecx, 0200h
push ecx
push dword ptr [esi + 01Ch]
mov ecx, eax
push 1
push dword ptr [esi + 014h]
push 1
call near ptr sub_78283c
jmp short loc_7993a3
loc_7993a1:
xor eax, eax
loc_7993a3:
test eax, eax
mov dword ptr [edi + 010h], eax
je near ptr loc_799495
mov esi, dword ptr [esi + 018h]
loc_7993b1:
push dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_79277d
test eax, eax
jne short loc_7993cf
push offset aScalarExpected
push 0BEBh
jmp near ptr loc_799487
loc_7993cf:
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [edi + 020h], eax
je near ptr loc_799495
mov ecx, dword ptr [ebp - 4]
push ebx
call near ptr sub_7930de
test eax, eax
je short loc_799463
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp + 8]
push eax
push ebx
call near ptr sub_798e60
test eax, eax
jl near ptr loc_799495
cmp dword ptr [ebp + 8], esi
jb short loc_799425
push offset aArrayIndexOutO
push 0BD6h
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 4]
call near ptr sub_7921dc
add esp, 010h
and dword ptr [ebp + 8], 0
loc_799425:
push dword ptr [edi + 010h]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_79280e
push 040h
mov esi, eax
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_799451
imul esi, dword ptr [ebp + 8]
push dword ptr [ebp + 0Ch]
mov ecx, eax
push esi
push 2
call near ptr sub_783256
jmp short loc_799453
loc_799451:
xor eax, eax
loc_799453:
test eax, eax
mov dword ptr [edi + 024h], eax
je short loc_799495
mov dword ptr [edi + 01Ch], 017h
jmp short loc_799470
loc_799463:
push ebx
call near ptr sub_781f55
test eax, eax
mov dword ptr [edi + 024h], eax
je short loc_799495
loc_799470:
mov ecx, dword ptr [ebp - 4]
push edi
call near ptr sub_7931f4
mov eax, edi
jmp short loc_79949f
loc_79947d:
push offset aArrayExpected
push 0BCDh
loc_799487:
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 4]
call near ptr sub_7921dc
add esp, 010h
loc_799495:
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
loc_79949d:
xor eax, eax
loc_79949f:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
