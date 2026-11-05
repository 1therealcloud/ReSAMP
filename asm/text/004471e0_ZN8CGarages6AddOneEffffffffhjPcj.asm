.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages10NumGaragesE:byte
extern _ZN8CGarages8aGaragesE:byte
extern strncpy:near
extern unk_96c04c:byte
extern unk_96c050:byte
extern unk_96c054:byte
extern unk_96c058:byte
extern unk_96c05c:byte
extern unk_96c060:byte
extern unk_96c064:byte
extern unk_96c068:byte
extern unk_96c06c:byte
extern unk_96c070:byte
extern unk_96c074:byte
extern unk_96c078:byte
extern unk_96c07c:byte
extern unk_96c08c:byte
extern unk_96c094:byte
extern unk_96c096:byte
extern unk_96c097:byte
public _ZN8CGarages6AddOneEffffffffhjPcj
public loc_4471f6
public loc_4471fa
public loc_44721a
public loc_447220
public loc_447224
public loc_447254
public loc_447258
public loc_447278
public loc_44727e
public loc_447284
public loc_447288
public loc_4472af
public loc_4472b3
public loc_4472d3
public loc_4472d9
public loc_4472dd
public loc_4472fd
public loc_447301
public loc_447321
public loc_447327
public loc_44732d
public loc_447331
public loc_44734c
public loc_447350
public loc_447370
public loc_447376
public loc_44737a
public loc_4473aa
public loc_4473ae
public loc_4473ce
public loc_4473d4
public loc_4473da
public loc_4473de
public loc_4473f9
public loc_4473fd
public loc_44741d
public loc_447423
public loc_447427
public loc_447447
public loc_44744b
public loc_44746b
public loc_447471
public loc_447477
public loc_44747b
public loc_4475b8
public loc_4475bb
public loc_4475c7
public loc_4475ca
public loc_4475e4
.text segment byte public use32 'CODE'
_ZN8CGarages6AddOneEffffffffhjPcj:
push ecx
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_4471f6
fld dword ptr [esp + 8]
jmp short loc_4471fa
loc_4471f6:
fld dword ptr [esp + 014h]
loc_4471fa:
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_447220
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_44721a
fld dword ptr [esp + 8]
jmp short loc_447224
loc_44721a:
fld dword ptr [esp + 014h]
jmp short loc_447224
loc_447220:
fld dword ptr [esp + 01Ch]
loc_447224:
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 01Ch]
fsub dword ptr [esp + 8]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 5
jp short loc_447284
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_447254
fld dword ptr [esp + 8]
jmp short loc_447258
loc_447254:
fld dword ptr [esp + 014h]
loc_447258:
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_44727e
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_447278
fld dword ptr [esp + 8]
jmp short loc_447288
loc_447278:
fld dword ptr [esp + 014h]
jmp short loc_447288
loc_44727e:
fld dword ptr [esp + 01Ch]
jmp short loc_447288
loc_447284:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_447288:
mov ecx, dword ptr ds:[_ZN8CGarages10NumGaragesE]
imul ecx, ecx, 0D8h
fstp dword ptr [ecx + unk_96c070]
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4472af
fld dword ptr [esp + 8]
jmp short loc_4472b3
loc_4472af:
fld dword ptr [esp + 014h]
loc_4472b3:
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_4472d9
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4472d3
fld dword ptr [esp + 8]
jmp short loc_4472dd
loc_4472d3:
fld dword ptr [esp + 014h]
jmp short loc_4472dd
loc_4472d9:
fld dword ptr [esp + 01Ch]
loc_4472dd:
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_44732d
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4472fd
fld dword ptr [esp + 8]
jmp short loc_447301
loc_4472fd:
fld dword ptr [esp + 014h]
loc_447301:
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_447327
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_447321
fld dword ptr [esp + 8]
jmp short loc_447331
loc_447321:
fld dword ptr [esp + 014h]
jmp short loc_447331
loc_447327:
fld dword ptr [esp + 01Ch]
jmp short loc_447331
loc_44732d:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_447331:
fstp dword ptr [ecx + unk_96c074]
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_44734c
fld dword ptr [esp + 0Ch]
jmp short loc_447350
loc_44734c:
fld dword ptr [esp + 018h]
loc_447350:
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_447376
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_447370
fld dword ptr [esp + 0Ch]
jmp short loc_44737a
loc_447370:
fld dword ptr [esp + 018h]
jmp short loc_44737a
loc_447376:
fld dword ptr [esp + 020h]
loc_44737a:
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 020h]
fsub dword ptr [esp + 0Ch]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 5
jp short loc_4473da
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_4473aa
fld dword ptr [esp + 0Ch]
jmp short loc_4473ae
loc_4473aa:
fld dword ptr [esp + 018h]
loc_4473ae:
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_4473d4
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_4473ce
fld dword ptr [esp + 0Ch]
jmp short loc_4473de
loc_4473ce:
fld dword ptr [esp + 018h]
jmp short loc_4473de
loc_4473d4:
fld dword ptr [esp + 020h]
jmp short loc_4473de
loc_4473da:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_4473de:
fstp dword ptr [ecx + unk_96c078]
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_4473f9
fld dword ptr [esp + 0Ch]
jmp short loc_4473fd
loc_4473f9:
fld dword ptr [esp + 018h]
loc_4473fd:
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_447423
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_44741d
fld dword ptr [esp + 0Ch]
jmp short loc_447427
loc_44741d:
fld dword ptr [esp + 018h]
jmp short loc_447427
loc_447423:
fld dword ptr [esp + 020h]
loc_447427:
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_447477
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_447447
fld dword ptr [esp + 0Ch]
jmp short loc_44744b
loc_447447:
fld dword ptr [esp + 018h]
loc_44744b:
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_447471
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_44746b
fld dword ptr [esp + 0Ch]
jmp short loc_44747b
loc_44746b:
fld dword ptr [esp + 018h]
jmp short loc_44747b
loc_447471:
fld dword ptr [esp + 020h]
jmp short loc_44747b
loc_447477:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_44747b:
fstp dword ptr [ecx + unk_96c07c]
mov eax, dword ptr [esp + 8]
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 0Ch]
fsub dword ptr [esp + 8]
mov dword ptr [ecx + _ZN8CGarages8aGaragesE], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + unk_96c04c], edx
mov dword ptr [ecx + unk_96c050], eax
fstp dword ptr [ecx + unk_96c054]
fld dword ptr [esp + 018h]
mov edx, dword ptr [esp + 024h]
fsub dword ptr [esp + 0Ch]
mov al, byte ptr [esp + 028h]
push ebx
push 7
fstp dword ptr [ecx + unk_96c058]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
fstp dword ptr [ecx + unk_96c05c]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 014h]
fstp dword ptr [ecx + unk_96c060]
mov dword ptr [ecx + unk_96c064], edx
fld dword ptr [ecx + unk_96c058]
fld st(0)
fmul st(0), st(1)
fld dword ptr [ecx + unk_96c054]
fstp st(2)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp st(1)
fst dword ptr [ecx + unk_96c068]
fld dword ptr [ecx + unk_96c054]
fdiv st(0), st(1)
fstp dword ptr [ecx + unk_96c054]
fstp st(0)
fld dword ptr [ecx + unk_96c058]
fdiv dword ptr [ecx + unk_96c068]
fstp dword ptr [ecx + unk_96c058]
fld dword ptr [ecx + unk_96c060]
fld st(0)
fmul st(0), st(1)
fld dword ptr [ecx + unk_96c05c]
fstp st(2)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp st(1)
fst dword ptr [ecx + unk_96c06c]
fld dword ptr [ecx + unk_96c05c]
fdiv st(0), st(1)
fstp dword ptr [ecx + unk_96c05c]
fstp st(0)
fld dword ptr [ecx + unk_96c060]
fdiv dword ptr [ecx + unk_96c06c]
fstp dword ptr [ecx + unk_96c060]
mov byte ptr [ecx + unk_96c094], al
mov byte ptr [ecx + unk_96c097], al
mov eax, dword ptr [esp + 038h]
push eax
lea ecx, [ecx + unk_96c08c]
push ecx
call near ptr strncpy
mov ecx, dword ptr ds:[_ZN8CGarages10NumGaragesE]
mov dl, byte ptr [esp + 044h]
mov eax, ecx
imul eax, eax, 0D8h
mov bl, byte ptr [eax + unk_96c096]
add esp, 0Ch
test dl, 1
lea eax, [eax + unk_96c096]
je short loc_4475b8
or bl, 8
jmp short loc_4475bb
loc_4475b8:
and bl, 0F7h
loc_4475bb:
test dl, 2
mov byte ptr [eax], bl
je short loc_4475c7
or bl, 010h
jmp short loc_4475ca
loc_4475c7:
and bl, 0EFh
loc_4475ca:
mov byte ptr [eax], bl
test dl, 4
mov dl, byte ptr [eax]
pop ebx
je short loc_4475e4
or dl, 020h
mov byte ptr [eax], dl
mov eax, ecx
inc ecx
mov dword ptr ds:[_ZN8CGarages10NumGaragesE], ecx
pop ecx
ret
loc_4475e4:
and dl, 0DFh
mov byte ptr [eax], dl
mov eax, ecx
inc ecx
mov dword ptr ds:[_ZN8CGarages10NumGaragesE], ecx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
