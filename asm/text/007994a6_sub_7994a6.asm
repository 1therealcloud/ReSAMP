.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aLValueSpecifie:byte
extern aObjectAssignme:byte
extern aScalarVectorOr:byte
extern aTypeMismatch:byte
extern sub_783021:near
extern sub_7921dc:near
extern sub_7925f1:near
extern sub_79270f:near
extern sub_79279c:near
extern sub_792897:near
extern sub_793067:near
extern sub_7930de:near
extern sub_7931f4:near
extern sub_793eb2:near
extern sub_7941e0:near
extern sub_794287:near
extern sub_796f1a:near
extern sub_798d2f:near
public sub_7994a6
public loc_7994cc
public loc_7994d9
public loc_7994e0
public loc_7994e3
public loc_7994e8
public loc_7994f1
public loc_7994f7
public loc_79951e
public loc_799520
public loc_79952b
public loc_799541
public loc_799581
public loc_7995a1
public loc_7995a8
public loc_7995ac
public loc_7995b0
public loc_7995b4
public loc_7995b8
public loc_7995ba
public loc_7995bc
public loc_7995bf
public loc_7995c2
public loc_7995df
public loc_7995f1
public loc_7995f4
public loc_79962b
public loc_799640
public loc_799654
public loc_79968b
public loc_7996a8
public loc_7996ab
public loc_7996bb
public loc_799756
public loc_799773
public loc_799782
public loc_79978d
public loc_7997a6
public loc_7997b4
public loc_7997cf
public loc_7997f8
public loc_79980e
public loc_799811
public loc_799853
public loc_799856
public loc_799894
public loc_799897
public loc_7998a1
public loc_7998cf
public loc_7998d9
public loc_7998dd
public loc_7998e5
public loc_7998ef
public loc_799908
public loc_799923
public loc_799925
public loc_799926
.text segment byte public use32 'CODE'
sub_7994a6:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
mov ebx, dword ptr [ebp + 0Ch]
push esi
xor esi, esi
cmp ebx, esi
mov dword ptr [ebp - 014h], ecx
mov dword ptr [ebp - 4], esi
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 8], esi
mov dword ptr [ebp - 0Ch], esi
je short loc_7994cc
cmp dword ptr [ebx + 4], 0Ch
jne short loc_7994d9
loc_7994cc:
mov eax, dword ptr [ebp + 010h]
cmp eax, esi
je short loc_7994e8
cmp dword ptr [eax + 4], 0Ch
je short loc_7994e0
loc_7994d9:
xor eax, eax
jmp near ptr loc_799926
loc_7994e0:
add eax, 030h
loc_7994e3:
mov dword ptr [ebp + 0Ch], eax
jmp short loc_7994f7
loc_7994e8:
cmp ebx, esi
je short loc_7994f1
lea eax, [ebx + 030h]
jmp short loc_7994e3
loc_7994f1:
add ecx, 020h
mov dword ptr [ebp + 0Ch], ecx
loc_7994f7:
push edi
push 050h
call near ptr _Znwj
cmp eax, esi
mov edi, dword ptr [ebp + 8]
pop ecx
je short loc_79951e
push dword ptr [ebp + 0Ch]
xor ecx, ecx
push dword ptr [ebp + 014h]
push ecx
push ecx
push edi
push ecx
mov ecx, eax
call near ptr sub_783021
mov esi, eax
jmp short loc_799520
loc_79951e:
xor esi, esi
loc_799520:
test esi, esi
jne short loc_79952b
xor eax, eax
jmp near ptr loc_799925
loc_79952b:
test ebx, ebx
je short loc_799541
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 020h], eax
je near ptr loc_7998e5
loc_799541:
cmp edi, 01Ch
push 015h
pop ecx
je short loc_799581
cmp edi, 01Dh
je short loc_799581
cmp edi, 01Eh
je short loc_799581
cmp edi, 01Fh
je short loc_799581
cmp edi, 020h
je short loc_799581
cmp edi, 021h
je short loc_799581
cmp edi, 022h
je short loc_799581
cmp dword ptr [ebp + 010h], 0
je short loc_7995df
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 024h], eax
jne short loc_7995df
jmp near ptr loc_7998e5
loc_799581:
mov eax, edi
sub eax, 01Ch
je short loc_7995b8
dec eax
je short loc_7995b4
dec eax
je short loc_7995b0
dec eax
je short loc_7995ac
dec eax
je short loc_7995a8
dec eax
je short loc_7995a1
dec eax
jne short loc_7995bf
xor edi, edi
inc edi
push 3
jmp short loc_7995bc
loc_7995a1:
xor edi, edi
inc edi
push 2
jmp short loc_7995bc
loc_7995a8:
push 0Bh
jmp short loc_7995ba
loc_7995ac:
push 0Ah
jmp short loc_7995ba
loc_7995b0:
push 9
jmp short loc_7995ba
loc_7995b4:
push 8
jmp short loc_7995ba
loc_7995b8:
push 7
loc_7995ba:
mov edi, ecx
loc_7995bc:
pop eax
jmp short loc_7995c2
loc_7995bf:
mov eax, dword ptr [ebp + 010h]
loc_7995c2:
mov ecx, dword ptr [ebp - 014h]
push 0
push dword ptr [ebp + 010h]
push ebx
push eax
call near ptr sub_7994a6
test eax, eax
mov dword ptr [esi + 024h], eax
je near ptr loc_7998e5
mov dword ptr [esi + 01Ch], edi
loc_7995df:
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_7995f1
mov eax, dword ptr [eax + 010h]
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 010h], eax
jmp short loc_7995f4
loc_7995f1:
mov eax, dword ptr [ebp - 4]
loc_7995f4:
test edi, edi
je short loc_799640
cmp edi, 1
je short loc_799640
cmp edi, 014h
je short loc_799640
cmp edi, 015h
je short loc_799640
cmp edi, 010h
je short loc_799640
cmp edi, 011h
je short loc_799640
test eax, eax
je short loc_79962b
mov eax, dword ptr [ebp - 4]
cmp dword ptr [eax + 4], 8
jne short loc_79962b
mov ecx, dword ptr [ebp - 014h]
push eax
call near ptr sub_79279c
test eax, eax
jne short loc_799640
loc_79962b:
push offset aScalarVectorOr
push 0BCEh
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 014h]
jmp near ptr loc_7998dd
loc_799640:
cmp edi, 2
je short loc_799654
cmp edi, 3
je short loc_799654
cmp edi, 014h
je short loc_799654
cmp edi, 015h
jne short loc_7996a8
loc_799654:
mov ebx, dword ptr [ebp - 014h]
push dword ptr [ebp - 4]
mov ecx, ebx
call near ptr sub_79270f
test eax, eax
jne near ptr loc_7998cf
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_793067
test eax, eax
jne near ptr loc_7998cf
mov eax, dword ptr [ebx + 0Ch]
mov eax, dword ptr [eax + 010h]
cmp eax, 3
je short loc_79968b
cmp eax, 4
jne short loc_7996ab
loc_79968b:
push dword ptr [ebp - 4]
mov ecx, ebx
call near ptr sub_79279c
test eax, eax
jne short loc_7996ab
push offset aObjectAssignme
push 0BF9h
jmp near ptr loc_7998d9
loc_7996a8:
mov ebx, dword ptr [ebp - 014h]
loc_7996ab:
mov eax, dword ptr [esi + 024h]
test eax, eax
je short loc_7996bb
mov eax, dword ptr [eax + 010h]
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 0Ch], eax
loc_7996bb:
cmp edi, 014h
je near ptr loc_7997cf
cmp edi, 015h
je near ptr loc_7997cf
test edi, edi
je near ptr loc_7997b4
cmp edi, 1
je near ptr loc_7997b4
cmp edi, 2
je near ptr loc_7997b4
cmp edi, 3
je near ptr loc_7997b4
cmp edi, 4
je near ptr loc_79978d
cmp edi, 5
je near ptr loc_79978d
cmp edi, 6
je near ptr loc_79978d
cmp edi, 0Ch
je short loc_799756
cmp edi, 0Dh
je short loc_799756
cmp edi, 0Eh
je short loc_799756
cmp edi, 0Fh
je short loc_799756
cmp edi, 010h
je short loc_799756
cmp edi, 011h
je short loc_799756
cmp edi, 012h
je short loc_799756
cmp edi, 013h
je short loc_799756
lea eax, [esi + 010h]
push eax
lea eax, [ebp - 0Ch]
push eax
lea eax, [ebp - 010h]
push eax
push dword ptr [ebp - 8]
mov ecx, ebx
push dword ptr [ebp - 4]
call near ptr sub_794287
test eax, eax
jge near ptr loc_799811
jmp short loc_799773
loc_799756:
lea edi, [esi + 010h]
push edi
lea eax, [ebp - 0Ch]
push eax
lea eax, [ebp - 010h]
push eax
push dword ptr [ebp - 8]
mov ecx, ebx
push dword ptr [ebp - 4]
call near ptr sub_794287
test eax, eax
jge short loc_799782
loc_799773:
push offset aTypeMismatch
push 0BCCh
jmp near ptr loc_7998d9
loc_799782:
mov eax, dword ptr [edi]
and dword ptr [eax + 014h], 0
jmp near ptr loc_799811
loc_79978d:
cmp dword ptr [ebp - 4], 0
je short loc_7997a6
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 010h], eax
je near ptr loc_7998e5
loc_7997a6:
push 1
push dword ptr [esi + 010h]
mov ecx, ebx
call near ptr sub_7925f1
jmp short loc_799811
loc_7997b4:
cmp dword ptr [ebp - 4], 0
je short loc_799811
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 010h], eax
je near ptr loc_7998e5
jmp short loc_799811
loc_7997cf:
mov edi, dword ptr [ebp - 4]
push 0
push dword ptr [ebp - 8]
mov ecx, ebx
push edi
call near ptr sub_793eb2
test eax, eax
jne short loc_7997f8
push eax
push dword ptr [ebp - 8]
mov ecx, ebx
push edi
push eax
push dword ptr [ebp + 0Ch]
call near ptr sub_7941e0
jmp near ptr loc_7998e5
loc_7997f8:
test edi, edi
je short loc_79980e
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 010h], eax
je near ptr loc_7998e5
loc_79980e:
mov dword ptr [ebp - 0Ch], edi
loc_799811:
mov edx, dword ptr [esi + 020h]
test edx, edx
je short loc_799856
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 010h]
je short loc_799856
push dword ptr [ebp - 010h]
mov ecx, ebx
push eax
call near ptr sub_792897
test eax, eax
jne short loc_799856
push eax
push eax
push edx
push dword ptr [ebp - 010h]
mov ecx, ebx
call near ptr sub_796f1a
mov edi, eax
test edi, edi
je near ptr loc_7998e5
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
je short loc_799853
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_799853:
mov dword ptr [esi + 020h], edi
loc_799856:
mov edx, dword ptr [esi + 024h]
test edx, edx
je short loc_799897
mov eax, dword ptr [ebp - 0Ch]
cmp dword ptr [ebp - 8], eax
je short loc_799897
push eax
push dword ptr [ebp - 8]
mov ecx, ebx
call near ptr sub_792897
test eax, eax
jne short loc_799897
push eax
push eax
push edx
push dword ptr [ebp - 0Ch]
mov ecx, ebx
call near ptr sub_796f1a
mov edi, eax
test edi, edi
je short loc_7998e5
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_799894
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_799894:
mov dword ptr [esi + 024h], edi
loc_799897:
cmp dword ptr [esi + 010h], 0
jne short loc_7998a1
and dword ptr [esi + 010h], 0
loc_7998a1:
push esi
mov ecx, ebx
call near ptr sub_7931f4
push esi
mov ecx, ebx
call near ptr sub_7930de
test eax, eax
je short loc_7998ef
push esi
mov ecx, ebx
call near ptr sub_798d2f
mov edi, eax
test edi, edi
je short loc_7998ef
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
mov esi, edi
jmp short loc_7998ef
loc_7998cf:
push offset aLValueSpecifie
push 0BD1h
loc_7998d9:
push dword ptr [ebp + 0Ch]
push ebx
loc_7998dd:
call near ptr sub_7921dc
add esp, 010h
loc_7998e5:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
xor esi, esi
loc_7998ef:
mov edi, dword ptr [ebp - 010h]
cmp edi, dword ptr [ebp - 4]
je short loc_799908
cmp edi, dword ptr [ebp - 8]
je short loc_799908
test edi, edi
je short loc_799908
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
loc_799908:
mov ecx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [ebp - 4]
je short loc_799923
cmp ecx, dword ptr [ebp - 8]
je short loc_799923
cmp ecx, edi
je short loc_799923
test ecx, ecx
je short loc_799923
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_799923:
mov eax, esi
loc_799925:
pop edi
loc_799926:
pop esi
pop ebx
leave
ret 010h
.text ends
end
