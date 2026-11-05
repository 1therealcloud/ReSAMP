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
public _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
public loc_4aa487
public loc_4aa49f
public loc_4aa4c8
public loc_4aa4f0
public loc_4aa51d
public loc_4aa533
.text segment byte public use32 'CODE'
_ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:
sub esp, 8
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 0Ch], edi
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
jne short loc_4aa487
cmp esi, 032h
jl near ptr loc_4aa533
loc_4aa487:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 1
jne short loc_4aa49f
cmp esi, 019h
jl near ptr loc_4aa533
loc_4aa49f:
fld dword ptr [esp + 028h]
mov dword ptr [esp + 8], 03F800000h
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jp short loc_4aa4c8
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 02Ch]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 8]
loc_4aa4c8:
mov ecx, dword ptr [edi + 8]
mov dl, byte ptr [ecx + 01Bh]
xor eax, eax
test dl, dl
mov dword ptr [esp + 02Ch], eax
jle short loc_4aa533
mov esi, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 020h]
push ebx
mov ebx, dword ptr [esp + 020h]
push ebp
mov ebp, dword ptr [esp + 020h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4aa4f0:
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [edx + 078h]
mov ecx, dword ptr [ecx + eax*4]
mov dl, byte ptr [ecx + 0Ch]
test dl, dl
je short loc_4aa51d
mov eax, dword ptr [esp + 038h]
mov edx, dword ptr [ecx]
push eax
mov eax, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esp + 024h]
push esi
push edi
push ebx
push ebp
push eax
call dword ptr [edx + 014h]
mov eax, dword ptr [esp + 034h]
loc_4aa51d:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [ecx + 8]
movsx ecx, byte ptr [edx + 01Bh]
inc eax
cmp eax, ecx
mov dword ptr [esp + 034h], eax
jl short loc_4aa4f0
pop ebp
pop ebx
loc_4aa533:
pop edi
pop esi
add esp, 8
ret 020h
db 090h,090h,090h,090h,090h
.text ends
end
