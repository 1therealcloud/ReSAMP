.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z13FindPlayerPedi:near
extern _ZN5CHeli6pHelisE:byte
extern _ZN5CHeliC2Eih:near
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN8CVehicle11SetUpDriverEibb:near
extern _ZN8CVehiclenwEj:near
extern _eh_handler_6c6520:near
extern _rand:near
extern g_blendDist_:byte
extern unk_858a48:byte
extern unk_858a4c:byte
extern unk_858b40:byte
extern unk_859a90:byte
extern unk_859a94:byte
extern unk_859c44:byte
extern unk_859f80:byte
extern unk_8717b8:byte
extern unk_8717bc:byte
extern unk_8717c0:byte
public _ZN5CHeli12GenerateHeliEP4CPedb
public loc_6c656f
public loc_6c6597
public loc_6c6599
public loc_6c65b4
public loc_6c65b7
public loc_6c664f
public loc_6c6669
public loc_6c666c
public loc_6c66a8
public loc_6c66f4
public loc_6c66f7
public loc_6c6722
public loc_6c6728
public loc_6c6730
public loc_6c6759
public loc_6c675d
public loc_6c6790
public loc_6c67a6
public loc_6c67ce
public loc_6c67dc
public loc_6c6813
.text segment byte public use32 'CODE'
_ZN5CHeli12GenerateHeliEP4CPedb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6c6520
push eax
mov al, byte ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 010h
test al, al
push esi
push edi
push 0A18h
je short loc_6c656f
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_6c6597
push 4
push 01E8h
mov ecx, eax
call near ptr _ZN5CHeliC2Eih
jmp short loc_6c6599
loc_6c656f:
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 020h], 1
je short loc_6c6597
push 4
push 01F1h
mov ecx, eax
call near ptr _ZN5CHeliC2Eih
jmp short loc_6c6599
loc_6c6597:
xor eax, eax
loc_6c6599:
push ebx
mov ebx, dword ptr [esp + 02Ch]
mov esi, eax
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov dword ptr [esp + 024h], 0FFFFFFFFh
je short loc_6c65b4
add eax, 030h
jmp short loc_6c65b7
loc_6c65b4:
lea eax, [ebx + 4]
loc_6c65b7:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859c44]
fst dword ptr [esp + 02Ch]
fcos
fmul dword ptr ds:[unk_859f80]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fsin
fmul dword ptr ds:[unk_859f80]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_859a90]
fnstsw ax
test ah, 5
jnp short loc_6c664f
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 041h
je short loc_6c664f
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859a90]
fnstsw ax
test ah, 5
jnp short loc_6c664f
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 041h
jne short loc_6c66a8
loc_6c664f:
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [ebx + 014h]
test eax, eax
fadd dword ptr ds:[_Pi]
fstp dword ptr [esp + 02Ch]
je short loc_6c6669
add eax, 030h
jmp short loc_6c666c
loc_6c6669:
lea eax, [ebx + 4]
loc_6c666c:
fld dword ptr [esp + 02Ch]
mov ecx, dword ptr [eax]
fcos
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
fmul dword ptr ds:[unk_859f80]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fsin
fmul dword ptr ds:[unk_859f80]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_6c66a8:
fld dword ptr [esp + 018h]
push ebp
fadd dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub dword ptr ds:[unk_8717c0]
fld dword ptr [esp + 018h]
fsub dword ptr ds:[unk_8717bc]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858a4c]
fnstsw ax
test ah, 5
jp short loc_6c6728
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_6c66f4
add eax, 030h
jmp short loc_6c66f7
loc_6c66f4:
lea eax, [ebx + 4]
loc_6c66f7:
mov ecx, dword ptr [eax + 8]
mov ebp, dword ptr [eax]
mov edi, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], ecx
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858a48]
fcom dword ptr ds:[unk_8717b8]
fnstsw ax
test ah, 041h
je short loc_6c6722
fstp st(0)
fld dword ptr ds:[unk_8717b8]
loc_6c6722:
fstp dword ptr [esp + 01Ch]
jmp short loc_6c6730
loc_6c6728:
mov edi, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 014h]
loc_6c6730:
push edi
push ebp
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fadd dword ptr ds:[g_blendDist_]
fld dword ptr [esp + 024h]
add esp, 8
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6c6759
mov edx, dword ptr [esp + 01Ch]
fstp st(0)
mov dword ptr [esp + 010h], edx
jmp short loc_6c675d
loc_6c6759:
fstp dword ptr [esp + 010h]
loc_6c675d:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 014h]
push eax
push edi
push ebp
call near ptr _ZN7CMatrix12SetTranslateEfff
mov cl, byte ptr [esi + 036h]
mov al, byte ptr [esi + 0428h]
and cl, 7
or al, 8
or cl, 018h
mov byte ptr [esi + 0428h], al
mov byte ptr [esi + 036h], cl
xor al, al
pop ebp
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6c6790:
movsx edx, al
mov ecx, dword ptr [edx*4 + _ZN5CHeli6pHelisE]
xor edi, edi
cmp ecx, edi
je short loc_6c67a6
inc al
cmp al, 2
jl short loc_6c6790
loc_6c67a6:
mov al, byte ptr [esp + 030h]
test al, al
je short loc_6c67ce
push -1
mov byte ptr [esi + 03BAh], 029h
call near ptr _Z13FindPlayerPedi
add esp, 4
mov dword ptr [esi + 041Ch], eax
mov byte ptr [esi + 03D0h], 023h
jmp short loc_6c67dc
loc_6c67ce:
mov byte ptr [esi + 03BAh], 028h
mov byte ptr [esi + 03D0h], 046h
loc_6c67dc:
mov al, byte ptr [esp + 030h]
test al, al
mov dword ptr [esi + 041Ch], ebx
mov dword ptr [esi + 09A8h], 041A00000h
mov dword ptr [esi + 09B0h], 041400000h
pop ebx
je short loc_6c6813
mov dword ptr [esi + 09A8h], 041F00000h
mov dword ptr [esi + 09B0h], 041D80000h
loc_6c6813:
fld dword ptr [esp + 028h]
mov eax, dword ptr [esi + 014h]
fadd dword ptr ds:[_Pi]
mov dword ptr [esi + 084Ch], 03E28F5C3h
push esi
mov dword ptr [eax + 8], edi
fstp dword ptr [esp + 030h]
mov dword ptr [eax + 018h], edi
fld dword ptr [esp + 030h]
mov dword ptr [eax + 020h], edi
fsin
mov dword ptr [eax + 024h], edi
mov dword ptr [eax + 028h], 03F800000h
fst dword ptr [eax]
fld dword ptr [esp + 030h]
fcos
fld st(0)
fchs
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 010h]
fstp dword ptr [eax + 014h]
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
push edi
push edi
push -1
mov ecx, esi
call near ptr _ZN8CVehicle11SetUpDriverEibb
mov ecx, dword ptr [esp + 018h]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
