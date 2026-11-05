.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateSrgbC:byte
extern aIgnoringInco_0:byte
extern aIgnoringIncorr:byte
extern aIncorrectSrgbC:byte
extern aInvalidSrgbAft:byte
extern aMissingIhdrB_4:byte
extern aOutOfPlaceSrgb:byte
extern aUnknownSrgbInt:byte
extern sub_7d2220:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1bf0:near
public sub_7e38a0
public loc_7e38c5
public loc_7e38c8
public loc_7e38f1
public loc_7e391a
public loc_7e3937
public loc_7e394d
public loc_7e3975
public loc_7e399e
public loc_7e39bb
public loc_7e39db
public loc_7e39e0
public loc_7e39e2
public loc_7e3a49
public loc_7e3a5d
public loc_7e3a91
public loc_7e3aba
public loc_7e3ad7
public loc_7e3af9
public loc_7e3b01
public loc_7e3b03
public loc_7e3b41
public loc_7e3b68
public loc_7e3b7a
public loc_7e3b86
public loc_7e3b9c
public loc_7e3bb2
public loc_7e3bd7
public loc_7e3bf1
public loc_7e3bff
public loc_7e3cc9
public loc_7e3cd7
public loc_7e3ce2
.text segment byte public use32 'CODE'
sub_7e38a0:
sub esp, 8
push ebx
push ebp
mov ebx, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne near ptr loc_7e394d
push offset aMissingIhdrB_4
push esi
call near ptr sub_7d34f0
loc_7e38c5:
add esp, 8
loc_7e38c8:
mov edi, dword ptr [esp + 024h]
cmp edi, 1
je near ptr loc_7e3b41
push offset aIncorrectSrgbC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 024h], eax
jbe short loc_7e391a
loc_7e38f1:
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
ja short loc_7e38f1
loc_7e391a:
test edi, edi
je short loc_7e3937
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
loc_7e3937:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e3ce2
jmp near ptr loc_7e3b68
loc_7e394d:
test al, 4
je near ptr loc_7e3a49
push offset aInvalidSrgbAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe short loc_7e399e
loc_7e3975:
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
mov eax, dword ptr [esp + 038h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e3975
loc_7e399e:
test edi, edi
je short loc_7e39bb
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
loc_7e39bb:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e39db
and eax, 0300h
cmp eax, 0300h
jne short loc_7e39e2
jmp short loc_7e39e0
loc_7e39db:
test ah, 8
je short loc_7e39e2
loc_7e39e0:
xor edi, edi
loc_7e39e2:
lea ecx, [esp + 010h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e3ce2
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 011h]
mov ecx, dword ptr [esp + 012h]
and edx, 0FFh
shl edx, 8
and eax, 0FFh
mov edi, dword ptr [esi + 0110h]
add edx, eax
mov eax, dword ptr [esp + 013h]
shl edx, 8
and ecx, 0FFh
and eax, 0FFh
add edx, ecx
shl edx, 8
add edx, eax
xor eax, eax
cmp edx, edi
setne al
test eax, eax
je near ptr loc_7e3ce2
jmp near ptr loc_7e3b68
loc_7e3a49:
test al, 2
je short loc_7e3a5d
push offset aOutOfPlaceSrgb
push esi
call near ptr sub_7d3510
jmp near ptr loc_7e38c5
loc_7e3a5d:
test ebx, ebx
je near ptr loc_7e38c8
mov eax, dword ptr [ebx + 8]
test ah, 8
je near ptr loc_7e38c8
push offset aDuplicateSrgbC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe short loc_7e3aba
loc_7e3a91:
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
mov eax, dword ptr [esp + 038h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e3a91
loc_7e3aba:
test edi, edi
je short loc_7e3ad7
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
loc_7e3ad7:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je short loc_7e3af9
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e3b03
jmp short loc_7e3b01
loc_7e3af9:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e3b03
loc_7e3b01:
xor edi, edi
loc_7e3b03:
lea edx, [esp + 024h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e3ce2
lea eax, [esp + 024h]
push eax
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
test eax, eax
je near ptr loc_7e3ce2
jmp short loc_7e3b68
loc_7e3b41:
lea edx, [esp + 01Ch]
push 1
push edx
push esi
call near ptr sub_7da850
lea eax, [esp + 028h]
push 1
push eax
push esi
call near ptr sub_7d2e30
push esi
call near ptr sub_7e1bf0
add esp, 01Ch
test eax, eax
je short loc_7e3bb2
loc_7e3b68:
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e3b7a
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e3b86
loc_7e3b7a:
test al, al
jne short loc_7e3b9c
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e3b9c
loc_7e3b86:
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
loc_7e3b9c:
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
loc_7e3bb2:
mov edi, dword ptr [esp + 01Ch]
and edi, 0FFh
cmp edi, 4
jl short loc_7e3bd7
push offset aUnknownSrgbInt
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e3bd7:
test byte ptr [ebx + 8], 1
je short loc_7e3bff
mov eax, dword ptr [ebx + 0FCh]
cmp eax, 0AFC8h
jl short loc_7e3bf1
cmp eax, 0B3B0h
jle short loc_7e3bff
loc_7e3bf1:
push offset aIgnoringIncorr
push esi
call near ptr sub_7d3510
add esp, 8
loc_7e3bff:
test byte ptr [ebx + 8], 4
je near ptr loc_7e3cd7
mov eax, dword ptr [ebx + 0100h]
sub eax, 07A26h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg near ptr loc_7e3cc9
mov eax, dword ptr [ebx + 0104h]
sub eax, 08084h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg near ptr loc_7e3cc9
mov eax, dword ptr [ebx + 0108h]
sub eax, 0FA00h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e3cc9
mov eax, dword ptr [ebx + 010Ch]
sub eax, 080E8h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e3cc9
mov eax, dword ptr [ebx + 0110h]
sub eax, 07530h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e3cc9
mov eax, dword ptr [ebx + 0114h]
sub eax, 0EA60h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e3cc9
mov eax, dword ptr [ebx + 0118h]
sub eax, 03A98h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e3cc9
mov eax, dword ptr [ebx + 011Ch]
sub eax, 01770h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jle short loc_7e3cd7
loc_7e3cc9:
push offset aIgnoringInco_0
push esi
call near ptr sub_7d3510
add esp, 8
loc_7e3cd7:
push edi
push ebx
push esi
call near ptr sub_7d2220
add esp, 0Ch
loc_7e3ce2:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
