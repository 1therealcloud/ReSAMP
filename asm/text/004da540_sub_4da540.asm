.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN8CAESound11SetPositionE7CVector:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858b1c:byte
extern unk_858b3c:byte
extern unk_858c98:byte
extern unk_858f34:byte
extern unk_858fc4:byte
extern unk_85f09c:byte
extern unk_85f0a0:byte
extern unk_8ad914:byte
public sub_4da540
public loc_4da5da
public loc_4da5ec
public loc_4da60d
public loc_4da612
public loc_4da620
public loc_4da67c
public loc_4da685
public loc_4da69f
public loc_4da6a5
public loc_4da6e0
public loc_4da6ee
public loc_4da70b
public loc_4da741
public loc_4da77b
public loc_4da79f
public loc_4da7a4
public loc_4da7a6
public loc_4da7d2
public loc_4da7f6
public loc_4da7fb
public loc_4da7fd
.text segment byte public use32 'CODE'
sub_4da540:
mov dl, byte ptr [esp + 010h]
sub esp, 0Ch
cmp dl, 03Fh
push ebx
mov bl, byte ptr [esp + 024h]
push esi
jne near ptr loc_4da612
cmp bl, 03Fh
jne near ptr loc_4da60d
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
fld dword ptr [edx + 044h]
fsub dword ptr [ecx + 044h]
fld dword ptr [edx + 048h]
fsub dword ptr [ecx + 048h]
fld dword ptr [edx + 04Ch]
fsub dword ptr [ecx + 04Ch]
fld dword ptr [edx + 050h]
fsub dword ptr [ecx + 050h]
fld dword ptr [edx + 054h]
fsub dword ptr [ecx + 054h]
fld dword ptr [edx + 058h]
fsub dword ptr [ecx + 058h]
fstp dword ptr [esp + 010h]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_4da5da
fld dword ptr [edx + 044h]
fsub dword ptr [ecx + 044h]
fld dword ptr [edx + 048h]
fsub dword ptr [ecx + 048h]
fld dword ptr [edx + 04Ch]
fsub dword ptr [ecx + 04Ch]
jmp short loc_4da5ec
loc_4da5da:
fld dword ptr [edx + 050h]
fsub dword ptr [ecx + 050h]
fld dword ptr [edx + 054h]
fsub dword ptr [ecx + 054h]
fld dword ptr [edx + 058h]
fsub dword ptr [ecx + 058h]
loc_4da5ec:
fld st(0)
mov dl, byte ptr [esp + 024h]
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
jmp near ptr loc_4da6a5
loc_4da60d:
cmp bl, 03Eh
jne short loc_4da620
loc_4da612:
cmp bl, 03Fh
jne near ptr loc_4da69f
cmp dl, 03Eh
je short loc_4da69f
loc_4da620:
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [ecx + 04Ch]
mov eax, dword ptr [ecx + 050h]
fld dword ptr [ecx + 048h]
mov dword ptr [esp + 024h], eax
fld dword ptr [ecx + 044h]
fld dword ptr [ecx + 058h]
fld dword ptr [ecx + 054h]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_4da67c
fld dword ptr [ecx + 04Ch]
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
jmp short loc_4da685
loc_4da67c:
fld dword ptr [ecx + 058h]
fld dword ptr [ecx + 054h]
fld dword ptr [ecx + 050h]
loc_4da685:
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
jmp short loc_4da6a5
loc_4da69f:
fld dword ptr ds:[fZero]
loc_4da6a5:
movzx ecx, dl
shl ecx, 4
movzx edx, bl
fild dword ptr [ecx + unk_8ad914]
shl edx, 4
fimul dword ptr [edx + unk_8ad914]
fmulp st(1), st(0)
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_858b3c]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4da6e0
fstp st(0)
fld dword ptr ds:[fOne]
loc_4da6e0:
mov al, byte ptr [esp + 034h]
test al, al
je short loc_4da6ee
fmul dword ptr ds:[unk_85f0a0]
loc_4da6ee:
fld dword ptr ds:[unk_85f09c]
fmul st(0), st(1)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4da70b
fstp st(0)
fld dword ptr ds:[fOne]
loc_4da70b:
fldlg2
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
fxch st(1)
movsx ecx, byte ptr [eax + 074h]
mov dword ptr [esp + 024h], ecx
fyl2x
fmul dword ptr ds:[g_blendDist_]
fiadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fcom dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
je short loc_4da741
fstp st(0)
fld dword ptr ds:[unk_858f34]
loc_4da741:
fmul dword ptr ds:[unk_858c98]
mov ecx, dword ptr [esp + 018h]
fstp dword ptr [esp + 028h]
fld dword ptr [ecx + 014h]
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4da77b
fadd dword ptr ds:[fOne]
fcom dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jnp short loc_4da79f
fstp st(0)
fld dword ptr [esp + 024h]
fstp dword ptr [ecx + 014h]
jmp short loc_4da7a6
loc_4da77b:
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4da7a4
fsub dword ptr ds:[fOne]
fcom dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
je short loc_4da79f
fstp st(0)
fld dword ptr [esp + 024h]
loc_4da79f:
fstp dword ptr [ecx + 014h]
jmp short loc_4da7a6
loc_4da7a4:
fstp st(0)
loc_4da7a6:
fld dword ptr [ecx + 01Ch]
fld dword ptr [esp + 028h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4da7d2
fadd dword ptr ds:[unk_858b1c]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jnp short loc_4da7f6
fstp st(0)
fld dword ptr [esp + 028h]
fstp dword ptr [ecx + 01Ch]
jmp short loc_4da7fd
loc_4da7d2:
fld dword ptr [esp + 028h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4da7fb
fsub dword ptr ds:[unk_858b1c]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
je short loc_4da7f6
fstp st(0)
fld dword ptr [esp + 028h]
loc_4da7f6:
fstp dword ptr [ecx + 01Ch]
jmp short loc_4da7fd
loc_4da7fb:
fstp st(0)
loc_4da7fd:
mov edx, dword ptr [esp + 030h]
mov esi, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], edx
call near ptr _ZN8CAESound11SetPositionE7CVector
pop esi
pop ebx
add esp, 0Ch
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
