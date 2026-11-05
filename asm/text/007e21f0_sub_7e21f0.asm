.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicatePlteC:byte
extern aIgnoringPlteCh:byte
extern aInvalidPalette:byte
extern aInvalidPlteAft:byte
extern aMissingIhdrB_0:byte
extern aTruncatingIn_0:byte
extern aTruncatingInco:byte
extern sub_7d2130:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1bf0:near
public sub_7e21f0
public loc_7e2212
public loc_7e223d
public loc_7e2266
public loc_7e2283
public loc_7e22a3
public loc_7e22a8
public loc_7e22aa
public loc_7e2309
public loc_7e2312
public loc_7e231b
public loc_7e2356
public loc_7e237f
public loc_7e239c
public loc_7e23be
public loc_7e23c6
public loc_7e23c8
public loc_7e2401
public loc_7e2423
public loc_7e2448
public loc_7e2471
public loc_7e248e
public loc_7e2497
public loc_7e24b1
public loc_7e24bd
public loc_7e24d6
public loc_7e24ef
public loc_7e24f7
public loc_7e2511
public loc_7e2548
public loc_7e2567
public loc_7e2573
public loc_7e2580
public loc_7e258b
public loc_7e258e
public loc_7e25d7
public loc_7e25ef
.text segment byte public use32 'CODE'
sub_7e21f0:
sub esp, 0308h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0318h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne short loc_7e2212
push offset aMissingIhdrB_0
jmp near ptr loc_7e2312
loc_7e2212:
test al, 4
je near ptr loc_7e2309
push offset aInvalidPlteAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 032Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe short loc_7e2266
loc_7e223d:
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
mov eax, dword ptr [esp + 028h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e223d
loc_7e2266:
test edi, edi
je short loc_7e2283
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
loc_7e2283:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e22a3
and eax, 0300h
cmp eax, 0300h
jne short loc_7e22aa
jmp short loc_7e22a8
loc_7e22a3:
test ah, 8
je short loc_7e22aa
loc_7e22a8:
xor edi, edi
loc_7e22aa:
lea ecx, [esp + 010h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e25ef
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
jmp near ptr loc_7e2497
loc_7e2309:
test al, 2
je short loc_7e231b
push offset aDuplicatePlteC
loc_7e2312:
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e231b:
mov ecx, dword ptr [esi + 068h]
or ecx, 2
mov dword ptr [esi + 068h], ecx
mov cl, byte ptr [esi + 0126h]
test cl, 2
jne near ptr loc_7e2401
push offset aIgnoringPlteCh
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 032Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe short loc_7e237f
loc_7e2356:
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
mov eax, dword ptr [esp + 028h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2356
loc_7e237f:
test edi, edi
je short loc_7e239c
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
loc_7e239c:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je short loc_7e23be
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e23c8
jmp short loc_7e23c6
loc_7e23be:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e23c8
loc_7e23c6:
xor edi, edi
loc_7e23c8:
lea edx, [esp + 010h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e25ef
lea eax, [esp + 010h]
push eax
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
jmp near ptr loc_7e2497
loc_7e2401:
mov edi, dword ptr [esp + 0324h]
cmp edi, 0300h
ja short loc_7e2423
mov eax, edi
xor edx, edx
mov ebx, 3
div ebx
test edx, edx
je near ptr loc_7e24f7
loc_7e2423:
push offset aInvalidPalette
cmp cl, 3
push esi
je near ptr loc_7e24ef
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe short loc_7e2471
loc_7e2448:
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
mov eax, dword ptr [esp + 028h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2448
loc_7e2471:
test edi, edi
je short loc_7e248e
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
loc_7e248e:
push esi
call near ptr sub_7e1bf0
add esp, 4
loc_7e2497:
test eax, eax
je near ptr loc_7e25ef
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e24b1
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e24bd
loc_7e24b1:
test al, al
jne short loc_7e24d6
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e24d6
loc_7e24bd:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 0308h
ret
loc_7e24d6:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 0308h
ret
loc_7e24ef:
call near ptr sub_7d34f0
add esp, 8
loc_7e24f7:
mov eax, 055555556h
imul edi
mov eax, edx
shr eax, 01Fh
add edx, eax
mov ebx, edx
test ebx, ebx
jle short loc_7e2548
lea edi, [esp + 01Ah]
mov ebp, ebx
loc_7e2511:
lea ecx, [esp + 010h]
push 3
push ecx
push esi
call near ptr sub_7da850
lea edx, [esp + 01Ch]
push 3
push edx
push esi
call near ptr sub_7d2e30
mov al, byte ptr [esp + 028h]
mov cl, byte ptr [esp + 029h]
mov dl, byte ptr [esp + 02Ah]
mov byte ptr [edi - 2], al
mov byte ptr [edi - 1], cl
mov byte ptr [edi], dl
add esp, 018h
add edi, 3
dec ebp
jne short loc_7e2511
loc_7e2548:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je short loc_7e258e
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e2567
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e2573
loc_7e2567:
test al, al
jne short loc_7e2580
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e2580
loc_7e2573:
push offset aCrcError
push esi
call near ptr sub_7d3620
jmp short loc_7e258b
loc_7e2580:
push offset aCrcError
push esi
call near ptr sub_7d3550
loc_7e258b:
add esp, 8
loc_7e258e:
mov edi, dword ptr [esp + 0320h]
lea eax, [esp + 018h]
push ebx
push eax
push edi
push esi
call near ptr sub_7d2130
mov al, byte ptr [esi + 0126h]
add esp, 010h
cmp al, 3
jne short loc_7e25ef
test edi, edi
je short loc_7e25ef
test byte ptr [edi + 8], 010h
je short loc_7e25ef
cmp word ptr [esi + 011Ah], bx
jbe short loc_7e25d7
push offset aTruncatingInco
push esi
call near ptr sub_7d3510
add esp, 8
mov word ptr [esi + 011Ah], bx
loc_7e25d7:
cmp word ptr [edi + 016h], bx
jbe short loc_7e25ef
push offset aTruncatingIn_0
push esi
call near ptr sub_7d3510
mov word ptr [edi + 016h], bx
add esp, 8
loc_7e25ef:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0308h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
