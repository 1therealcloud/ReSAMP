.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateGamaC:byte
extern aIgnoringGamaCh:byte
extern aIgnoringIncorr:byte
extern aIncorrectGamaC:byte
extern aInvalidGamaAft:byte
extern aMissingIhdrB_1:byte
extern aOutOfPlaceGama:byte
extern sub_7d1be0:near
extern sub_7d1c70:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1bf0:near
extern unk_858c14:byte
public sub_7e2770
public loc_7e2795
public loc_7e2798
public loc_7e27c1
public loc_7e27ea
public loc_7e2807
public loc_7e281d
public loc_7e2845
public loc_7e286e
public loc_7e288b
public loc_7e28ab
public loc_7e28b0
public loc_7e28b2
public loc_7e28f3
public loc_7e2907
public loc_7e2943
public loc_7e296c
public loc_7e2989
public loc_7e29ab
public loc_7e29b3
public loc_7e29b5
public loc_7e29f3
public loc_7e2a1a
public loc_7e2a2c
public loc_7e2a38
public loc_7e2a4e
public loc_7e2a64
public loc_7e2ab6
public loc_7e2ace
public loc_7e2ae4
public loc_7e2b0c
.text segment byte public use32 'CODE'
sub_7e2770:
sub esp, 8
push ebx
push ebp
mov ebx, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne near ptr loc_7e281d
push offset aMissingIhdrB_1
push esi
call near ptr sub_7d34f0
loc_7e2795:
add esp, 8
loc_7e2798:
mov edi, dword ptr [esp + 024h]
cmp edi, 4
je near ptr loc_7e29f3
push offset aIncorrectGamaC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 024h], eax
jbe short loc_7e27ea
loc_7e27c1:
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
mov eax, dword ptr [esp + 03Ch]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e27c1
loc_7e27ea:
test edi, edi
je short loc_7e2807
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
loc_7e2807:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e2b0c
jmp near ptr loc_7e2a1a
loc_7e281d:
test al, 4
je near ptr loc_7e28f3
push offset aInvalidGamaAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 01Ch], eax
jbe short loc_7e286e
loc_7e2845:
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
mov eax, dword ptr [esp + 034h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2845
loc_7e286e:
test edi, edi
je short loc_7e288b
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
loc_7e288b:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e28ab
and eax, 0300h
cmp eax, 0300h
jne short loc_7e28b2
jmp short loc_7e28b0
loc_7e28ab:
test ah, 8
je short loc_7e28b2
loc_7e28b0:
xor edi, edi
loc_7e28b2:
lea ecx, [esp + 024h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e2b0c
lea edx, [esp + 024h]
push edx
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
test eax, eax
je near ptr loc_7e2b0c
jmp near ptr loc_7e2a1a
loc_7e28f3:
test al, 2
je short loc_7e2907
push offset aOutOfPlaceGama
push esi
call near ptr sub_7d3510
jmp near ptr loc_7e2795
loc_7e2907:
test ebx, ebx
je near ptr loc_7e2798
mov eax, dword ptr [ebx + 8]
test al, 1
je near ptr loc_7e2798
test ah, 8
jne near ptr loc_7e2798
push offset aDuplicateGamaC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 01Ch], eax
jbe short loc_7e296c
loc_7e2943:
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
mov eax, dword ptr [esp + 034h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2943
loc_7e296c:
test edi, edi
je short loc_7e2989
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
loc_7e2989:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je short loc_7e29ab
mov edx, dword ptr [esi + 06Ch]
and edx, 0300h
cmp edx, 0300h
jne short loc_7e29b5
jmp short loc_7e29b3
loc_7e29ab:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e29b5
loc_7e29b3:
xor edi, edi
loc_7e29b5:
lea eax, [esp + 024h]
push 4
push eax
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e2b0c
lea ecx, [esp + 024h]
push ecx
call near ptr sub_7e19f0
mov edi, dword ptr [esi + 0110h]
add esp, 4
xor edx, edx
cmp eax, edi
setne dl
mov eax, edx
test eax, eax
je near ptr loc_7e2b0c
jmp short loc_7e2a1a
loc_7e29f3:
lea eax, [esp + 010h]
push 4
push eax
push esi
call near ptr sub_7da850
lea ecx, [esp + 01Ch]
push 4
push ecx
push esi
call near ptr sub_7d2e30
push esi
call near ptr sub_7e1bf0
add esp, 01Ch
test eax, eax
je short loc_7e2a64
loc_7e2a1a:
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e2a2c
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e2a38
loc_7e2a2c:
test al, al
jne short loc_7e2a4e
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e2a4e
loc_7e2a38:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e2a4e:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e2a64:
mov edi, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 011h]
mov eax, dword ptr [esp + 012h]
and edi, 0FFh
mov ecx, dword ptr [esp + 013h]
and edx, 0FFh
shl edi, 8
add edi, edx
and eax, 0FFh
shl edi, 8
add edi, eax
and ecx, 0FFh
shl edi, 8
add edi, ecx
mov dword ptr [esp + 024h], edi
jne short loc_7e2ab6
push offset aIgnoringGamaCh
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e2ab6:
mov eax, dword ptr [ebx + 8]
test ah, 8
je short loc_7e2ae4
cmp edi, 0AFC8h
jl short loc_7e2ace
cmp edi, 0B3B0h
jle short loc_7e2ae4
loc_7e2ace:
push offset aIgnoringIncorr
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e2ae4:
fild dword ptr [esp + 024h]
sub esp, 8
fmul dword ptr ds:[unk_858c14]
fst dword ptr [esi + 015Ch]
fstp qword ptr [esp]
push ebx
push esi
call near ptr sub_7d1be0
push edi
push ebx
push esi
call near ptr sub_7d1c70
add esp, 01Ch
loc_7e2b0c:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
