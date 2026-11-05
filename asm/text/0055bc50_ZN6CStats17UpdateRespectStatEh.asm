.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager19GetPercentageTaggedEv:near
extern _ZN6CStats17CheckForThresholdEPff:near
extern _ZN6CStats20CheckForStatsMessageEb:near
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN9CGangWars31TerritoryUnderControlPercentageE:byte
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858b10:byte
extern unk_858c4c:byte
extern unk_858ca0:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_863e10:byte
extern unk_86430c:byte
extern unk_864310:byte
extern unk_864314:byte
extern unk_8cdec4:byte
extern unk_8cdec8:byte
extern unk_96917f:byte
extern unk_b791a0:byte
extern unk_b791b0:byte
extern unk_b793dc:byte
extern unk_b79480:byte
extern unk_b79484:byte
extern unk_b79488:byte
extern unk_b79490:byte
extern unk_b7ce50:byte
public _ZN6CStats17UpdateRespectStatEh
public loc_55bc73
public loc_55bca8
public loc_55bce7
public loc_55bd2f
public loc_55bd33
public loc_55bda6
public loc_55bdb7
public loc_55be5e
public loc_55be6b
public loc_55be97
public loc_55bee6
public loc_55bef3
public loc_55bf0d
public loc_55bf17
.text segment byte public use32 'CODE'
_ZN6CStats17UpdateRespectStatEh:
mov al, byte ptr [esp + 4]
sub esp, 010h
test al, al
je short loc_55bc73
mov dword ptr ds:[unk_8cdec8], 0C2C60000h
mov dword ptr ds:[unk_8cdec4], 0C2C60000h
add esp, 010h
ret
loc_55bc73:
fld dword ptr ds:[unk_b79490]
fmul dword ptr ds:[unk_858ee8]
fild dword ptr ds:[unk_b791a0]
fmul dword ptr ds:[unk_858c4c]
fild dword ptr ds:[unk_b791b0]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_55bca8
fstp st(0)
fld dword ptr ds:[fOne]
loc_55bca8:
fxch st(1)
fdiv st(0), st(1)
fmul dword ptr ds:[unk_863e10]
faddp st(2), st(0)
fld dword ptr ds:[unk_b79484]
fmul dword ptr ds:[unk_858b10]
faddp st(2), st(0)
fstp st(0)
fld dword ptr ds:[_ZN9CGangWars31TerritoryUnderControlPercentageE]
fsub dword ptr ds:[unk_858cc4]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_55bce7
fstp st(0)
fld dword ptr ds:[fZero]
loc_55bce7:
fmul dword ptr ds:[unk_864314]
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
fmul dword ptr ds:[g_blendDistInv_]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fild dword ptr [eax + unk_b7ce50]
fmul dword ptr ds:[unk_864310]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_55bd2f
fstp st(0)
db 0C7h,044h,024h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp], 0x3f800000
jmp short loc_55bd33
loc_55bd2f:
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
loc_55bd33:
mov ecx, dword ptr ds:[unk_b793dc]
mov edx, dword ptr ds:[unk_b79488]
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 0Ch], edx
call near ptr _ZN11CTagManager19GetPercentageTaggedEv
lea eax, [eax + eax*4]
shl eax, 1
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[g_blendDistInv_]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr ds:[unk_858c4c]
fmul dword ptr ds:[g_blendDistInv_]
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b10]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b10]
faddp st(1), st(0)
faddp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_55bda6
mov dword ptr [esp + 014h], 0
loc_55bda6:
mov al, byte ptr ds:[unk_96917f]
test al, al
je short loc_55bdb7
mov dword ptr [esp + 014h], 0447A0000h
loc_55bdb7:
fld dword ptr ds:[unk_8cdec8]
push esi
call near ptr __ftol2
fld dword ptr [esp + 018h]
mov esi, eax
call near ptr __ftol2
cmp esi, eax
je near ptr loc_55bf17
mov ecx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_b79480], ecx
call near ptr _ZN6CStats20CheckForStatsMessageEb
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8cdec4]
fnstsw ax
test ah, 041h
je near ptr loc_55be97
fld dword ptr ds:[unk_8cdec8]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jnp near ptr loc_55be97
fld dword ptr ds:[unk_8cdec8]
fcomp dword ptr ds:[unk_86430c]
fnstsw ax
test ah, 044h
jnp short loc_55be6b
fld dword ptr ds:[unk_8cdec4]
fcomp dword ptr ds:[unk_86430c]
fnstsw ax
test ah, 044h
jnp short loc_55be6b
mov esi, dword ptr [esp + 018h]
push esi
push offset unk_8cdec4
call near ptr _ZN6CStats17CheckForThresholdEPff
add esp, 8
test al, al
jne short loc_55be5e
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_55be6b
loc_55be5e:
push esi
push 040h
push 0
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 0Ch
loc_55be6b:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8cdec8]
fnstsw ax
test ah, 041h
jne near ptr loc_55bf0d
mov edx, dword ptr [esp + 018h]
mov ecx, edx
mov dword ptr ds:[unk_8cdec4], edx
mov dword ptr ds:[unk_8cdec8], ecx
pop esi
add esp, 010h
ret
loc_55be97:
fld dword ptr ds:[unk_8cdec8]
fcomp dword ptr ds:[unk_86430c]
fnstsw ax
test ah, 044h
jnp short loc_55bef3
fld dword ptr ds:[unk_8cdec4]
fcomp dword ptr ds:[unk_86430c]
fnstsw ax
test ah, 044h
jnp short loc_55bef3
mov esi, dword ptr [esp + 018h]
push esi
push offset unk_8cdec4
call near ptr _ZN6CStats17CheckForThresholdEPff
add esp, 8
test al, al
jne short loc_55bee6
fld dword ptr ds:[unk_8cdec8]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_55bef3
loc_55bee6:
push esi
push 040h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 0Ch
loc_55bef3:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8cdec8]
fnstsw ax
test ah, 5
jp short loc_55bf0d
mov eax, dword ptr [esp + 018h]
mov dword ptr ds:[unk_8cdec4], eax
loc_55bf0d:
mov ecx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_8cdec8], ecx
loc_55bf17:
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
