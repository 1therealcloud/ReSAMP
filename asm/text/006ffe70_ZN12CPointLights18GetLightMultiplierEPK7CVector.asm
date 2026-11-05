.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPointLights7aLightsE:byte
extern _ZN12CPointLights9NumLightsE:byte
extern fOne:byte
extern fZero:byte
extern unk_859040:byte
extern unk_c3f0e4:byte
extern unk_c3f0e8:byte
extern unk_c3f0f8:byte
extern unk_c3f0fc:byte
extern unk_c3f100:byte
extern unk_c3f104:byte
extern unk_c3f10c:byte
public _ZN12CPointLights18GetLightMultiplierEPK7CVector
public loc_6ffea0
public loc_6fff90
public loc_6fffc6
public loc_6fffc8
public loc_6fffd5
.text segment byte public use32 'CODE'
_ZN12CPointLights18GetLightMultiplierEPK7CVector:
fld dword ptr ds:[fOne]
sub esp, 014h
fld dword ptr ds:[fZero]
push ebx
mov ebx, dword ptr ds:[_ZN12CPointLights9NumLightsE]
push edi
xor edi, edi
test ebx, ebx
jle near ptr loc_6fffd5
push esi
mov esi, dword ptr [esp + 024h]
xor eax, eax
jmp short loc_6ffea0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6ffea0:
lea ecx, [eax + eax*2]
shl ecx, 4
mov dl, byte ptr [ecx + unk_c3f10c]
cmp dl, 3
je near ptr loc_6fffc8
cmp dl, 4
je near ptr loc_6fffc8
fld dword ptr [ecx + _ZN12CPointLights7aLightsE]
mov eax, dword ptr [ecx + unk_c3f0f8]
fsub dword ptr [esi]
mov dword ptr [esp + 0Ch], eax
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0Ch]
fchs
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_6fffc8
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_6fffc8
fld dword ptr [ecx + unk_c3f0e4]
fsub dword ptr [esi + 4]
fst dword ptr [esp + 014h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_6fffc8
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_6fffc8
fld dword ptr [ecx + unk_c3f0e8]
fsub dword ptr [esi + 8]
fst dword ptr [esp + 010h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6fffc8
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_6fffc8
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_6fffc6
cmp dl, 2
fdiv dword ptr [esp + 0Ch]
jne short loc_6fff90
fmulp st(2), st(0)
jmp short loc_6fffc8
loc_6fff90:
fsubr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [ecx + unk_c3f0fc]
fmul dword ptr ds:[unk_859040]
faddp st(2), st(0)
fld st(0)
fmul dword ptr [ecx + unk_c3f100]
fmul dword ptr ds:[unk_859040]
faddp st(2), st(0)
fmul dword ptr [ecx + unk_c3f104]
fmul dword ptr ds:[unk_859040]
faddp st(1), st(0)
jmp short loc_6fffc8
loc_6fffc6:
fstp st(0)
loc_6fffc8:
inc edi
movsx eax, di
cmp eax, ebx
jl near ptr loc_6ffea0
pop esi
loc_6fffd5:
pop edi
faddp st(1), st(0)
pop ebx
add esp, 014h
ret
db 090h,090h,090h
.text ends
end
