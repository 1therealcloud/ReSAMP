.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Scene:byte
extern _Z26AddAnExtraDirectionalLightP7RpWorldffffff:near
extern _ZN12CPointLights7aLightsE:byte
extern _ZN12CPointLights9NumLightsE:byte
extern _max_0:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_859040:byte
extern unk_c3f0e4:byte
extern unk_c3f0e8:byte
extern unk_c3f0ec:byte
extern unk_c3f0f0:byte
extern unk_c3f0f4:byte
extern unk_c3f0f8:byte
extern unk_c3f0fc:byte
extern unk_c3f100:byte
extern unk_c3f104:byte
extern unk_c3f108:byte
extern unk_c3f10c:byte
public _ZN12CPointLights29GenerateLightsAffectingObjectEPK7CVectorPfP7CEntity
public loc_6ffbe0
public loc_6ffcee
public loc_6ffd32
public loc_6ffd4b
public loc_6ffd5d
public loc_6ffdf0
public loc_6ffe4b
public loc_6ffe60
.text segment byte public use32 'CODE'
_ZN12CPointLights29GenerateLightsAffectingObjectEPK7CVectorPfP7CEntity:
sub esp, 01Ch
mov eax, dword ptr ds:[_ZN12CPointLights9NumLightsE]
push ebx
xor ebx, ebx
test eax, eax
mov dword ptr [esp + 01Ch], 03F800000h
jle near ptr loc_6ffe60
push ebp
mov ebp, dword ptr [esp + 028h]
push esi
push edi
mov edi, dword ptr [esp + 034h]
xor eax, eax
jmp short loc_6ffbe0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6ffbe0:
lea esi, [eax + eax*2]
shl esi, 4
mov cl, byte ptr [esi + unk_c3f10c]
cmp cl, 3
je near ptr loc_6ffe4b
cmp cl, 4
je near ptr loc_6ffe4b
fld dword ptr [esi + _ZN12CPointLights7aLightsE]
mov eax, dword ptr [esi + unk_c3f0f8]
fsub dword ptr [ebp]
mov dword ptr [esp + 010h], eax
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 010h]
fchs
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_6ffe4b
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_6ffe4b
fld dword ptr [esi + unk_c3f0e4]
fsub dword ptr [ebp + 4]
fst dword ptr [esp + 020h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_6ffe4b
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_6ffe4b
fld dword ptr [esi + unk_c3f0e8]
fsub dword ptr [ebp + 8]
fst dword ptr [esp + 024h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_6ffe4b
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_6ffe4b
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 018h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_6ffe4b
cmp cl, 2
fld dword ptr [esp + 018h]
fdiv dword ptr [esp + 010h]
jne short loc_6ffcee
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
jmp near ptr loc_6ffe4b
loc_6ffcee:
test edi, edi
je short loc_6ffd32
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [esi + unk_c3f0fc]
fmul dword ptr ds:[unk_859040]
fadd dword ptr [edi]
fst dword ptr [edi]
fld st(1)
fmul dword ptr [esi + unk_c3f100]
fmul dword ptr ds:[unk_859040]
faddp st(1), st(0)
fst dword ptr [edi]
fxch st(1)
fmul dword ptr [esi + unk_c3f104]
fmul dword ptr ds:[unk_859040]
fadd st(0), st(1)
fstp dword ptr [edi]
fstp st(0)
loc_6ffd32:
fcom dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_6ffd4b
fstp st(0)
mov dword ptr [esp + 014h], 03F800000h
jmp short loc_6ffd5d
loc_6ffd4b:
fsub dword ptr ds:[unk_858b8c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 014h]
loc_6ffd5d:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6ffe4b
fld dword ptr ds:[fOne]
mov al, byte ptr [esi + unk_c3f10c]
cmp al, 1
fdiv dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
jne short loc_6ffdf0
mov ecx, dword ptr [esp + 038h]
cmp dword ptr [esi + unk_c3f108], ecx
je short loc_6ffdf0
fld dword ptr [esp + 024h]
push ecx
fmul dword ptr [esi + unk_c3f0f4]
fld dword ptr [esp + 024h]
fmul dword ptr [esi + unk_c3f0f0]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esi + unk_c3f0ec]
faddp st(1), st(0)
fchs
fsub dword ptr ds:[unk_858b8c]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp]
push 0
call near ptr _max_0
fmul dword ptr [esp + 01Ch]
add esp, 8
fstp dword ptr [esp + 014h]
loc_6ffdf0:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6ffe4b
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 024h]
fmul dword ptr [esi + unk_c3f104]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
sub esp, 0Ch
fstp dword ptr [esp + 8]
fld dword ptr [esp + 020h]
fmul dword ptr [esi + unk_c3f100]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 020h]
fmul dword ptr [esi + unk_c3f0fc]
fstp dword ptr [esp]
push edx
mov edx, dword ptr ds:[Scene]
push eax
push ecx
push edx
call near ptr _Z26AddAnExtraDirectionalLightP7RpWorldffffff
add esp, 01Ch
loc_6ffe4b:
mov ecx, dword ptr ds:[_ZN12CPointLights9NumLightsE]
inc ebx
movsx eax, bx
cmp eax, ecx
jl near ptr loc_6ffbe0
pop edi
pop esi
pop ebp
loc_6ffe60:
fld dword ptr [esp + 01Ch]
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
