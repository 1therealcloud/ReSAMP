.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN4CPad19MeleeAttackJustDownEb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _minusPi:byte
extern _twoPi:byte
extern fZero:byte
extern unk_858b88:byte
extern unk_858c54:byte
extern unk_858f34:byte
extern unk_858fe4:byte
extern unk_859ab0:byte
extern unk_8d2ed8:byte
extern unk_b6f178:byte
public _ZN13CCarEnterExit22IsPlayerToQuitCarEnterERK4CPedRK8CVehicleiP5CTask
public loc_64f2a3
public loc_64f2a5
public loc_64f2b2
public loc_64f2be
public loc_64f2dc
public loc_64f2f8
public loc_64f2fb
public loc_64f33e
public loc_64f349
public loc_64f359
public loc_64f35c
public loc_64f362
public loc_64f39f
public loc_64f3bc
public loc_64f3d7
public loc_64f3db
public loc_64f412
public loc_64f42e
public loc_64f43f
public loc_64f4c5
public loc_64f4e2
public loc_64f4e4
public loc_64f504
public loc_64f50e
public loc_64f510
public loc_64f51c
public loc_64f528
.text segment byte public use32 'CODE'
_ZN13CCarEnterExit22IsPlayerToQuitCarEnterERK4CPedRK8CVehicleiP5CTask:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 020h]
mov edi, eax
mov eax, dword ptr [esi + 0558h]
xor bl, bl
test ecx, ecx
mov dword ptr [esp + 01Ch], eax
db 0Fh,084h,06Bh,01h,00h,00h ; je 0x64f3db
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0328h
jg short loc_64f2dc
cmp eax, 0327h
jge short loc_64f2a5
cmp eax, 0321h
jg short loc_64f2be
je short loc_64f2a5
sub eax, 0CBh
je short loc_64f2a5
sub eax, 5
je short loc_64f2a5
sub eax, 01F0h
db 0Fh,085h,038h,01h,00h,00h ; jne 0x64f3db
loc_64f2a3:
mov bl, 1
loc_64f2a5:
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_64f2b2
lea edx, [ebp + 4]
loc_64f2b2:
mov eax, dword ptr [esi + 014h]
test eax, eax
db 074h,03Fh ; je 0x64f2f8
add eax, 030h
db 0EBh,03Dh ; jmp 0x64f2fb
loc_64f2be:
cmp eax, 0322h
db 0Fh,08Ch,012h,01h,00h,00h ; jl 0x64f3db
cmp eax, 0324h
jle short loc_64f2a3
cmp eax, 0325h
je short loc_64f2a5
db 0E9h,0FFh,00h,00h,00h ; jmp 0x64f3db
loc_64f2dc:
sub eax, 032Ch
cmp eax, 011h
db 0Fh,087h,0F1h,00h,00h,00h ; ja 0x64f3db
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x64f528]
dd offset loc_64f528
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x64f51c]
dd offset loc_64f51c
loc_64f2f8:
lea eax, [esi + 4]
loc_64f2fb:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fmul dword ptr [ecx + 8]
fxch st(1)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [ecx]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_64f349
test ecx, ecx
je short loc_64f33e
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
fadd dword ptr ds:[unk_858fe4]
jmp short loc_64f362
loc_64f33e:
fld dword ptr [ebp + 010h]
fadd dword ptr ds:[unk_858fe4]
jmp short loc_64f362
loc_64f349:
test ecx, ecx
je short loc_64f359
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
jmp short loc_64f35c
loc_64f359:
fld dword ptr [ebp + 010h]
loc_64f35c:
fsub dword ptr ds:[unk_858fe4]
loc_64f362:
fstp dword ptr [esp + 01Ch]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_64f39f
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[_Pi]
fst dword ptr [esp + 01Ch]
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_64f3bc
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[_twoPi]
fstp dword ptr [esp + 01Ch]
loc_64f39f:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_64f3bc
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[_twoPi]
jmp short loc_64f3d7
loc_64f3bc:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_64f3db
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[_twoPi]
loc_64f3d7:
fstp dword ptr [esp + 01Ch]
loc_64f3db:
mov eax, dword ptr [ebp + 0490h]
test eax, eax
jne near ptr loc_64f504
cmp word ptr [edi + 010Eh], 0
jne near ptr loc_64f510
test bl, bl
je short loc_64f412
push 0
mov ecx, edi
call near ptr _ZN4CPad19MeleeAttackJustDownEb
test al, al
je short loc_64f43f
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 8
ret
loc_64f412:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, dword ptr [esp + 024h]
test ecx, ecx
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
jge short loc_64f42e
fadd dword ptr ds:[unk_858c54]
loc_64f42e:
fcomp dword ptr ds:[unk_8d2ed8]
fnstsw ax
test ah, 041h
jne near ptr loc_64f510
loc_64f43f:
mov ecx, edi
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx edx, ax
mov dword ptr [esp + 028h], edx
mov ecx, edi
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
mov ecx, dword ptr [esp + 028h]
movsx eax, ax
mov dword ptr [esp + 020h], eax
push ecx
push ecx
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fchs
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fsub dword ptr ds:[unk_b6f178]
fld dword ptr [esp + 038h]
add esp, 010h
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_858b88]
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[_Pi]
fld st(2)
fcompp
fnstsw ax
test ah, 041h
jne short loc_64f4c5
fxch st(1)
fsub dword ptr ds:[_twoPi]
jmp short loc_64f4e2
loc_64f4c5:
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[_Pi]
fld st(2)
fcompp
fnstsw ax
test ah, 5
jp short loc_64f4e4
fxch st(1)
fadd dword ptr ds:[_twoPi]
loc_64f4e2:
fxch st(1)
loc_64f4e4:
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
jne short loc_64f50e
fsub dword ptr [esp + 01Ch]
fabs
fcomp dword ptr ds:[unk_859ab0]
fnstsw ax
test ah, 041h
jne short loc_64f510
loc_64f504:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 8
ret
loc_64f50e:
fstp st(0)
loc_64f510:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 8
ret
mov edi, edi
loc_64f51c:
dd offset loc_64f2a5
dd offset loc_64f2a3
dd offset loc_64f3db
loc_64f528:
db 00h,02h,02h,02h,00h,01h,02h,02h,01h,02h,02h,02h,02h,02h,02h,02h
db 02h,00h,090h,090h,090h,090h,090h,090h
.text ends
end
