.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN11FxPrtMult_cC2Ev:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _rand:near
extern g_blendDistInv_:byte
extern pSmokeII_3_expandFx:byte
extern unk_858c7c:byte
public _ZN7CObject12DoBurnEffectEv
public loc_59fbe0
public loc_59fcf2
.text segment byte public use32 'CODE'
_ZN7CObject12DoBurnEffectEv:
sub esp, 078h
push ebx
mov ebx, ecx
movsx eax, word ptr [ebx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov edx, eax
mov ecx, dword ptr [edx]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
add eax, 0Ch
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 028h]
mov dword ptr [esp + 020h], ecx
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 014h]
fst dword ptr [esp + 4]
fmul dword ptr [esp + 8]
fmul dword ptr [esp + 0Ch]
fmul dword ptr [ebx + 0178h]
fmul dword ptr ds:[g_blendDistInv_]
call near ptr __ftol2
test eax, eax
jle near ptr loc_59fcf2
push ebp
push esi
push edi
mov ebp, eax
jmp short loc_59fbe0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_59fbe0:
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 02Ch]
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 014h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 030h]
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
mov eax, dword ptr [ebx + 014h]
lea ecx, [esp + 02Ch]
push ecx
fmul dword ptr ds:[unk_858c7c]
push eax
lea edx, [esp + 04Ch]
push edx
fmul dword ptr [esp + 024h]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 040h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 038h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 03Ch], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
lea ecx, [esp + 050h]
mov dword ptr [esp + 034h], eax
call near ptr _ZN11FxPrtMult_cC2Ev
push 03ECCCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
push 0
push 0
push 0
lea ecx, [esp + 088h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
push 0
push 03F19999Ah
push 03F99999Ah
mov esi, eax
push 0BF800000h
mov ecx, 7
lea edi, [esp + 060h]
rep movsd
lea ecx, [esp + 060h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
push 0
lea edx, [esp + 050h]
push edx
lea eax, [esp + 048h]
push eax
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 060h], 03CA3D70Ah
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec ebp
jne near ptr loc_59fbe0
pop edi
pop esi
pop ebp
loc_59fcf2:
pop ebx
add esp, 078h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
