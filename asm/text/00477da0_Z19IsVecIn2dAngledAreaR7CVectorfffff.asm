.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts21DrawDebugAngledSquareEffffffff:near
extern _ZN11CTheScripts7DbgFlagE:byte
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_44e480:near
extern unk_858fe4:byte
public _Z19IsVecIn2dAngledAreaR7CVectorfffff
public loc_477de0
public loc_477df3
public loc_477e00
public loc_477e13
public loc_477ed9
public loc_477eef
public loc_477f50
public loc_477f52
public loc_477f7f
.text segment byte public use32 'CODE'
_Z19IsVecIn2dAngledAreaR7CVectorfffff:
mov eax, dword ptr [esp + 8]
sub esp, 024h
push ebx
push ebp
mov ebp, dword ptr [esp + 038h]
push esi
mov esi, dword ptr [esp + 044h]
push edi
mov edi, dword ptr [esp + 044h]
push esi
push edi
push ebp
push eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fadd dword ptr ds:[unk_858fe4]
add esp, 010h
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_477df3
jmp short loc_477de0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_477de0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_477de0
loc_477df3:
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_477e13
loc_477e00:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
je short loc_477e00
loc_477e13:
fld st(0)
mov eax, dword ptr [esp + 038h]
fsin
fmul dword ptr [esp + 04Ch]
fld dword ptr [esp + 044h]
fadd st(0), st(1)
fstp dword ptr [esp + 018h]
fxch st(1)
fcos
fmul dword ptr [esp + 04Ch]
fchs
fst dword ptr [esp + 04Ch]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 014h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 04Ch]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 044h]
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 040h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fld st(0)
fsqrt
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 048h]
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_477ed9
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_477eef
loc_477ed9:
fsqrt
fdivr dword ptr ds:[fOne]
fst dword ptr [esp + 040h]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 040h]
fmulp st(2), st(0)
loc_477eef:
fld dword ptr [esp + 028h]
xor bl, bl
fmulp st(2), st(0)
fld dword ptr [esp + 024h]
fmul st(0), st(1)
faddp st(2), st(0)
fstp st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_477f50
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jp short loc_477f52
lea ecx, [esp + 01Ch]
call near ptr sub_44e480
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_477f50
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 041h
jp short loc_477f52
mov bl, 1
jmp short loc_477f52
loc_477f50:
fstp st(0)
loc_477f52:
mov al, byte ptr ds:[_ZN11CTheScripts7DbgFlagE]
test al, al
je short loc_477f7f
mov ecx, dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 044h]
push eax
push ecx
push esi
push edi
push ebp
push edx
call near ptr _ZN11CTheScripts21DrawDebugAngledSquareEffffffff
add esp, 020h
loc_477f7f:
pop edi
pop esi
pop ebp
mov al, bl
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
