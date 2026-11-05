.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlayerPed__GetMovingSpeed:near
extern CPlayerPed__StillCanRun:near
extern CVector__Add:near
extern CVector__Sub:near
extern TheCamera:byte
extern _Pi:byte
extern _ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed:near
extern _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN4CPad12JumpJustDownEv:near
extern _ZN4CPad14WeaponJustDownEP10CPlayerPed:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera16GetLookDirectionEv:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern __CIasin:near
extern __CIpow:near
extern _max:near
extern _max_0:near
extern _minusPi:byte
extern _twoPi:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_85862c:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858ca8:byte
extern unk_86c310:byte
extern unk_86f990:byte
extern unk_87087c:byte
extern unk_870880:byte
extern unk_870884:byte
extern unk_870888:byte
extern unk_87088c:byte
extern unk_870890:byte
extern unk_870894:byte
extern unk_870898:byte
extern unk_87089c:byte
extern unk_8708a0:byte
extern unk_8708a4:byte
extern unk_8708a8:byte
extern unk_8708ac:byte
extern unk_8708b0:byte
extern unk_8708b4:byte
extern unk_870944:byte
extern unk_870948:byte
extern unk_b6f081:byte
extern unk_b6f178:byte
extern unk_b6f32c:byte
extern unk_b6f330:byte
public _ZN15CTaskSimpleSwim19ProcessControlInputEP10CPlayerPed
public loc_688b2c
public loc_688b47
public loc_688b5b
public loc_688b7b
public loc_688bdb
public loc_688bdf
public loc_688c0a
public loc_688c1d
public loc_688cc5
public loc_688cd9
public loc_688d0e
public loc_688d25
public loc_688d64
public loc_688dc8
public loc_688de3
public loc_688de5
public loc_688e2e
public loc_688e42
public loc_688e77
public loc_688e8e
public loc_688ec2
public loc_688eca
public loc_688ee0
public loc_688f1e
public loc_688f35
public loc_688f55
public loc_688f65
public loc_688ff7
public loc_689014
public loc_689031
public loc_689046
public loc_68907b
public loc_689096
public loc_689098
public loc_689108
public loc_689120
public loc_689124
public loc_689192
public loc_689194
public loc_6891c9
public loc_6891ef
public loc_689202
public loc_68922f
public loc_689281
public loc_68929c
public loc_68929e
public loc_6892ad
public loc_6892c2
public loc_6892c6
public loc_6892df
public loc_689306
public loc_689311
public loc_68934d
public loc_689350
public loc_689386
public loc_689388
public loc_6893af
public loc_6893cb
public loc_68943b
public loc_689459
public loc_68947c
public loc_68949a
public loc_6894a0
public loc_6894bc
public loc_6894c6
public loc_6894ed
public loc_689504
public loc_689535
public loc_68954a
public loc_689561
public loc_68956b
public loc_6895b3
public loc_6895d0
public loc_6895ed
public loc_68960a
public loc_689617
public loc_689624
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwim19ProcessControlInputEP10CPlayerPed:
sub esp, 01Ch
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
xor ebx, ebx
test al, al
push edi
db 0Fh,084h,064h,0Bh,00h,00h ; je 0x68960a
mov al, byte ptr [esi + 9]
test al, al
db 0Fh,084h,059h,0Bh,00h,00h ; je 0x68960a
mov ebp, dword ptr [esp + 030h]
mov ecx, ebp
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
mov ecx, edi
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx eax, ax
mov dword ptr [esp + 030h], eax
mov ecx, edi
fild dword ptr [esp + 030h]
fstp dword ptr [esp + 010h]
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
cmp word ptr [esi + 0Ah], 2
movsx ecx, ax
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fst dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 030h]
jge short loc_688b47
mov ecx, edi
call near ptr _ZN4CPad12JumpJustDownEv
test al, al
je short loc_688b2c
mov word ptr [esi + 0Ah], 5
jmp short loc_688b47
loc_688b2c:
push ebp
mov ecx, edi
call near ptr _ZN4CPad14WeaponJustDownEP10CPlayerPed
test al, al
je short loc_688b47
mov word ptr [esi + 0Ah], 3
mov edx, dword ptr [ebp + 0480h]
mov dword ptr [edx + 014h], ebx
loc_688b47:
movsx eax, word ptr [esi + 0Ah]
cmp eax, 4
db 0Fh,087h,04Ch,09h,00h,00h ; ja 0x6894a0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x689624]
dd offset loc_689624
loc_688b5b:
fld dword ptr [esi + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6894a0
mov dword ptr [esi + 034h], 0
jmp near ptr loc_6894a0
loc_688b7b:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je near ptr loc_688d64
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
add eax, offset unk_b6f32c
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], ecx
mov ecx, offset TheCamera
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
call near ptr _ZN7CCamera16GetLookDirectionEv
cmp eax, 3
fld dword ptr [esp + 020h]
je short loc_688bdb
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 028h], 0
fld dword ptr [esp + 024h]
fmul dword ptr ds:[fMinusOne]
jmp short loc_688bdf
loc_688bdb:
fld dword ptr [esp + 024h]
loc_688bdf:
fxch st(1)
fchs
fxch st(1)
fpatan
fst dword ptr [ebp + 055Ch]
fsub dword ptr [ebp + 0558h]
fchs
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_688c0a
fsub dword ptr ds:[_twoPi]
jmp short loc_688c1d
loc_688c0a:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_688c1d
fadd dword ptr ds:[_twoPi]
loc_688c1d:
fmul dword ptr ds:[unk_85862c]
push ecx
fstp dword ptr [esp]
push 0BF800000h
call near ptr _max_0
fstp dword ptr [esp + 4]
add esp, 4
push 03F800000h
call near ptr _max
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_870888]
fmul dword ptr [esp + 01Ch]
fadd dword ptr [esi + 028h]
fstp dword ptr [esi + 028h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_87088c]
fmul dword ptr [esp + 01Ch]
fadd dword ptr [esi + 030h]
fstp dword ptr [esi + 030h]
fld dword ptr [esp + 030h]
call near ptr __CIasin
fsub dword ptr [esi + 024h]
add esp, 4
fmul dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
push 0BF800000h
call near ptr _max_0
fstp dword ptr [esp + 4]
add esp, 4
push 03F800000h
call near ptr _max
fld dword ptr [esi + 034h]
fcomp dword ptr ds:[fZero]
add esp, 8
fnstsw ax
test ah, 044h
jnp short loc_688cc5
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_688cd9
loc_688cc5:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_870884]
fmul st(0), st(1)
fadd dword ptr [esi + 024h]
fstp dword ptr [esi + 024h]
loc_688cd9:
fld dword ptr [esi + 028h]
fdiv dword ptr ds:[unk_8708a4]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_688d0e
fld st(0)
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_688d0e
fstp st(0)
fld dword ptr ds:[fMinusOne]
jmp short loc_688d25
loc_688d0e:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_688d25
fstp st(0)
fld dword ptr ds:[fOne]
loc_688d25:
fmul dword ptr ds:[unk_870890]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp near ptr loc_688ec2
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne near ptr loc_688eca
fstp st(0)
fld dword ptr ds:[fMinusOne]
jmp near ptr loc_688eca
loc_688d64:
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_688ee0
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 030h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr [esp + 018h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_87087c]
fmul dword ptr [esp + 014h]
fadd dword ptr [ebp + 055Ch]
fcom dword ptr ds:[_Pi]
fst dword ptr [ebp + 055Ch]
fnstsw ax
test ah, 041h
jne short loc_688dc8
fsub dword ptr ds:[_twoPi]
fstp dword ptr [ebp + 055Ch]
jmp short loc_688de5
loc_688dc8:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_688de3
fadd dword ptr ds:[_twoPi]
fstp dword ptr [ebp + 055Ch]
jmp short loc_688de5
loc_688de3:
fstp st(0)
loc_688de5:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_870888]
fmul dword ptr [esp + 014h]
fadd dword ptr [esi + 028h]
fstp dword ptr [esi + 028h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_87088c]
fmul dword ptr [esp + 014h]
fadd dword ptr [esi + 030h]
fstp dword ptr [esi + 030h]
fld dword ptr [esi + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_688e2e
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_688e42
loc_688e2e:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_870884]
fmul st(0), st(1)
fadd dword ptr [esi + 024h]
fstp dword ptr [esi + 024h]
loc_688e42:
fld dword ptr [esi + 028h]
fdiv dword ptr ds:[unk_8708a4]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_688e77
fld st(0)
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_688e77
fstp st(0)
fld dword ptr ds:[fMinusOne]
jmp short loc_688e8e
loc_688e77:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_688e8e
fstp st(0)
fld dword ptr ds:[fOne]
loc_688e8e:
fmul dword ptr ds:[unk_870890]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_688ec2
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_688eca
fstp st(0)
fld dword ptr ds:[fMinusOne]
jmp short loc_688eca
loc_688ec2:
fstp st(0)
fld dword ptr ds:[fOne]
loc_688eca:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_870890]
fmul st(0), st(1)
fadd dword ptr [esi + 02Ch]
fstp dword ptr [esi + 02Ch]
fstp st(0)
loc_688ee0:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8708b4]
fadd dword ptr [esi + 024h]
fst dword ptr [esi + 024h]
fld dword ptr ds:[unk_870948]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_688f1e
fld st(0)
fld dword ptr ds:[unk_870944]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_688f1e
fstp st(0)
fld dword ptr ds:[unk_870944]
jmp short loc_688f35
loc_688f1e:
fld dword ptr ds:[unk_870948]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_688f35
fstp st(0)
fld dword ptr ds:[unk_870948]
loc_688f35:
fstp dword ptr [esi + 024h]
mov ecx, dword ptr [ebp + 0480h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_688f55
mov dword ptr [ecx + 018h], 03DCCCCCDh
loc_688f55:
push 3
mov ecx, ebp
call near ptr CPlayerPed__GetMovingSpeed
fstp st(0)
jmp near ptr loc_6894a0
loc_688f65:
push ebp
xor bl, bl
call near ptr _ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed
add esp, 4
test al, al
je near ptr loc_689120
fld dword ptr [esp + 030h]
mov bl, 1
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne near ptr loc_689124
mov ecx, dword ptr [esp + 018h]
fchs
push ecx
push ecx
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fsub dword ptr ds:[unk_b6f178]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fld st(0)
fsin
add esp, 014h
mov dword ptr [esp + 028h], 0
fchs
fstp dword ptr [esp + 020h]
fld st(0)
fcos
fstp dword ptr [esp + 024h]
fld dword ptr [ebp + 0558h]
fadd dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_688ff7
fsub dword ptr ds:[_twoPi]
jmp short loc_689014
loc_688ff7:
fld dword ptr [ebp + 0558h]
fsub dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_689014
fadd dword ptr ds:[_twoPi]
loc_689014:
fsub dword ptr [ebp + 0558h]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_689031
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_689046
loc_689031:
fcom dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_689046
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_689046:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_870880]
fmulp st(1), st(0)
fadd dword ptr [ebp + 0558h]
fcom dword ptr ds:[_Pi]
fst dword ptr [ebp + 055Ch]
fnstsw ax
test ah, 041h
jne short loc_68907b
fsub dword ptr ds:[_twoPi]
fstp dword ptr [ebp + 055Ch]
jmp short loc_689098
loc_68907b:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_689096
fadd dword ptr ds:[_twoPi]
fstp dword ptr [ebp + 055Ch]
jmp short loc_689098
loc_689096:
fstp st(0)
loc_689098:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 4], edx
push ebp
mov dword ptr [eax + 8], ecx
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
je short loc_689108
mov eax, dword ptr [ebp + 014h]
fld dword ptr [esp + 024h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 020h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 024h]
fmul dword ptr [eax + 014h]
fld dword ptr [eax + 018h]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fmul dword ptr [esp + 030h]
fchs
fstp dword ptr [esp + 018h]
jmp short loc_689124
loc_689108:
fld dword ptr ds:[fZero]
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 018h], 0
jmp short loc_689124
loc_689120:
fld dword ptr [esp + 014h]
loc_689124:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je near ptr loc_68922f
movzx eax, byte ptr ds:[unk_b6f081]
fstp st(0)
imul eax, eax, 0238h
mov ecx, offset TheCamera
fld dword ptr [eax + unk_b6f32c]
fchs
fld dword ptr [eax + unk_b6f330]
fpatan
fstp dword ptr [ebp + 055Ch]
call near ptr _ZN7CCamera16GetLookDirectionEv
cmp eax, 3
je short loc_689194
fld dword ptr [ebp + 055Ch]
fadd dword ptr ds:[_Pi]
fcom dword ptr ds:[_Pi]
fst dword ptr [ebp + 055Ch]
fnstsw ax
test ah, 041h
jne short loc_689192
fsub dword ptr ds:[_twoPi]
fstp dword ptr [ebp + 055Ch]
jmp short loc_689194
loc_689192:
fstp st(0)
loc_689194:
fld dword ptr [esp + 018h]
mov ecx, dword ptr [ebp + 0480h]
fchs
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858ca8]
fstp dword ptr [esp + 030h]
fld st(0)
fsub dword ptr [ecx + 014h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne short loc_6891c9
fstp st(0)
fld dword ptr [esp + 030h]
fadd dword ptr [ecx + 014h]
loc_6891c9:
fstp dword ptr [ecx + 014h]
fld dword ptr [ebp + 055Ch]
fsub dword ptr [ebp + 0558h]
fchs
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_6891ef
fsub dword ptr ds:[_twoPi]
jmp short loc_689202
loc_6891ef:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_689202
fadd dword ptr ds:[_twoPi]
loc_689202:
fmul dword ptr ds:[unk_85862c]
push ecx
fstp dword ptr [esp]
push 0BF800000h
call near ptr _max_0
fstp dword ptr [esp + 4]
add esp, 4
push 03F800000h
call near ptr _max
add esp, 8
jmp near ptr loc_689350
loc_68922f:
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_689311
test bl, bl
jne near ptr loc_6892df
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_87087c]
fmul st(0), st(1)
fadd dword ptr [ebp + 055Ch]
fcom dword ptr ds:[_Pi]
fst dword ptr [ebp + 055Ch]
fnstsw ax
test ah, 041h
jne short loc_689281
fsub dword ptr ds:[_twoPi]
fstp dword ptr [ebp + 055Ch]
jmp short loc_68929e
loc_689281:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_68929c
fadd dword ptr ds:[_twoPi]
fstp dword ptr [ebp + 055Ch]
jmp short loc_68929e
loc_68929c:
fstp st(0)
loc_68929e:
cmp word ptr [esi + 0Ah], 0
fld dword ptr [esp + 018h]
jne short loc_6892ad
fchs
jmp short loc_6892c2
loc_6892ad:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6892c6
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 018h]
loc_6892c2:
fstp dword ptr [esp + 030h]
loc_6892c6:
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6892df
mov dword ptr [esp + 030h], 0
loc_6892df:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [ebp + 0480h]
fmul dword ptr ds:[unk_858ca8]
fld dword ptr [esp + 030h]
fsub dword ptr [ecx + 014h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_689306
fadd dword ptr [ecx + 014h]
jmp short loc_68934d
loc_689306:
mov edx, dword ptr [esp + 030h]
fstp st(0)
mov dword ptr [ecx + 014h], edx
jmp short loc_689350
loc_689311:
mov ecx, dword ptr [ebp + 0480h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_689350
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[g_blendDistInv_]
fsubr dword ptr [ecx + 014h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_68934d
fstp st(0)
fld dword ptr ds:[fZero]
loc_68934d:
fstp dword ptr [ecx + 014h]
loc_689350:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ax, word ptr [esi + 0Ah]
db 066h,03Dh,02h,00h ; cmp ax, 2
fmul dword ptr ds:[unk_870898]
fmul st(0), st(1)
fadd dword ptr [esi + 030h]
fstp dword ptr [esi + 030h]
jne near ptr loc_689459
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_870894]
fmul st(0), st(1)
fadd dword ptr [esi + 028h]
fstp dword ptr [esi + 028h]
loc_689386:
fstp st(0)
loc_689388:
db 066h,03Dh,02h,00h ; cmp ax, 2
jne near ptr loc_68943b
mov edi, dword ptr [ebp + 014h]
test edi, edi
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 010h], 0
lea eax, [edi + 030h]
jne short loc_6893af
lea eax, [ebp + 4]
loc_6893af:
lea ecx, [edi + 010h]
push ecx
push eax
lea edx, [esp + 028h]
push edx
call near ptr CVector__Add
add esp, 0Ch
test edi, edi
lea eax, [edi + 030h]
jne short loc_6893cb
lea eax, [ebp + 4]
loc_6893cb:
add edi, 010h
push edi
push eax
lea eax, [esp + 01Ch]
push eax
call near ptr CVector__Sub
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
push 0
push 1
lea ecx, [esp + 044h]
push ecx
mov ecx, dword ptr [esp + 038h]
push edx
push eax
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 024h
test al, al
je short loc_68943b
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
push 0
push 1
lea edx, [esp + 018h]
push edx
mov edx, dword ptr [esp + 020h]
push eax
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_68943b
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 010h]
fld qword ptr ds:[unk_86f990]
fpatan
fmul dword ptr ds:[unk_8708a0]
fstp dword ptr [esi + 024h]
loc_68943b:
push 2
mov ecx, ebp
call near ptr CPlayerPed__GetMovingSpeed
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_68947c
mov word ptr [esi + 0Ah], 2
jmp short loc_6894a0
loc_689459:
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_689386
fabs
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_87089c]
fadd dword ptr [esi + 02Ch]
fstp dword ptr [esi + 02Ch]
jmp near ptr loc_689388
loc_68947c:
mov eax, dword ptr [ebp + 0480h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_68949a
mov word ptr [esi + 0Ah], 1
jmp short loc_6894a0
loc_68949a:
mov word ptr [esi + 0Ah], 0
loc_6894a0:
mov di, word ptr [esi + 0Ah]
cmp di, 4
je short loc_6894bc
cmp di, 2
je short loc_6894bc
mov ecx, dword ptr ds:[unk_8708b0]
mov dword ptr [esp + 030h], ecx
jmp short loc_6894c6
loc_6894bc:
mov edx, dword ptr ds:[unk_8708a8]
mov dword ptr [esp + 030h], edx
loc_6894c6:
fld dword ptr [esi + 028h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_6894ed
fld dword ptr [esi + 028h]
fcomp dword ptr ds:[unk_86c310]
fnstsw ax
test ah, 5
jnp short loc_6894ed
xor ebx, ebx
mov dword ptr [esi + 028h], ebx
jmp short loc_689504
loc_6894ed:
fld dword ptr [esp + 030h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 028h]
xor ebx, ebx
fstp dword ptr [esi + 028h]
loc_689504:
cmp di, 4
je short loc_68954a
cmp di, 2
je short loc_68954a
fld dword ptr [esi + 024h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_689535
fld dword ptr [esi + 024h]
fcomp dword ptr ds:[unk_86c310]
fnstsw ax
test ah, 5
jnp short loc_689535
mov dword ptr [esi + 024h], ebx
jmp short loc_68954a
loc_689535:
fld dword ptr [esp + 030h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 024h]
fstp dword ptr [esi + 024h]
loc_68954a:
cmp di, 3
je short loc_689561
cmp di, 5
je short loc_689561
mov eax, dword ptr ds:[unk_8708ac]
mov dword ptr [esp + 030h], eax
jmp short loc_68956b
loc_689561:
mov ecx, dword ptr ds:[unk_8708b0]
mov dword ptr [esp + 030h], ecx
loc_68956b:
fld dword ptr [esi + 030h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_6895b3
fld dword ptr [esi + 030h]
fcomp dword ptr ds:[unk_86c310]
fnstsw ax
test ah, 5
jnp short loc_6895b3
fld dword ptr [esi + 02Ch]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_6895b3
fld dword ptr [esi + 02Ch]
fcomp dword ptr ds:[unk_86c310]
fnstsw ax
test ah, 5
jnp short loc_6895b3
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 02Ch], ebx
jmp short loc_6895d0
loc_6895b3:
fld dword ptr [esp + 030h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi + 030h]
fstp dword ptr [esi + 030h]
fmul dword ptr [esi + 02Ch]
fstp dword ptr [esi + 02Ch]
loc_6895d0:
cmp di, 1
jne short loc_6895ed
push 03F000000h
push ebx
mov ecx, ebp
call near ptr CPlayerPed__StillCanRun
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 4
loc_6895ed:
cmp di, 2
je short loc_689617
push 03F800000h
push ebx
mov ecx, ebp
call near ptr CPlayerPed__StillCanRun
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 4
loc_68960a:
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [edx + 0480h]
mov dword ptr [eax + 014h], ebx
loc_689617:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_689624:
dd offset loc_688f65
dd offset loc_688f65
dd offset loc_688f65
dd offset loc_688b5b
dd offset loc_688b7b
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
