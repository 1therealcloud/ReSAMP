.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__Scale_0:near
extern CVector__Scale_1:near
extern CVector__Sub:near
extern TheCamera:byte
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity9IsVisibleEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _vectorOpPlus:near
extern dummy_406D70:near
extern fOne:byte
extern fZero:byte
extern pBoatsplashFx:byte
extern randomf:near
extern sub_50aed0:near
extern unk_85862c:byte
extern unk_858a14:byte
extern unk_858b1c:byte
extern unk_858b40:byte
extern unk_858b8c:byte
extern unk_858bf4:byte
extern unk_858c24:byte
extern unk_858cc4:byte
extern unk_858cd8:byte
extern unk_858f10:byte
extern unk_858f34:byte
extern unk_858fcc:byte
extern unk_859a3c:byte
extern unk_871de0:byte
extern unk_871de4:byte
extern unk_871de8:byte
extern unk_871dec:byte
extern unk_8d3674:byte
extern unk_8d3678:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN8CVehicle14DoBoatSplashesEf
public loc_6dd1bf
public loc_6dd1d0
public loc_6dd1dc
public loc_6dd1df
public loc_6dd24f
public loc_6dd264
public loc_6dd29d
public loc_6dd2a7
public loc_6dd2be
public loc_6dd32d
public loc_6dd37d
public loc_6dd387
public loc_6dd3a7
public loc_6dd3b4
public loc_6dd3d4
public loc_6dd3e1
public loc_6dd440
public loc_6dd6d6
public loc_6dd6d8
public loc_6dd6da
.text segment byte public use32 'CODE'
_ZN8CVehicle14DoBoatSplashesEf:
sub esp, 080h
push esi
mov esi, ecx
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 0Ch]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858cd8]
fnstsw ax
test ah, 041h
jne near ptr loc_6dd6da
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6dd6da
mov ecx, offset TheCamera
call near ptr sub_50aed0
test al, al
jne near ptr loc_6dd6da
mov ecx, esi
call near ptr _ZN7CEntity9IsVisibleEv
test al, al
je near ptr loc_6dd6da
push ebx
mov bl, byte ptr [esi + 03BAh]
cmp bl, 1
push edi
jne short loc_6dd1bf
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 2
jne near ptr loc_6dd6d8
loc_6dd1bf:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6dd1d0
mov ecx, offset unk_b6f02c
loc_6dd1d0:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6dd1dc
add eax, 030h
jmp short loc_6dd1df
loc_6dd1dc:
lea eax, [esi + 4]
loc_6dd1df:
push ecx
push eax
lea ecx, [esp + 060h]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 058h]
mov dword ptr [esp + 060h], 0
call near ptr CVector__Magnitude
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858a14]
fnstsw ax
test ah, 5
jp near ptr loc_6dd6d8
fld dword ptr [esp + 014h]
mov edi, 01CCh
cmp word ptr [esi + 022h], di
fsqrt
fmul dword ptr ds:[unk_871de0]
fmul dword ptr [esp + 090h]
jne short loc_6dd24f
fmul dword ptr ds:[unk_871de8]
fcom dword ptr ds:[unk_871dec]
fnstsw ax
test ah, 041h
jne short loc_6dd264
fstp st(0)
fld dword ptr ds:[unk_871dec]
jmp short loc_6dd264
loc_6dd24f:
fcom dword ptr ds:[unk_871de4]
fnstsw ax
test ah, 041h
jne short loc_6dd264
fstp st(0)
fld dword ptr ds:[unk_871de4]
loc_6dd264:
fcom dword ptr ds:[unk_858fcc]
fnstsw ax
test ah, 041h
jne near ptr loc_6dd6d6
cmp bl, 1
fmul dword ptr ds:[unk_858f34]
fstp dword ptr [esp + 0Ch]
jne short loc_6dd2a7
fld dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6dd29d
fstp dword ptr [esp + 0Ch]
jmp short loc_6dd2a7
loc_6dd29d:
fstp st(0)
mov dword ptr [esp + 0Ch], 03F800000h
loc_6dd2a7:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
cmp al, 040h
mov bl, al
jb short loc_6dd2be
mov bl, 040h
loc_6dd2be:
fld dword ptr [esp + 0Ch]
push 03F99999Ah
fmul dword ptr ds:[unk_85862c]
push 03F4CCCCDh
fst dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858f34]
fstp dword ptr [esp + 020h]
call near ptr randomf
fld dword ptr [esp + 014h]
add esp, 8
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr ds:[unk_858c24]
fmulp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_6dd32d
fld dword ptr ds:[unk_858a14]
movzx edx, bl
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858f10]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov bl, al
loc_6dd32d:
push 03F800000h
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 08Ch]
call near ptr _ZN11FxPrtMult_cC2Efffffff
movzx eax, bl
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6dd37d
fstp dword ptr [esp + 07Ch]
jmp short loc_6dd387
loc_6dd37d:
fstp st(0)
mov dword ptr [esp + 07Ch], 03F800000h
loc_6dd387:
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b1c]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6dd3a7
fstp dword ptr [esp + 080h]
jmp short loc_6dd3b4
loc_6dd3a7:
fstp st(0)
mov dword ptr [esp + 080h], 03F800000h
loc_6dd3b4:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858cc4]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6dd3d4
fstp dword ptr [esp + 088h]
jmp short loc_6dd3e1
loc_6dd3d4:
fstp st(0)
mov dword ptr [esp + 088h], 03F800000h
loc_6dd3e1:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 04Ch], ecx
mov ecx, esi
mov dword ptr [esp + 050h], edx
mov dword ptr [esp + 054h], eax
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr ds:[fZero]
add eax, 0Ch
cmp word ptr [esi + 022h], di
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 05Ch], edx
mov dword ptr [esp + 060h], eax
mov dword ptr [esp + 0Ch], 03F333333h
jne short loc_6dd440
mov ecx, dword ptr ds:[unk_8d3678]
fstp st(0)
fld dword ptr ds:[unk_8d3674]
mov dword ptr [esp + 0Ch], ecx
loc_6dd440:
fld dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [esp + 0Ch]
lea edx, [esp + 01Ch]
push edx
push eax
fstp dword ptr [esp + 024h]
lea eax, [esp + 054h]
fld dword ptr [esp + 064h]
push eax
fmul dword ptr ds:[unk_858b8c]
fst dword ptr [esp + 024h]
fstp dword ptr [esp + 02Ch]
fmul dword ptr [esp + 060h]
fst dword ptr [esp + 01Ch]
fstp dword ptr [esp + 030h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
add eax, 010h
fchs
push 03F99999Ah
fstp dword ptr [esp + 05Ch]
push 03F4CCCCDh
fld dword ptr [eax + 4]
fchs
fstp dword ptr [esp + 064h]
fld dword ptr [eax + 8]
fchs
fstp dword ptr [esp + 068h]
call near ptr randomf
fstp dword ptr [esp + 010h]
add esp, 010h
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 06Ch]
push edx
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax]
mov edi, dword ptr [esi + 014h]
mov dword ptr [esp + 040h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 044h], edx
mov eax, dword ptr [eax + 8]
push 03F333333h
push 03E99999Ah
mov dword ptr [esp + 050h], eax
call near ptr randomf
fstp dword ptr [esp + 010h]
add esp, 010h
lea ecx, [esp + 068h]
push edi
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 038h]
call near ptr dummy_406D70
mov edi, dword ptr [esi + 014h]
push 03F99999Ah
push 03F4CCCCDh
call near ptr randomf
fstp dword ptr [esp + 4]
add esp, 4
add edi, 020h
lea edx, [esp + 068h]
push edi
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 038h]
call near ptr _vectorOpPlus
mov edi, dword ptr [esp + 014h]
push edi
lea ecx, [esp + 038h]
call near ptr CVector__Scale_1
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea eax, [esp + 080h]
push eax
push 0
lea ecx, [esp + 04Ch]
push ecx
mov ecx, dword ptr ds:[pBoatsplashFx]
lea edx, [esp + 038h]
push edx
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
fld dword ptr [esp + 058h]
mov eax, dword ptr [esp + 018h]
fmul dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 028h]
lea edx, [esp + 028h]
push edx
push eax
lea eax, [esp + 06Ch]
push eax
mov dword ptr [esp + 03Ch], ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 034h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
add eax, 010h
fchs
push 03F99999Ah
fstp dword ptr [esp + 068h]
push 03F4CCCCDh
fld dword ptr [eax + 4]
fchs
fstp dword ptr [esp + 070h]
fld dword ptr [eax + 8]
fchs
fstp dword ptr [esp + 074h]
call near ptr randomf
fstp dword ptr [esp + 010h]
add esp, 010h
lea ecx, [esp + 05Ch]
push ecx
lea edx, [esp + 06Ch]
push edx
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax]
mov ebx, dword ptr [esi + 014h]
mov dword ptr [esp + 04Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 050h], edx
mov eax, dword ptr [eax + 8]
push 03F333333h
push 03E99999Ah
mov dword ptr [esp + 05Ch], eax
call near ptr randomf
fstp dword ptr [esp + 010h]
add esp, 010h
lea ecx, [esp + 068h]
push ebx
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 044h]
call near ptr _vectorOpPlus
mov esi, dword ptr [esi + 014h]
push 03F99999Ah
push 03F4CCCCDh
call near ptr randomf
fstp dword ptr [esp + 4]
add esp, 4
add esi, 020h
lea edx, [esp + 068h]
push esi
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 044h]
call near ptr _vectorOpPlus
push edi
lea ecx, [esp + 044h]
call near ptr CVector__Scale_1
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea eax, [esp + 080h]
push eax
push 0
lea ecx, [esp + 058h]
push ecx
mov ecx, dword ptr ds:[pBoatsplashFx]
lea edx, [esp + 044h]
push edx
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
pop edi
pop ebx
pop esi
add esp, 080h
ret 4
loc_6dd6d6:
fstp st(0)
loc_6dd6d8:
pop edi
pop ebx
loc_6dd6da:
pop esi
add esp, 080h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
