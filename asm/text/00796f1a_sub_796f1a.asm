.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aCannotConvertF:byte
extern aConstructorsOn:byte
extern aIncorrectNumbe:byte
extern sub_783021:near
extern sub_7921dc:near
extern sub_7925f1:near
extern sub_79270f:near
extern sub_79279c:near
extern sub_79280e:near
extern sub_793067:near
extern sub_7931f4:near
extern sub_793eb2:near
extern sub_7941e0:near
extern sub_79665b:near
public sub_796f1a
public loc_796f53
public loc_796f85
public loc_796f95
public loc_796fb0
public loc_796fd0
public loc_796ff9
public loc_797016
public loc_79701d
public loc_797048
public loc_797066
public loc_797078
public loc_797083
public loc_7970b6
public loc_7970b9
public loc_7970bd
public loc_7970d0
public loc_7970dd
public loc_7970f5
public loc_7970fd
public loc_797101
public loc_79711b
public loc_79711e
public loc_797149
public loc_797152
public loc_79715f
.text segment byte public use32 'CODE'
sub_796f1a:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
xor ebx, ebx
cmp edi, ebx
mov esi, ecx
mov dword ptr [ebp - 4], esi
mov dword ptr [ebp - 0Ch], ebx
je short loc_796f53
cmp dword ptr [edi + 4], 2
jne short loc_796f53
push ebx
lea eax, [ebp - 0Ch]
push eax
push 1
push dword ptr [esi + 0Ch]
add edi, 010h
push ebx
push ebx
push edi
push ebx
call near ptr sub_79665b
mov edi, dword ptr [ebp - 0Ch]
loc_796f53:
cmp dword ptr [ebp + 010h], ebx
lea eax, [esi + 020h]
mov dword ptr [ebp + 8], eax
je short loc_796fb0
cmp edi, ebx
je short loc_796f95
cmp dword ptr [edi + 4], 8
jne short loc_796f95
push edi
mov ecx, esi
call near ptr sub_79279c
test eax, eax
je short loc_796f95
mov ebx, dword ptr [ebp + 0Ch]
test ebx, ebx
je short loc_796f85
cmp dword ptr [ebx + 4], 1
jne near ptr loc_7970fd
loc_796f85:
push edi
mov ecx, esi
call near ptr sub_79270f
mov dword ptr [ebp + 0Ch], eax
jmp near ptr loc_79701d
loc_796f95:
push offset aConstructorsOn
push 0BDDh
push dword ptr [ebp + 8]
push esi
call near ptr sub_7921dc
add esp, 010h
jmp near ptr loc_7970fd
loc_796fb0:
mov dword ptr [ebp - 8], ebx
mov ebx, dword ptr [ebp + 0Ch]
test ebx, ebx
je short loc_796fd0
cmp dword ptr [ebx + 4], 0Ch
jne near ptr loc_7970fd
mov eax, dword ptr [ebx + 010h]
mov dword ptr [ebp - 8], eax
lea eax, [ebx + 030h]
mov dword ptr [ebp + 8], eax
loc_796fd0:
push dword ptr [ebp + 014h]
mov ecx, esi
push dword ptr [ebp - 8]
push edi
call near ptr sub_793eb2
test eax, eax
mov ecx, esi
jne short loc_796ff9
push dword ptr [ebp + 014h]
push dword ptr [ebp - 8]
push edi
push eax
push dword ptr [ebp + 8]
call near ptr sub_7941e0
jmp near ptr loc_7970fd
loc_796ff9:
push edi
call near ptr sub_79270f
test eax, eax
jne short loc_797016
push dword ptr [ebp - 8]
mov ecx, esi
call near ptr sub_79270f
test eax, eax
jne short loc_797016
and dword ptr [ebp + 0Ch], eax
jmp short loc_79701d
loc_797016:
mov dword ptr [ebp + 0Ch], 1
loc_79701d:
push ebx
mov ecx, esi
call near ptr sub_793067
or dword ptr [ebp + 0Ch], eax
push 050h
call near ptr _Znwj
xor esi, esi
cmp eax, esi
pop ecx
je short loc_797048
push dword ptr [ebp + 8]
mov ecx, eax
push 1
push esi
push esi
push esi
push esi
call near ptr sub_783021
mov esi, eax
loc_797048:
test esi, esi
je near ptr loc_7970fd
test edi, edi
je short loc_797066
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 010h], eax
je near ptr loc_7970f5
loc_797066:
test ebx, ebx
je short loc_797078
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 020h], eax
je short loc_7970f5
loc_797078:
cmp dword ptr [ebp + 010h], 0
je short loc_7970bd
mov edi, dword ptr [esi + 020h]
jmp short loc_7970b9
loc_797083:
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_7970b6
cmp dword ptr [eax + 4], 0Ch
jne short loc_7970b6
push dword ptr [eax + 010h]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_79279c
test eax, eax
je short loc_7970dd
cmp dword ptr [ebp + 0Ch], 0
jne short loc_7970b6
mov eax, dword ptr [edi + 8]
push dword ptr [eax + 010h]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_79270f
mov dword ptr [ebp + 0Ch], eax
loc_7970b6:
mov edi, dword ptr [edi + 0Ch]
loc_7970b9:
test edi, edi
jne short loc_797083
loc_7970bd:
cmp dword ptr [ebp + 0Ch], 0
je short loc_7970d0
mov ecx, dword ptr [ebp - 4]
push 1
push dword ptr [esi + 010h]
call near ptr sub_7925f1
loc_7970d0:
cmp dword ptr [ebp + 010h], 0
je short loc_797149
mov edi, dword ptr [esi + 020h]
xor ebx, ebx
jmp short loc_79711e
loc_7970dd:
push offset aCannotConvertF
push 0BC9h
push dword ptr [ebp + 8]
push dword ptr [ebp - 4]
call near ptr sub_7921dc
add esp, 010h
loc_7970f5:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_7970fd:
xor esi, esi
jmp short loc_797152
loc_797101:
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_79711b
cmp dword ptr [eax + 4], 0Ch
jne short loc_79711b
push dword ptr [eax + 010h]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_79280e
add ebx, eax
loc_79711b:
mov edi, dword ptr [edi + 0Ch]
loc_79711e:
test edi, edi
jne short loc_797101
push dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_79280e
cmp ebx, eax
je short loc_797149
push offset aIncorrectNumbe
push 0BC6h
push dword ptr [ebp + 8]
push dword ptr [ebp - 4]
call near ptr sub_7921dc
add esp, 010h
loc_797149:
mov ecx, dword ptr [ebp - 4]
push esi
call near ptr sub_7931f4
loc_797152:
mov ecx, dword ptr [ebp - 0Ch]
test ecx, ecx
je short loc_79715f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79715f:
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 010h
.text ends
end
