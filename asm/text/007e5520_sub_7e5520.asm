.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicatePcalC:byte
extern aInvalidPcalAft:byte
extern aInvalidPcalDat:byte
extern aInvalidPcalPar:byte
extern aMissingIhdr_12:byte
extern aUnrecognizedEq:byte
extern sub_7d1f60:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7debd0:near
extern sub_7dec70:near
extern sub_7e19f0:near
public sub_7e5520
public loc_7e5540
public loc_7e5592
public loc_7e55ba
public loc_7e55e3
public loc_7e5600
public loc_7e5620
public loc_7e5625
public loc_7e5627
public loc_7e5686
public loc_7e56be
public loc_7e56e7
public loc_7e5704
public loc_7e5726
public loc_7e572e
public loc_7e5730
public loc_7e5764
public loc_7e577e
public loc_7e578a
public loc_7e57a0
public loc_7e57b6
public loc_7e57bb
public loc_7e57bd
public loc_7e5803
public loc_7e580f
public loc_7e582f
public loc_7e584f
public loc_7e5861
public loc_7e5869
public loc_7e587a
public loc_7e58e2
public loc_7e58ee
public loc_7e58fa
public loc_7e5904
public loc_7e5909
public loc_7e5921
public loc_7e5938
public loc_7e5940
public loc_7e5948
public loc_7e5974
public loc_7e597d
public loc_7e598b
public loc_7e599a
public loc_7e59d3
public loc_7e59db
.text segment byte public use32 'CODE'
sub_7e5520:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne short loc_7e5592
push offset aMissingIhdr_12
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e5540:
mov ebx, dword ptr [esp + 030h]
lea edx, [ebx + 1]
push edx
push esi
call near ptr sub_7debd0
mov edi, eax
push ebx
push edi
push esi
mov dword ptr [esp + 028h], edi
call near ptr sub_7da850
push ebx
push edi
push esi
call near ptr sub_7d2e30
mov al, byte ptr [esi + 011Ch]
add esp, 020h
test al, 020h
mov eax, dword ptr [esi + 06Ch]
mov ebp, 1
je near ptr loc_7e57b6
and eax, 0300h
cmp eax, 0300h
jne near ptr loc_7e57bd
jmp near ptr loc_7e57bb
loc_7e5592:
test al, 4
je near ptr loc_7e5686
push offset aInvalidPcalAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 038h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 02Ch], eax
jbe short loc_7e55e3
loc_7e55ba:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 044h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e55ba
loc_7e55e3:
test edi, edi
je short loc_7e5600
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e5600:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e5620
and eax, 0300h
cmp eax, 0300h
jne short loc_7e5627
jmp short loc_7e5625
loc_7e5620:
test ah, 8
je short loc_7e5627
loc_7e5625:
xor edi, edi
loc_7e5627:
lea ecx, [esp + 01Ch]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e59d3
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Dh]
mov ecx, dword ptr [esp + 01Eh]
and edx, 0FFh
shl edx, 8
and eax, 0FFh
mov edi, dword ptr [esi + 0110h]
add edx, eax
mov eax, dword ptr [esp + 01Fh]
shl edx, 8
and ecx, 0FFh
and eax, 0FFh
add edx, ecx
shl edx, 8
add edx, eax
xor eax, eax
cmp edx, edi
setne al
jmp near ptr loc_7e5764
loc_7e5686:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je near ptr loc_7e5540
mov ecx, dword ptr [eax + 8]
test ch, 4
je near ptr loc_7e5540
push offset aDuplicatePcalC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 038h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 02Ch], eax
jbe short loc_7e56e7
loc_7e56be:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 044h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e56be
loc_7e56e7:
test edi, edi
je short loc_7e5704
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e5704:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je short loc_7e5726
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e5730
jmp short loc_7e572e
loc_7e5726:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e5730
loc_7e572e:
xor edi, edi
loc_7e5730:
lea edx, [esp + 030h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e59d3
lea eax, [esp + 030h]
push eax
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
loc_7e5764:
test eax, eax
je near ptr loc_7e59d3
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e577e
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e578a
loc_7e577e:
test al, al
jne short loc_7e57a0
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e57a0
loc_7e578a:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_7e57a0:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_7e57b6:
test ah, 8
je short loc_7e57bd
loc_7e57bb:
xor ebp, ebp
loc_7e57bd:
lea ecx, [esp + 030h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test ebp, ebp
je short loc_7e584f
lea edx, [esp + 030h]
push edx
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
test eax, eax
je short loc_7e584f
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e5803
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e580f
loc_7e5803:
test al, al
jne short loc_7e582f
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e582f
loc_7e580f:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
push edi
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_7e582f:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
push edi
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_7e584f:
lea ecx, [edi + ebx*1]
mov eax, edi
mov dword ptr [esp + 030h], ecx
mov byte ptr [ecx], 0
mov dl, byte ptr [edi]
test dl, dl
je short loc_7e5869
loc_7e5861:
mov dl, byte ptr [eax + 1]
inc eax
test dl, dl
jne short loc_7e5861
loc_7e5869:
lea edx, [eax + 0Ch]
cmp ecx, edx
ja short loc_7e587a
push offset aInvalidPcalDat
jmp near ptr loc_7e5909
loc_7e587a:
xor ebx, ebx
xor ecx, ecx
mov bl, byte ptr [eax + 1]
mov cl, byte ptr [eax + 2]
shl ebx, 8
add ebx, ecx
xor edx, edx
mov dl, byte ptr [eax + 3]
xor ecx, ecx
mov cl, byte ptr [eax + 4]
add eax, 0Bh
shl ebx, 8
add ebx, edx
xor edx, edx
mov dl, byte ptr [eax - 6]
mov dword ptr [esp + 010h], eax
shl ebx, 8
add ebx, ecx
mov ebp, edx
xor ecx, ecx
xor edx, edx
mov cl, byte ptr [eax - 5]
mov dl, byte ptr [eax - 4]
shl ebp, 8
add ebp, ecx
xor ecx, ecx
mov cl, byte ptr [eax - 3]
shl ebp, 8
add ebp, edx
mov dl, byte ptr [eax - 1]
shl ebp, 8
add ebp, ecx
mov cl, byte ptr [eax - 2]
test cl, cl
mov byte ptr [esp + 01Ch], cl
mov byte ptr [esp + 028h], dl
jne short loc_7e58e2
cmp dl, 2
jne short loc_7e5904
jmp short loc_7e5938
loc_7e58e2:
cmp cl, 1
jne short loc_7e58ee
cmp dl, 3
jne short loc_7e5904
jmp short loc_7e5938
loc_7e58ee:
cmp cl, 2
jne short loc_7e58fa
cmp dl, 3
jne short loc_7e5904
jmp short loc_7e5938
loc_7e58fa:
cmp cl, 3
jne short loc_7e5921
cmp dl, 4
je short loc_7e5938
loc_7e5904:
push offset aInvalidPcalPar
loc_7e5909:
push esi
call near ptr sub_7d3510
push edi
push esi
call near ptr sub_7dec70
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_7e5921:
cmp cl, 4
jb short loc_7e5938
push offset aUnrecognizedEq
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esp + 018h]
add esp, 8
loc_7e5938:
mov cl, byte ptr [eax]
mov edi, eax
test cl, cl
je short loc_7e5948
loc_7e5940:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_7e5940
loc_7e5948:
mov eax, dword ptr [esp + 028h]
and eax, 0FFh
mov dword ptr [esp + 028h], eax
lea edx, [eax*4]
push edx
push esi
call near ptr sub_7debd0
mov edx, dword ptr [esp + 030h]
add esp, 8
xor ecx, ecx
mov dword ptr [esp + 018h], eax
test edx, edx
jle short loc_7e599a
loc_7e5974:
inc edi
mov dword ptr [eax + ecx*4], edi
cmp byte ptr [edi], 0
je short loc_7e598b
loc_7e597d:
cmp edi, dword ptr [esp + 030h]
ja short loc_7e59db
mov dl, byte ptr [edi + 1]
inc edi
test dl, dl
jne short loc_7e597d
loc_7e598b:
cmp edi, dword ptr [esp + 030h]
ja short loc_7e59db
mov edx, dword ptr [esp + 028h]
inc ecx
cmp ecx, edx
jl short loc_7e5974
loc_7e599a:
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esp + 014h]
push eax
and ecx, 0FFh
push edx
mov edx, dword ptr [esp + 038h]
push ecx
push ebp
push ebx
push edi
push edx
push esi
call near ptr sub_7d1f60
push edi
push esi
call near ptr sub_7dec70
mov eax, dword ptr [esp + 044h]
push eax
push esi
call near ptr sub_7dec70
add esp, 034h
loc_7e59d3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_7e59db:
push offset aInvalidPcalDat
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esp + 01Ch]
push eax
push esi
call near ptr sub_7dec70
mov ecx, dword ptr [esp + 028h]
push ecx
push esi
call near ptr sub_7dec70
add esp, 018h
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
