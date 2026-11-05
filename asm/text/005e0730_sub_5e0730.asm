.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral21GetAngleBetweenPointsEffff:near
extern _twoPi:byte
extern fZero:byte
extern unk_8595ec:byte
public sub_5e0730
public loc_5e0745
public loc_5e0759
public loc_5e078a
public loc_5e078f
public loc_5e0794
public loc_5e07a7
public loc_5e07c5
public loc_5e07d8
public loc_5e07e9
public loc_5e080e
public loc_5e0810
.text segment byte public use32 'CODE'
sub_5e0730:
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_5e078a
lea ebx, [edi + 4]
lea esi, [edi + 4]
loc_5e0745:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_5e078f
lea ecx, [edx + 4]
lea eax, [edx + 4]
loc_5e0759:
mov edx, dword ptr [ebx + 4]
mov ecx, dword ptr [ecx + 4]
push edx
mov edx, dword ptr [esi]
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN8CGeneral21GetAngleBetweenPointsEffff
fmul dword ptr ds:[unk_8595ec]
add esp, 010h
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_5e0794
fsub dword ptr ds:[_twoPi]
jmp short loc_5e07a7
loc_5e078a:
lea esi, [eax + 030h]
jmp short loc_5e0745
loc_5e078f:
add eax, 030h
jmp short loc_5e0759
loc_5e0794:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5e07a7
fadd dword ptr ds:[_twoPi]
loc_5e07a7:
fld dword ptr [edi + 0558h]
pop edi
fcom dword ptr ds:[_twoPi]
pop esi
pop ebx
fnstsw ax
test ah, 041h
jne short loc_5e07c5
fsub dword ptr ds:[_twoPi]
jmp short loc_5e07d8
loc_5e07c5:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5e07d8
fadd dword ptr ds:[_twoPi]
loc_5e07d8:
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5e07e9
fchs
loc_5e07e9:
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jnp short loc_5e080e
fld dword ptr ds:[_twoPi]
fsub dword ptr [esp + 8]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_5e0810
xor al, al
ret 8
loc_5e080e:
fstp st(0)
loc_5e0810:
mov al, 1
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
