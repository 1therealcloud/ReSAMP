.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_863a3c:byte
public _ZN12CFireManager15FindNearestFireERK7CVectorbb
public loc_538f64
public loc_538f76
public loc_538f7e
public loc_538f8e
public loc_538fbc
public loc_538fce
public loc_538fd6
public loc_538fe6
public loc_539014
public loc_539026
public loc_53902e
public loc_53903e
public loc_53906b
public loc_53907d
public loc_539085
public loc_539095
public loc_5390c3
public loc_5390d5
public loc_5390dd
public loc_5390ed
public loc_53911b
public loc_53912d
public loc_539135
public loc_539148
public loc_539176
public loc_53918e
public loc_539196
public loc_5391a9
public loc_5391dd
public loc_5391f5
public loc_5391fd
public loc_539210
public loc_539244
public loc_53925c
public loc_539264
public loc_539277
public loc_5392ab
public loc_5392c3
public loc_5392cb
public loc_5392de
public loc_539312
.text segment byte public use32 'CODE'
_ZN12CFireManager15FindNearestFireERK7CVectorbb:
push ecx
fld dword ptr ds:[unk_863a3c]
mov dl, byte ptr [esp + 010h]
push ebx
mov bl, byte ptr [esp + 010h]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 018h]
xor ebp, ebp
add ecx, 058h
mov dword ptr [esp + 010h], 6
loc_538f64:
mov al, byte ptr [ecx - 058h]
test al, 1
lea esi, [ecx - 058h]
je short loc_538fbc
test dl, dl
je short loc_538f76
test al, 2
jne short loc_538fbc
loc_538f76:
test bl, bl
je short loc_538f7e
test al, 8
jne short loc_538fbc
loc_538f7e:
mov eax, dword ptr [ecx - 048h]
test eax, eax
je short loc_538f8e
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_538fbc
loc_538f8e:
fld dword ptr [ecx - 054h]
fsub dword ptr [edi]
fld dword ptr [ecx - 050h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_538fbc
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_538fbc:
mov al, byte ptr [ecx - 030h]
test al, 1
lea esi, [ecx - 030h]
je short loc_539014
test dl, dl
je short loc_538fce
test al, 2
jne short loc_539014
loc_538fce:
test bl, bl
je short loc_538fd6
test al, 8
jne short loc_539014
loc_538fd6:
mov eax, dword ptr [ecx - 020h]
test eax, eax
je short loc_538fe6
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_539014
loc_538fe6:
fld dword ptr [ecx - 02Ch]
fsub dword ptr [edi]
fld dword ptr [ecx - 028h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_539014
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_539014:
mov al, byte ptr [ecx - 8]
test al, 1
lea esi, [ecx - 8]
je short loc_53906b
test dl, dl
je short loc_539026
test al, 2
jne short loc_53906b
loc_539026:
test bl, bl
je short loc_53902e
test al, 8
jne short loc_53906b
loc_53902e:
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_53903e
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_53906b
loc_53903e:
fld dword ptr [ecx - 4]
fsub dword ptr [edi]
fld dword ptr [ecx]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_53906b
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_53906b:
mov al, byte ptr [ecx + 020h]
test al, 1
lea esi, [ecx + 020h]
je short loc_5390c3
test dl, dl
je short loc_53907d
test al, 2
jne short loc_5390c3
loc_53907d:
test bl, bl
je short loc_539085
test al, 8
jne short loc_5390c3
loc_539085:
mov eax, dword ptr [ecx + 030h]
test eax, eax
je short loc_539095
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_5390c3
loc_539095:
fld dword ptr [ecx + 024h]
fsub dword ptr [edi]
fld dword ptr [ecx + 028h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5390c3
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_5390c3:
mov al, byte ptr [ecx + 048h]
test al, 1
lea esi, [ecx + 048h]
je short loc_53911b
test dl, dl
je short loc_5390d5
test al, 2
jne short loc_53911b
loc_5390d5:
test bl, bl
je short loc_5390dd
test al, 8
jne short loc_53911b
loc_5390dd:
mov eax, dword ptr [ecx + 058h]
test eax, eax
je short loc_5390ed
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_53911b
loc_5390ed:
fld dword ptr [ecx + 04Ch]
fsub dword ptr [edi]
fld dword ptr [ecx + 050h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_53911b
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_53911b:
mov al, byte ptr [ecx + 070h]
test al, 1
lea esi, [ecx + 070h]
je short loc_539176
test dl, dl
je short loc_53912d
test al, 2
jne short loc_539176
loc_53912d:
test bl, bl
je short loc_539135
test al, 8
jne short loc_539176
loc_539135:
mov eax, dword ptr [ecx + 080h]
test eax, eax
je short loc_539148
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_539176
loc_539148:
fld dword ptr [ecx + 074h]
fsub dword ptr [edi]
fld dword ptr [ecx + 078h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_539176
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_539176:
mov al, byte ptr [ecx + 098h]
test al, 1
lea esi, [ecx + 098h]
je short loc_5391dd
test dl, dl
je short loc_53918e
test al, 2
jne short loc_5391dd
loc_53918e:
test bl, bl
je short loc_539196
test al, 8
jne short loc_5391dd
loc_539196:
mov eax, dword ptr [ecx + 0A8h]
test eax, eax
je short loc_5391a9
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_5391dd
loc_5391a9:
fld dword ptr [ecx + 09Ch]
fsub dword ptr [edi]
fld dword ptr [ecx + 0A0h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5391dd
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_5391dd:
mov al, byte ptr [ecx + 0C0h]
test al, 1
lea esi, [ecx + 0C0h]
je short loc_539244
test dl, dl
je short loc_5391f5
test al, 2
jne short loc_539244
loc_5391f5:
test bl, bl
je short loc_5391fd
test al, 8
jne short loc_539244
loc_5391fd:
mov eax, dword ptr [ecx + 0D0h]
test eax, eax
je short loc_539210
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_539244
loc_539210:
fld dword ptr [ecx + 0C4h]
fsub dword ptr [edi]
fld dword ptr [ecx + 0C8h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_539244
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_539244:
mov al, byte ptr [ecx + 0E8h]
test al, 1
lea esi, [ecx + 0E8h]
je short loc_5392ab
test dl, dl
je short loc_53925c
test al, 2
jne short loc_5392ab
loc_53925c:
test bl, bl
je short loc_539264
test al, 8
jne short loc_5392ab
loc_539264:
mov eax, dword ptr [ecx + 0F8h]
test eax, eax
je short loc_539277
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_5392ab
loc_539277:
fld dword ptr [ecx + 0ECh]
fsub dword ptr [edi]
fld dword ptr [ecx + 0F0h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5392ab
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_5392ab:
mov al, byte ptr [ecx + 0110h]
test al, 1
lea esi, [ecx + 0110h]
je short loc_539312
test dl, dl
je short loc_5392c3
test al, 2
jne short loc_539312
loc_5392c3:
test bl, bl
je short loc_5392cb
test al, 8
jne short loc_539312
loc_5392cb:
mov eax, dword ptr [ecx + 0120h]
test eax, eax
je short loc_5392de
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_539312
loc_5392de:
fld dword ptr [ecx + 0114h]
fsub dword ptr [edi]
fld dword ptr [ecx + 0118h]
fsub dword ptr [edi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fst dword ptr [esp + 020h]
fstp st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_539312
fstp st(0)
mov ebp, esi
fld dword ptr [esp + 020h]
loc_539312:
mov eax, dword ptr [esp + 010h]
add ecx, 0190h
dec eax
mov dword ptr [esp + 010h], eax
jne near ptr loc_538f64
pop edi
fstp st(0)
pop esi
mov eax, ebp
pop ebp
pop ebx
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
