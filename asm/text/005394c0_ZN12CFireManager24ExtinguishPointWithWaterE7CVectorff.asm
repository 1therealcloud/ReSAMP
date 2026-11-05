.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern _rand:near
extern fZero:byte
extern pSmokeII_3_expandFx:byte
extern unk_858b38:byte
extern unk_858b4c:byte
extern unk_858c58:byte
public _ZN12CFireManager24ExtinguishPointWithWaterE7CVectorff
public loc_5394d4
public loc_53968f
public loc_5396af
public loc_5396b1
.text segment byte public use32 'CODE'
_ZN12CFireManager24ExtinguishPointWithWaterE7CVectorff:
sub esp, 04Ch
push ebx
push ebp
push esi
push edi
xor dl, dl
lea esi, [ecx + 01Ch]
mov dword ptr [esp + 010h], 03Ch
loc_5394d4:
mov al, byte ptr [esi - 01Ch]
test al, 1
lea edi, [esi - 01Ch]
je near ptr loc_5396b1
fld dword ptr [esp + 068h]
lea ebx, [esi - 018h]
fsub dword ptr [esi - 010h]
fld dword ptr [esp + 064h]
fsub dword ptr [esi - 014h]
fld dword ptr [esp + 060h]
fsub dword ptr [ebx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 06Ch]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne near ptr loc_5396b1
fld dword ptr [esp + 070h]
mov eax, dword ptr [esi]
fmul dword ptr ds:[unk_858b38]
mov ecx, ebx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
fsubr dword ptr [esi]
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esi]
call near ptr _rand
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _rand
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
call near ptr _rand
push 03ECCCCCDh
and eax, 0FFh
push 0
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
push 03F400000h
push 03F19999Ah
push 03F800000h
fmul dword ptr ds:[unk_858b4c]
push 03F800000h
push 03F800000h
lea ecx, [esp + 05Ch]
fadd dword ptr [esp + 040h]
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 03F4CCCCDh
fstp dword ptr [esp + 040h]
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 03FB33333h
call near ptr _ZN11FxPrtMult_cC2Efffffff
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea edx, [esp + 050h]
push edx
push 0
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 038h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea edx, [esp + 050h]
push edx
push 0
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 038h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
mov al, byte ptr [edi]
or al, 8
fld dword ptr [esi]
mov byte ptr [edi], al
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_53968f
mov ecx, edi
call near ptr _ZN5CFire10ExtinguishEv
jmp short loc_5396af
loc_53968f:
fld dword ptr [esi]
call near ptr __ftol2
fld dword ptr [esp + 018h]
mov ebp, eax
call near ptr __ftol2
cmp eax, ebp
je short loc_5396af
push 0
push ebx
mov ecx, edi
call near ptr _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag
loc_5396af:
mov dl, 1
loc_5396b1:
mov eax, dword ptr [esp + 010h]
add esi, 028h
dec eax
mov dword ptr [esp + 010h], eax
jne near ptr loc_5394d4
pop edi
pop esi
test dl, dl
pop ebp
setne al
pop ebx
add esp, 04Ch
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
