.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEvent_85B488__ctor:near
extern _CEvent_85B488__destructor:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _eh_handler_7295e0:near
extern fZero:byte
extern pSmokeII_3_expandFx:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c80:byte
extern unk_858ee4:byte
extern unk_872a28:byte
extern unk_872a2c:byte
public _ZN12CWaterCannon8PushPedsEv
public loc_729640
public loc_729660
public loc_729675
public loc_729688
public loc_72969b
public loc_7296b0
public loc_7296c5
public loc_7296f0
public loc_729730
public loc_72974b
public loc_729766
public loc_729782
public loc_72979e
public loc_7297b9
public loc_7297bc
public loc_7297d0
public loc_7297ef
public loc_7297f6
public loc_729803
public loc_72980a
public loc_729817
public loc_72981e
public loc_72982b
public loc_729834
public loc_729839
public loc_72983c
public loc_729937
public loc_729939
public loc_72996b
public loc_72996d
public loc_729979
public loc_72997c
public loc_729ae7
public loc_729aeb
public loc_729b01
public loc_729b09
.text segment byte public use32 'CODE'
_ZN12CWaterCannon8PushPedsEv:
push -1
push offset _eh_handler_7295e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0BCh
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 024h], 0461C4000h
mov dword ptr [esp + 030h], 0C61C4000h
mov dword ptr [esp + 02Ch], 0461C4000h
mov dword ptr [esp + 020h], 0C61C4000h
mov dword ptr [esp + 018h], 0461C4000h
mov dword ptr [esp + 028h], 0C61C4000h
xor edx, edx
lea ecx, [edi + 010h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_729640:
mov al, byte ptr [edi + edx*1 + 030Ch]
test al, al
je short loc_7296c5
fld dword ptr [esp + 024h]
fcomp dword ptr [ecx - 4]
fnstsw ax
test ah, 5
jnp short loc_729660
mov eax, dword ptr [ecx - 4]
mov dword ptr [esp + 024h], eax
loc_729660:
fld dword ptr [esp + 030h]
fcomp dword ptr [ecx - 4]
fnstsw ax
test ah, 041h
je short loc_729675
mov eax, dword ptr [ecx - 4]
mov dword ptr [esp + 030h], eax
loc_729675:
fld dword ptr [esp + 02Ch]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jnp short loc_729688
mov eax, dword ptr [ecx]
mov dword ptr [esp + 02Ch], eax
loc_729688:
fld dword ptr [esp + 020h]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
je short loc_72969b
mov eax, dword ptr [ecx]
mov dword ptr [esp + 020h], eax
loc_72969b:
fld dword ptr [esp + 018h]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jnp short loc_7296b0
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 018h], eax
loc_7296b0:
fld dword ptr [esp + 028h]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
je short loc_7296c5
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 028h], eax
loc_7296c5:
inc edx
add ecx, 0Ch
cmp edx, 020h
jl near ptr loc_729640
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [ebp + 8]
test edx, edx
mov dword ptr [esp + 064h], ebp
je near ptr loc_729b09
mov ebx, edx
imul ebx, ebx, 07C4h
nop
loc_7296f0:
mov ecx, dword ptr [ebp + 4]
mov al, byte ptr [edx + ecx*1 - 1]
dec edx
sub ebx, 07C4h
test al, al
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 060h], ebx
js near ptr loc_729b01
mov esi, dword ptr [ebp]
add esi, ebx
je near ptr loc_729b01
test byte ptr [esi + 01Ch], 1
je near ptr loc_729b01
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_729730
lea eax, [esi + 4]
loc_729730:
fld dword ptr [eax]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne near ptr loc_729b01
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_72974b
lea eax, [esi + 4]
loc_72974b:
fld dword ptr [eax]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 5
jp near ptr loc_729b01
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_729766
lea eax, [esi + 4]
loc_729766:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_729b01
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_729782
lea eax, [esi + 4]
loc_729782:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp near ptr loc_729b01
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_72979e
lea eax, [esi + 4]
loc_72979e:
fld dword ptr [eax + 8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_729b01
test ecx, ecx
je short loc_7297b9
add ecx, 030h
jmp short loc_7297bc
loc_7297b9:
lea ecx, [esi + 4]
loc_7297bc:
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp near ptr loc_729b01
xor ebp, ebp
loc_7297d0:
mov al, byte ptr [edi + ebp*1 + 030Ch]
test al, al
je near ptr loc_729aeb
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_7297ef
lea edx, [eax + 030h]
mov dword ptr [esp + 010h], edx
jmp short loc_7297f6
loc_7297ef:
lea ecx, [esi + 4]
mov dword ptr [esp + 010h], ecx
loc_7297f6:
test eax, eax
je short loc_729803
lea edx, [eax + 030h]
mov dword ptr [esp + 014h], edx
jmp short loc_72980a
loc_729803:
lea ecx, [esi + 4]
mov dword ptr [esp + 014h], ecx
loc_72980a:
test eax, eax
je short loc_729817
lea edx, [eax + 030h]
mov dword ptr [esp + 034h], edx
jmp short loc_72981e
loc_729817:
lea ecx, [esi + 4]
mov dword ptr [esp + 034h], ecx
loc_72981e:
test eax, eax
lea ebx, [eax + 030h]
jne short loc_729834
lea ebx, [esi + 4]
lea edx, [esi + 4]
loc_72982b:
test eax, eax
je short loc_729839
add eax, 030h
jmp short loc_72983c
loc_729834:
lea edx, [eax + 030h]
jmp short loc_72982b
loc_729839:
lea eax, [esi + 4]
loc_72983c:
lea ecx, [ebp + ebp*2]
fld dword ptr [edi + ecx*4 + 014h]
lea edi, [edi + ecx*4]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 014h]
fld dword ptr [edi + 014h]
lea ecx, [edi + 0Ch]
fsub dword ptr [edx + 8]
mov edx, dword ptr [esp + 034h]
fmulp st(1), st(0)
fld dword ptr [edi + 010h]
fsub dword ptr [ebx + 4]
fld dword ptr [edi + 010h]
fsub dword ptr [edx + 4]
mov edx, dword ptr [esp + 010h]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [ecx]
fsub dword ptr [eax]
fld dword ptr [ecx]
fsub dword ptr [edx]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp near ptr loc_729ae7
mov edx, dword ptr [esp + 01Ch]
lea eax, [ebp + ebp*2 + 063h]
lea ebp, [edx + eax*4]
push ebp
push ecx
lea ecx, [esp + 0B0h]
call near ptr CEvent_85B488__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 0ACh]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0DCh], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
and dword ptr [esi + 046Ch], 0FFFFFFFCh
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
sub esp, 0Ch
mov dword ptr [esp + 054h], 0
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esp + 05Ch], edx
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 058h], 0
mov edx, dword ptr [esp + 058h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr ds:[unk_872a28]
fmul dword ptr [ebp]
fsub dword ptr [esi + 044h]
fmul dword ptr ds:[unk_872a2c]
fld st(0)
fmul dword ptr [ebp]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_729937
fadd dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
jmp short loc_729939
loc_729937:
fstp st(0)
loc_729939:
fld dword ptr ds:[unk_872a28]
fmul dword ptr [edi + 0190h]
fsub dword ptr [esi + 048h]
fmul dword ptr ds:[unk_872a2c]
fld st(0)
fmul dword ptr [edi + 0190h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_72996b
fadd dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
jmp short loc_72996d
loc_72996b:
fstp st(0)
loc_72996d:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_729979
add eax, 030h
jmp short loc_72997c
loc_729979:
lea eax, [esi + 4]
loc_72997c:
fld dword ptr [esi + 04Ch]
mov edx, dword ptr [eax]
fmul dword ptr ds:[unk_858c24]
push 03E4CCCCDh
fld dword ptr [esi + 048h]
mov dword ptr [esp + 06Ch], edx
fmul dword ptr ds:[unk_858c24]
mov ecx, dword ptr [eax + 4]
fld dword ptr [esi + 044h]
push 0
fmul dword ptr ds:[unk_858c24]
mov dword ptr [esp + 074h], ecx
mov edx, dword ptr [eax + 8]
push 03F400000h
fstp dword ptr [esp + 060h]
mov eax, dword ptr [esp + 060h]
push 03F19999Ah
fstp dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 068h]
mov dword ptr [esp + 080h], edx
fstp dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 06Ch]
fld dword ptr [esi + 04Ch]
mov dword ptr [esp + 094h], ecx
fmul dword ptr ds:[unk_858ee4]
push 03F800000h
fld dword ptr [esi + 048h]
mov dword ptr [esp + 094h], eax
fmul dword ptr ds:[unk_858ee4]
mov dword ptr [esp + 09Ch], edx
fld dword ptr [esi + 044h]
push 03F800000h
fmul dword ptr ds:[unk_858ee4]
push 03F800000h
fxch st(2)
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [esp + 060h], ecx
mov eax, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 058h]
mov edx, dword ptr [esp + 058h]
mov dword ptr [esp + 098h], ecx
lea ecx, [esp + 0A8h]
mov dword ptr [esp + 05Ch], eax
mov dword ptr [esp + 090h], edx
mov dword ptr [esp + 094h], eax
call near ptr _ZN11FxPrtMult_cC2Efffffff
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea edx, [esp + 09Ch]
push edx
push 0
lea eax, [esp + 098h]
push eax
lea ecx, [esp + 084h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea edx, [esp + 09Ch]
push edx
push 0
lea eax, [esp + 08Ch]
push eax
lea ecx, [esp + 084h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
lea ecx, [esp + 0A8h]
mov ebp, 020h
mov dword ptr [esp + 0D4h], 0FFFFFFFFh
call near ptr _CEvent_85B488__destructor
loc_729ae7:
mov edi, dword ptr [esp + 01Ch]
loc_729aeb:
inc ebp
cmp ebp, 020h
jl near ptr loc_7297d0
mov edx, dword ptr [esp + 038h]
mov ebp, dword ptr [esp + 064h]
mov ebx, dword ptr [esp + 060h]
loc_729b01:
test edx, edx
jne near ptr loc_7296f0
loc_729b09:
mov ecx, dword ptr [esp + 0CCh]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0C8h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
