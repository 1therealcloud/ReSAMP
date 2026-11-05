.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4Fx_c12GetFxQualityEv:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern g_fx:byte
extern unk_858628:byte
extern unk_858b14:byte
public _ZN10FxSystem_c11AddParticleEP11RwMatrixTagP5RwV3dfP11FxPrtMult_cfffh
public loc_4aa581
public loc_4aa595
public loc_4aa5be
public loc_4aa5d4
public loc_4aa608
.text segment byte public use32 'CODE'
_ZN10FxSystem_c11AddParticleEP11RwMatrixTagP5RwV3dfP11FxPrtMult_cfffh:
push ecx
push esi
push edi
mov edi, ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov ecx, offset g_fx
mov esi, eax
call near ptr _ZN4Fx_c12GetFxQualityEv
test eax, eax
jne short loc_4aa581
cmp esi, 032h
jl near ptr loc_4aa608
loc_4aa581:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 1
jne short loc_4aa595
cmp esi, 019h
jl short loc_4aa608
loc_4aa595:
fld dword ptr [esp + 024h]
mov dword ptr [esp + 8], 03F800000h
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp short loc_4aa5be
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 028h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 8]
loc_4aa5be:
mov eax, dword ptr [edi + 8]
mov cl, byte ptr [eax + 01Bh]
xor esi, esi
test cl, cl
jle short loc_4aa608
push ebx
mov ebx, dword ptr [esp + 024h]
push ebp
mov ebp, dword ptr [esp + 024h]
loc_4aa5d4:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [edi + 078h]
mov ecx, dword ptr [ecx + esi*4]
mov edx, dword ptr [ecx]
push eax
mov eax, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esp + 028h]
push ebx
push ebp
push eax
mov eax, dword ptr [esp + 030h]
push eax
mov eax, dword ptr [esp + 030h]
push eax
call dword ptr [edx + 010h]
mov ecx, dword ptr [edi + 8]
movsx edx, byte ptr [ecx + 01Bh]
inc esi
cmp esi, edx
jl short loc_4aa5d4
pop ebp
pop ebx
loc_4aa608:
pop edi
pop esi
pop ecx
ret 020h
db 090h,090h
.text ends
end
