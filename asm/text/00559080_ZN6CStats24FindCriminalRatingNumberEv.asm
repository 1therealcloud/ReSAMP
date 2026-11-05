.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCheat19m_bHasPlayerCheatedE:byte
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern __ftol2:near
extern fZero:byte
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858b3c:byte
extern unk_858b58:byte
extern unk_858c4c:byte
extern unk_858ca4:byte
extern unk_b79010:byte
extern unk_b79018:byte
extern unk_b79020:byte
extern unk_b79034:byte
extern unk_b7903c:byte
extern unk_b79044:byte
extern unk_b7907c:byte
extern unk_b79080:byte
extern unk_b79084:byte
extern unk_b79098:byte
extern unk_b7909c:byte
extern unk_b790e4:byte
extern unk_b79384:byte
extern unk_b7ce50:byte
public _ZN6CStats24FindCriminalRatingNumberEv
public loc_55913e
public loc_559168
public loc_55916c
public loc_55919c
public loc_5591cf
.text segment byte public use32 'CODE'
_ZN6CStats24FindCriminalRatingNumberEv:
push ecx
fild dword ptr ds:[unk_b790e4]
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fild dword ptr ds:[unk_b79034]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce50]
fmul dword ptr ds:[unk_858b3c]
mov eax, 068DB8BADh
imul ecx
fsubp st(1), st(0)
fild dword ptr ds:[unk_b7903c]
sar edx, 0Bh
fmul dword ptr ds:[unk_858b3c]
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
fsubp st(1), st(0)
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fild dword ptr ds:[unk_b7909c]
fild dword ptr ds:[unk_b79098]
faddp st(1), st(0)
fmul dword ptr ds:[unk_85862c]
faddp st(1), st(0)
db 0DAh,044h,024h,00h ; fiadd dword ptr [esp]
fild dword ptr ds:[unk_b79010]
fmul dword ptr ds:[unk_858ca4]
faddp st(1), st(0)
fild dword ptr ds:[unk_b79084]
faddp st(1), st(0)
fild dword ptr ds:[unk_b79080]
faddp st(1), st(0)
fild dword ptr ds:[unk_b7907c]
faddp st(1), st(0)
call near ptr __ftol2
mov ecx, eax
mov al, byte ptr ds:[_ZN6CCheat19m_bHasPlayerCheatedE]
test al, al
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
jne short loc_55913e
fild dword ptr ds:[unk_b79044]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_55913e
xor edx, edx
test ecx, ecx
setle dl
dec edx
and ecx, edx
jmp short loc_559168
loc_55913e:
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fild dword ptr ds:[unk_b79044]
fmul dword ptr ds:[unk_85862c]
fsubp st(1), st(0)
call near ptr __ftol2
mov ecx, eax
cmp ecx, 0FFFFD8F0h
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
jg short loc_55916c
mov ecx, 0FFFFD8F0h
loc_559168:
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
loc_55916c:
fild dword ptr ds:[unk_b79018]
fcom dword ptr ds:[unk_858628]
fnstsw ax
test ah, 041h
jne short loc_55919c
fild dword ptr ds:[unk_b79020]
fdiv st(0), st(1)
fmul dword ptr ds:[unk_858b58]
db 0DAh,044h,024h,00h ; fiadd dword ptr [esp]
call near ptr __ftol2
mov ecx, eax
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
loc_55919c:
fstp st(0)
fld dword ptr ds:[unk_b79384]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_5591cf
fld dword ptr ds:[_ZN6CStats14StatTypesFloatE]
fdiv dword ptr ds:[unk_b79384]
fmul dword ptr ds:[unk_858c4c]
db 0DAh,044h,024h,00h ; fiadd dword ptr [esp]
add esp, 4
jmp near ptr __ftol2
loc_5591cf:
mov eax, ecx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
