.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern _ZN10FxPrimBP_c11GetRWMatrixEP11RwMatrixTag:near
extern _ZN11FxEmitter_c14CreateParticleEP14EmissionInfo_tP11RwMatrixTagP5RwV3dfP11FxPrtMult_cfh:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern _ZN11FxPrtMult_cC2Ev:near
extern _ZN15FxInfoManager_c19ProcessEmissionInfoEfffhP14EmissionInfo_t:near
extern _ZN8CWeather4RainE:byte
extern _ZN8CWeather4WindE:byte
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern g_fxMan:byte
extern unk_858cdc:byte
extern unk_85a7d4:byte
public _ZN11FxEmitter_c15CreateParticlesEff
public loc_4a4273
public loc_4a4289
public loc_4a42a0
public loc_4a4377
public loc_4a4385
public loc_4a43c2
public loc_4a4418
public loc_4a4447
.text segment byte public use32 'CODE'
_ZN11FxEmitter_c15CreateParticlesEff:
sub esp, 08Ch
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 8]
xor edx, edx
mov dl, byte ptr [eax + 052h]
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 028h]
push ecx
mov ecx, dword ptr [eax + 0Ch]
mov eax, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 0A0h]
push ecx
mov ecx, dword ptr [ebx + 4]
push edx
push eax
add ecx, 02Ch
call near ptr _ZN15FxInfoManager_c19ProcessEmissionInfoEfffhP14EmissionInfo_t
mov ecx, dword ptr [ebx + 8]
movzx edx, word ptr [ecx + 05Eh]
mov eax, dword ptr [ebx + 4]
mov dword ptr [esp + 4], edx
movzx edx, word ptr [eax + 038h]
fild dword ptr [esp + 4]
movzx eax, word ptr [eax + 03Ah]
fmul dword ptr ds:[unk_858cdc]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr [esp + 8]
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr [esp + 4]
fld dword ptr [ecx + 058h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_4a4273
fld dword ptr ds:[fOne]
jmp short loc_4a42a0
loc_4a4273:
fld dword ptr [ecx + 058h]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_4a4289
fld dword ptr ds:[fZero]
jmp short loc_4a42a0
loc_4a4289:
fld dword ptr [ecx + 058h]
fsub dword ptr [esp + 8]
fld dword ptr [esp + 4]
fsub dword ptr [esp + 8]
fdivp st(1), st(0)
fsubr dword ptr ds:[fOne]
loc_4a42a0:
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fmul st(0), st(2)
fadd dword ptr [ebx + 010h]
fstp dword ptr [esp + 4]
mov ecx, dword ptr [esp + 4]
fstp st(0)
mov dword ptr [ebx + 010h], ecx
fstp st(0)
fld dword ptr ds:[_ZN8CWeather4WindE]
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jnp near ptr loc_4a4447
fld dword ptr ds:[_ZN8CWeather4WindE]
fcomp dword ptr [esp + 084h]
fnstsw ax
test ah, 041h
je near ptr loc_4a4447
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr [esp + 088h]
fnstsw ax
test ah, 5
jnp near ptr loc_4a4447
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr [esp + 08Ch]
fnstsw ax
test ah, 041h
je near ptr loc_4a4447
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp near ptr loc_4a4447
push ebp
push esi
push edi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ecx, offset g_fxMan
mov ebp, eax
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov edx, dword ptr [ebx + 8]
add edx, 010h
mov edi, eax
push edx
mov dword ptr [esp + 014h], edi
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [eax + 0Ch]
add esp, 4
test ecx, ecx
jne short loc_4a4377
lea esi, [eax + 010h]
mov ecx, 010h
rep movsd
mov edi, dword ptr [esp + 010h]
jmp short loc_4a4385
loc_4a4377:
push ecx
add eax, 010h
push eax
push edi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
loc_4a4385:
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ecx, dword ptr [ebx + 4]
mov esi, eax
push esi
call near ptr _ZN10FxPrimBP_c11GetRWMatrixEP11RwMatrixTag
push edi
push esi
push ebp
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
push esi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
fld dword ptr [ebx + 010h]
xor esi, esi
mov dword ptr [esp + 010h], esi
call near ptr __ftol2
test eax, eax
jle short loc_4a4418
loc_4a43c2:
lea ecx, [esp + 018h]
call near ptr _ZN11FxPrtMult_cC2Ev
fild dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 8]
xor ecx, ecx
fdiv dword ptr [ebx + 010h]
mov cl, byte ptr [eax + 062h]
shr cl, 1
lea edx, [esp + 018h]
lea eax, [esp + 034h]
and ecx, 0FFFFFF01h
push ecx
push 03F99999Ah
push edx
push ecx
mov ecx, ebx
fmul dword ptr [esp + 0B4h]
fstp dword ptr [esp]
push 0
push ebp
push eax
call near ptr _ZN11FxEmitter_c14CreateParticleEP14EmissionInfo_tP11RwMatrixTagP5RwV3dfP11FxPrtMult_cfh
fld dword ptr [ebx + 010h]
inc esi
mov dword ptr [esp + 010h], esi
call near ptr __ftol2
cmp esi, eax
jl short loc_4a43c2
loc_4a4418:
fld dword ptr [ebx + 010h]
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
push edi
mov ecx, offset g_fxMan
fsubr dword ptr [ebx + 010h]
fstp dword ptr [ebx + 010h]
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
push ebp
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
pop edi
pop esi
pop ebp
loc_4a4447:
pop ebx
add esp, 08Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
