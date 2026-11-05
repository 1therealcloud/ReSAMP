.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13cTransmission14InitGearRatiosEv:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858c84:byte
extern unk_858c98:byte
extern unk_858ee4:byte
extern unk_858f08:byte
extern unk_858fdc:byte
extern unk_85a308:byte
extern unk_85c654:byte
extern unk_8631f0:byte
extern unk_863278:byte
extern unk_872348:byte
extern unk_872350:byte
extern unk_c2b9b4:byte
extern unk_c2b9bc:byte
public _ZN16cHandlingDataMgr22ConvertDataToGameUnitsEP13tHandlingData
public loc_6f50f0
public loc_6f513a
public loc_6f514d
public loc_6f515a
public loc_6f5178
public loc_6f519e
public loc_6f51ca
public loc_6f51e8
public loc_6f51ff
public loc_6f5205
public loc_6f5220
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr22ConvertDataToGameUnitsEP13tHandlingData:
push ecx
mov ecx, dword ptr [esp + 8]
fld dword ptr ds:[unk_c2b9b4]
fmul dword ptr [ecx + 07Ch]
movzx eax, byte ptr [ecx + 020h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fst dword ptr [ecx + 07Ch]
fld dword ptr ds:[unk_c2b9bc]
fmul dword ptr [ecx + 084h]
fst dword ptr [esp + 8]
fst dword ptr [ecx + 084h]
fld dword ptr ds:[unk_c2b9b4]
fmul dword ptr [ecx + 094h]
fstp dword ptr [ecx + 094h]
fld dword ptr ds:[fOne]
fdiv dword ptr [ecx + 4]
fst dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_858c98]
db 0DAh,074h,024h,00h ; fidiv dword ptr [esp]
fstp dword ptr [ecx + 024h]
fmul dword ptr [ecx + 0C8h]
fmul dword ptr ds:[unk_8631f0]
fstp dword ptr [ecx + 0C8h]
nop
loc_6f50f0:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6f515a
fsub qword ptr ds:[unk_85a308]
fld st(1)
fmul qword ptr ds:[unk_872350]
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_6f513a
fld st(1)
fmul st(0), st(2)
fmul dword ptr [ecx + 010h]
fadd dword ptr ds:[fOne]
fdivr dword ptr ds:[fOne]
fsub dword ptr ds:[fOne]
fmul st(0), st(2)
fchs
jmp short loc_6f514d
loc_6f513a:
fld dword ptr [ecx + 010h]
fdiv dword ptr ds:[unk_872348]
fmul dword ptr ds:[unk_858b8c]
fmul st(0), st(2)
fmul st(0), st(2)
loc_6f514d:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_6f50f0
loc_6f515a:
mov eax, dword ptr [ecx]
cmp eax, 026h
jne short loc_6f5178
mov edx, dword ptr [esp + 8]
fstp st(0)
fld dword ptr [esp + 8]
mov dword ptr [ecx + 088h], edx
fchs
jmp near ptr loc_6f51ff
loc_6f5178:
test dword ptr [ecx + 0D0h], 01000000h
je short loc_6f519e
fstp st(0)
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_863278]
fst dword ptr [ecx + 088h]
fmul dword ptr ds:[unk_85c654]
jmp short loc_6f51e8
loc_6f519e:
cmp eax, 0A2h
jl short loc_6f51ca
cmp eax, 0AEh
jg short loc_6f51ca
fst dword ptr [ecx + 088h]
mov dword ptr [ecx + 08Ch], 0BD4CCCCDh
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [ecx + 084h]
jmp short loc_6f5205
loc_6f51ca:
fst dword ptr [ecx + 088h]
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [ecx + 084h]
fld dword ptr [ecx + 088h]
fmul dword ptr ds:[unk_858ee4]
loc_6f51e8:
fld dword ptr ds:[unk_858fdc]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6f51ff
fstp st(0)
fld dword ptr ds:[unk_858fdc]
loc_6f51ff:
fstp dword ptr [ecx + 08Ch]
loc_6f5205:
cmp byte ptr [ecx + 074h], 034h
je short loc_6f5220
fmul dword ptr ds:[unk_858b8c]
add ecx, 02Ch
fstp dword ptr [ecx + 050h]
call near ptr _ZN13cTransmission14InitGearRatiosEv
pop ecx
ret 4
loc_6f5220:
fmul dword ptr ds:[unk_858c84]
add ecx, 02Ch
fstp dword ptr [ecx + 050h]
call near ptr _ZN13cTransmission14InitGearRatiosEv
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
