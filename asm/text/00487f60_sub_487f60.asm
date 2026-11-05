.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ScriptParams:byte
extern _ZN11CTheScripts12IsPedStoppedEP4CPed:near
extern _ZN11CTheScripts21DrawDebugAngledSquareEffffffff:near
extern _ZN11CTheScripts28HighlightImportantAngledAreaEjfffffffff:near
extern _ZN11CTheScripts7DbgFlagE:byte
extern _ZN14CRunningScript17CollectParametersEs:near
extern _ZN14CRunningScript17UpdateCompareFlagEh:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_44e480:near
extern unk_858b8c:byte
extern unk_858fe4:byte
extern unk_a43c7c:byte
extern unk_a43c80:byte
extern unk_a43c84:byte
extern unk_a43c88:byte
extern unk_a43c8c:byte
extern unk_a43c90:byte
extern unk_a43c94:byte
extern unk_a43c98:byte
public sub_487f60
public loc_487f8d
public loc_487f94
public loc_487fc0
public loc_487fc2
public loc_487fdb
public loc_487fee
public loc_48804f
public loc_48805d
public loc_48806b
public loc_4880a0
public loc_4880b3
public loc_4880c0
public loc_4880d3
public loc_4881a5
public loc_4881a8
public loc_4881be
public loc_4881ca
public loc_4881cd
public loc_4881e1
public loc_488219
public loc_488235
public loc_4882c0
public loc_4882df
public loc_4882ea
public loc_4882ee
public loc_4882f5
public loc_4882f7
public loc_48834d
public loc_48836a
public loc_48837c
public loc_4883ad
public loc_4883b8
public loc_4883c0
public loc_4883cc
public loc_4883d8
.text segment byte public use32 'CODE'
sub_487f60:
sub esp, 06Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 080h]
xor bl, bl
cmp edi, 05FCh
mov dword ptr [esp + 034h], ecx
jl short loc_487f8d
cmp edi, 0601h
jg short loc_487f8d
mov byte ptr [esp + 013h], 1
push 9
jmp short loc_487f94
loc_487f8d:
mov byte ptr [esp + 013h], 0
push 7
loc_487f94:
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov esi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + esi*1], cl
jne short loc_487fc0
mov ecx, dword ptr [edx]
imul eax, eax, 07C4h
add eax, ecx
mov esi, eax
jmp short loc_487fc2
loc_487fc0:
xor esi, esi
loc_487fc2:
lea eax, [edi - 05F9h]
cmp eax, 8
db 077h,021h ; ja 0x487fee
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4883c0]
dd offset loc_4883c0
db 0FFh,024h,085h,0B8h,083h,048h,00h ; jmp dword ptr [eax*4 + 0x4883b8]
loc_487fdb:
push esi
call near ptr _ZN11CTheScripts12IsPedStoppedEP4CPed
add esp, 4
test al, al
jne short loc_487fee
mov byte ptr [esp + 024h], al
mov bl, 1
loc_487fee:
mov ecx, dword ptr ds:[unk_a43c7c]
mov edx, dword ptr ds:[unk_a43c80]
mov al, byte ptr [esp + 013h]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr ds:[unk_a43c88]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr ds:[unk_a43c8c]
test al, al
mov eax, dword ptr ds:[unk_a43c84]
je short loc_48805d
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr ds:[unk_a43c90]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 028h], eax
fcomp dword ptr [esp + 028h]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 01Ch], edx
fnstsw ax
test ah, 041h
jne short loc_48804f
fld dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
mov dword ptr [esp + 02Ch], ecx
loc_48804f:
mov edx, dword ptr ds:[unk_a43c94]
mov ebp, dword ptr ds:[unk_a43c98]
jmp short loc_48806b
loc_48805d:
mov ebp, dword ptr ds:[unk_a43c90]
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], ecx
loc_48806b:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [esp + 018h]
push ecx
push edx
push eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fadd dword ptr ds:[unk_858fe4]
add esp, 010h
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4880b3
mov edi, edi
loc_4880a0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4880a0
loc_4880b3:
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_4880d3
loc_4880c0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
je short loc_4880c0
loc_4880d3:
test bl, bl
fld st(0)
fsin
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 020h]
fadd st(0), st(1)
fstp dword ptr [esp + 048h]
fxch st(1)
fcos
fmul dword ptr [esp + 030h]
fchs
fst dword ptr [esp + 030h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 04Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 054h]
fsub dword ptr [esp + 018h]
mov dword ptr [esp + 06Ch], ecx
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 014h]
fld st(1)
fstp dword ptr [esp + 060h]
fst dword ptr [esp + 064h]
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fsqrt
fstp dword ptr [esp + 040h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 044h]
db 0Fh,085h,076h,01h,00h,00h ; jne 0x4882f7
mov edi, dword ptr [esi + 046Ch]
shr edi, 8
and edi, 1
je short loc_4881be
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_4881be
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4881a5
lea eax, [ecx + 030h]
jmp short loc_4881a8
loc_4881a5:
add eax, 4
loc_4881a8:
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 070h], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 074h], ecx
mov dword ptr [esp + 078h], edx
jmp short loc_4881e1
loc_4881be:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4881ca
add eax, 030h
jmp short loc_4881cd
loc_4881ca:
lea eax, [esi + 4]
loc_4881cd:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 070h], ecx
mov dword ptr [esp + 074h], edx
mov dword ptr [esp + 078h], eax
loc_4881e1:
fld dword ptr [esp + 070h]
mov byte ptr [esp + 024h], 0
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 074h]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 030h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_488219
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_488235
loc_488219:
fsqrt
fdivr dword ptr ds:[fOne]
fst dword ptr [esp + 030h]
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 054h]
fstp dword ptr [esp + 06Ch]
loc_488235:
fld dword ptr [esp + 05Ch]
fmul dword ptr [esp + 06Ch]
fld dword ptr [esp + 058h]
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(1)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
db 0Fh,085h,09Dh,00h,00h,00h ; jne 0x4882f5
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
db 0Fh,08Ah,090h,00h,00h,00h ; jp 0x4882f7
lea ecx, [esp + 060h]
call near ptr sub_44e480
fld dword ptr [esp + 05Ch]
fmul dword ptr [esp + 064h]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 060h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
db 075h,066h ; jne 0x4882f5
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
db 07Ah,05Dh ; jp 0x4882f7
mov al, byte ptr [esp + 013h]
test al, al
je short loc_4882c0
fld dword ptr [esp + 078h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 1
db 075h,046h ; jne 0x4882f7
fld dword ptr [esp + 078h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
db 07Ah,037h ; jp 0x4882f7
loc_4882c0:
mov eax, dword ptr [esp + 080h]
add eax, 0FFFFFA0Ah
cmp eax, 0Bh
db 077h,026h ; ja 0x4882f7
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4883d8]
dd offset loc_4883d8
db 0FFh,024h,08Dh,0CCh,083h,048h,00h ; jmp dword ptr [ecx*4 + 0x4883cc]
loc_4882df:
test edi, edi
jne short loc_4882f7
mov byte ptr [esp + 024h], 1
jmp short loc_4882f7
loc_4882ea:
test edi, edi
je short loc_4882f7
loc_4882ee:
mov byte ptr [esp + 024h], 1
jmp short loc_4882f7
loc_4882f5:
fstp st(0)
loc_4882f7:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 034h]
push edx
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
mov esi, dword ptr [esp + 048h]
mov edi, dword ptr [esp + 04Ch]
mov ebx, dword ptr [esp + 03Ch]
test ebp, ebp
mov ebp, dword ptr [esp + 038h]
je short loc_48837c
mov al, byte ptr [esp + 013h]
test al, al
je short loc_48834d
fld dword ptr [esp + 028h]
mov eax, dword ptr [esp + 01Ch]
fadd dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push ebx
push ebp
push edi
push esi
push eax
mov eax, dword ptr [esp + 030h]
push ecx
push edx
push eax
jmp short loc_48836a
loc_48834d:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 014h]
push 0C2C80000h
push ebx
push ebp
push edi
push esi
push edx
mov edx, dword ptr [esp + 030h]
push eax
push ecx
push edx
loc_48836a:
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [eax + 014h]
add ecx, eax
push ecx
call near ptr _ZN11CTheScripts28HighlightImportantAngledAreaEjfffffffff
add esp, 028h
loc_48837c:
mov al, byte ptr ds:[_ZN11CTheScripts7DbgFlagE]
test al, al
je short loc_4883ad
mov al, byte ptr [esp + 013h]
test al, al
jne short loc_4883ad
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 014h]
push ebx
push ebp
push edi
push esi
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
push ecx
push edx
call near ptr _ZN11CTheScripts21DrawDebugAngledSquareEffffffff
add esp, 020h
loc_4883ad:
pop edi
pop esi
pop ebp
pop ebx
add esp, 06Ch
ret 4
db 090h
loc_4883b8:
dd offset loc_487fdb
db 0EEh,07Fh,048h,00h
loc_4883c0:
db 00h,00h,00h,01h,01h,01h,00h,00h,00h,08Dh,049h,00h
loc_4883cc:
dd offset loc_4882ee
db 0DFh,082h,048h,00h,0EAh,082h,048h,00h
loc_4883d8:
db 00h,01h,02h,00h,01h,02h,00h,01h,02h,00h,01h,02h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
