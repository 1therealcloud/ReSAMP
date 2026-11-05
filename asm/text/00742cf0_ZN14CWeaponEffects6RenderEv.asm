.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CPlayerPed23GetWeaponRadiusOnScreenEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN16CPlayerCrossHair6RenderEi:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern _ZN7CSprite27RenderOneXLUSprite_TriangleEfffffffhhhsfh:near
extern _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh:near
extern _ZN7CWeapon38FindNearestTargetEntityWithScreenCoorsEfff7CVectorPfS1_:near
extern _max:near
extern _max_0:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern g_blendDist_:byte
extern gpCrossHairTex:byte
extern gpCrossHairTexFlight:byte
extern unk_858b1c:byte
extern unk_858b3c:byte
extern unk_858b48:byte
extern unk_858b8c:byte
extern unk_858bb0:byte
extern unk_858c20:byte
extern unk_858c54:byte
extern unk_858c80:byte
extern unk_858c98:byte
extern unk_858ca0:byte
extern unk_858f34:byte
extern unk_858fa0:byte
extern unk_858fe8:byte
extern unk_859040:byte
extern unk_8595ec:byte
extern unk_859ad8:byte
extern unk_859bb4:byte
extern unk_863a44:byte
extern unk_865034:byte
extern unk_86eee0:byte
extern unk_8d6140:byte
extern unk_8d6144:byte
extern unk_8d6148:byte
extern unk_b6f065:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f2a4:byte
extern unk_b6f2a8:byte
extern unk_b6f99c:byte
extern unk_b6f9a0:byte
extern unk_b6f9a4:byte
extern unk_b6f9bc:byte
extern unk_b6f9c0:byte
extern unk_b6f9c4:byte
extern unk_b6f9cc:byte
extern unk_b6f9d0:byte
extern unk_b6f9d4:byte
extern unk_b7cef0:byte
extern unk_b7cf28:byte
extern unk_b7d210:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c8a814:byte
extern unk_c8a848:byte
extern unk_c8a890:byte
extern unk_c8a894:byte
extern unk_c8a898:byte
extern unk_c8a89c:byte
extern unk_c8a8a0:byte
public _ZN14CWeaponEffects6RenderEv
public loc_742d20
public loc_742d38
public loc_742d40
public loc_742d4c
public loc_742dcb
public loc_742dcd
public loc_742e33
public loc_742e4c
public loc_742e50
public loc_742e69
public loc_742e6d
public loc_742eda
public loc_742ede
public loc_742ef7
public loc_742efb
public loc_742f7c
public loc_742fa4
public loc_742fbd
public loc_742fc0
public loc_742fe0
public loc_742ff9
public loc_742ffd
public loc_743016
public loc_74301a
public loc_74309e
public loc_7430a2
public loc_7430bb
public loc_7430bf
public loc_743127
public loc_743149
public loc_743241
public loc_743276
public loc_743278
public loc_7432a0
public loc_743538
public loc_743544
public loc_743557
public loc_74359a
public loc_7435c1
public loc_743647
public loc_74364a
public loc_7438b3
public loc_7438db
public loc_7439a2
public loc_743a32
public loc_743a66
public loc_743a69
public loc_743aac
public loc_743ac5
public loc_743ad9
public loc_743adc
public loc_743b2b
public loc_743b2d
public loc_743b67
public loc_743b81
public loc_743b9e
public loc_743bdc
public loc_743bf8
public loc_743c00
public loc_743c17
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects6RenderEv:
mov al, byte ptr ds:[unk_b6f065]
sub esp, 058h
push ebx
push ebp
push esi
xor ebp, ebp
test al, al
push edi
jne near ptr loc_743c17
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 01Ch], offset _ZN6CWorld7PlayersE
mov ebx, offset unk_c8a8a0
mov esi, offset unk_c8a848
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_742d20:
mov eax, dword ptr [esi - 0Ch]
cmp eax, ebp
je short loc_742d38
cmp eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jae short loc_742d38
mov byte ptr [esi - 010h], 0
mov dword ptr [esi - 0Ch], ebp
mov dword ptr [ebx], ebp
loc_742d38:
cmp dword ptr [esi - 0Ch], -1
je short loc_742d40
mov dword ptr [ebx], ebp
loc_742d40:
mov eax, dword ptr [esp + 01Ch]
cmp dword ptr [eax], ebp
jne short loc_742d4c
mov byte ptr [esi - 010h], 0
loc_742d4c:
mov al, byte ptr [esi - 010h]
test al, al
je near ptr loc_7438db
cmp byte ptr [esi + 018h], 1
jne near ptr loc_743149
lea ecx, [esi - 8]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push 1
mov dword ptr [esp + 048h], edx
push 1
lea edx, [esp + 018h]
push edx
mov dword ptr [esp + 054h], eax
lea eax, [esp + 020h]
mov dword ptr [esp + 058h], ecx
push eax
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 058h]
push edx
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je near ptr loc_743127
fld dword ptr ds:[g_blendDist_]
fdiv dword ptr [esp + 010h]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_742dcb
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jmp short loc_742dcd
loc_742dcb:
fstp st(0)
loc_742dcd:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebp
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[gpCrossHairTexFlight]
mov eax, dword ptr [edx]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
add esp, 030h
mov dword ptr [esp + 030h], 03F733333h
mov dword ptr [esp + 034h], 03F866666h
xor edi, edi
loc_742e33:
fld dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_742e4c
fld dword ptr ds:[g_blendDist_]
jmp short loc_742e50
loc_742e4c:
fld dword ptr [esp + 010h]
loc_742e50:
fld dword ptr ds:[unk_859ad8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_742e69
fld dword ptr ds:[unk_859ad8]
jmp short loc_742e6d
loc_742e69:
fld dword ptr [esp + 014h]
loc_742e6d:
push 0FFh
fxch st(1)
fmul dword ptr [esp + edi*4 + 034h]
mov edx, dword ptr [esp + 044h]
push ebp
mov eax, dword ptr [esp + 044h]
fmul dword ptr ds:[unk_859bb4]
push 03C23D70Ah
mov ecx, dword ptr [esp + 044h]
push 0FFh
push ebp
push ebp
push ebp
sub esp, 8
fstp dword ptr [esp + 4]
fmul dword ptr [esp + edi*4 + 054h]
fmul dword ptr ds:[unk_859bb4]
fstp dword ptr [esp]
push edx
push eax
push ecx
call near ptr _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh
add esp, 030h
inc edi
cmp edi, 2
jl near ptr loc_742e33
fld dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_742eda
fld dword ptr ds:[g_blendDist_]
jmp short loc_742ede
loc_742eda:
fld dword ptr [esp + 010h]
loc_742ede:
fld dword ptr ds:[unk_859ad8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_742ef7
fld dword ptr ds:[unk_859ad8]
jmp short loc_742efb
loc_742ef7:
fld dword ptr [esp + 014h]
loc_742efb:
xor edx, edx
fxch st(1)
mov dl, byte ptr [esi + 7]
fmul dword ptr ds:[unk_859bb4]
xor eax, eax
mov al, byte ptr [esi + 6]
xor ecx, ecx
mov cl, byte ptr [esi + 5]
push edx
push ebp
push 03C23D70Ah
push 0FFh
xor edx, edx
mov dl, byte ptr [esi + 4]
push eax
mov eax, dword ptr [esp + 054h]
push ecx
mov ecx, dword ptr [esp + 054h]
push edx
mov edx, dword ptr [esp + 054h]
sub esp, 8
fstp dword ptr [esp + 4]
fmul dword ptr ds:[unk_859bb4]
fstp dword ptr [esp]
push eax
push ecx
push edx
call near ptr _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh
mov eax, dword ptr ds:[unk_c8a814]
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 03FFh
add esp, 038h
test eax, eax
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
jge short loc_742f7c
fadd dword ptr ds:[unk_858c54]
loc_742f7c:
fmul dword ptr ds:[unk_865034]
fst dword ptr [esp + 02Ch]
fld dword ptr ds:[g_blendDist_]
fmul st(0), st(1)
fsubr dword ptr [esi + 010h]
fst dword ptr [esi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_742fa4
mov dword ptr [esi + 010h], ebp
loc_742fa4:
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_742fbd
mov dword ptr [esi + 014h], 03F800000h
jmp short loc_742fc0
loc_742fbd:
mov dword ptr [esi + 014h], ebp
loc_742fc0:
fld st(0)
mov ebp, dword ptr [esp + 02Ch]
fsin
xor edi, edi
fmul dword ptr [esi + 010h]
fstp dword ptr ds:[unk_c8a89c]
fcos
fmul dword ptr [esi + 010h]
fstp dword ptr ds:[unk_c8a898]
mov edi, edi
loc_742fe0:
fld dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_742ff9
fld dword ptr ds:[g_blendDist_]
jmp short loc_742ffd
loc_742ff9:
fld dword ptr [esp + 010h]
loc_742ffd:
fld dword ptr ds:[unk_859ad8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_743016
fld dword ptr ds:[unk_859ad8]
jmp short loc_74301a
loc_743016:
fld dword ptr [esp + 014h]
loc_74301a:
push 0FFh
fxch st(1)
fmul dword ptr [esp + edi*4 + 034h]
push ebp
mov ecx, dword ptr [esp + 048h]
push 03C23D70Ah
fmul dword ptr ds:[unk_858c98]
push 0FFh
push 0
push 0
push 0
sub esp, 8
fstp dword ptr [esp + 4]
fmul dword ptr [esp + edi*4 + 054h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp]
push ecx
fld dword ptr [esp + 064h]
sub esp, 8
fsub dword ptr ds:[unk_c8a898]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 068h]
fsub dword ptr ds:[unk_c8a89c]
fstp dword ptr [esp]
call near ptr _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh
add esp, 030h
inc edi
cmp edi, 2
jl near ptr loc_742fe0
fld dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_74309e
fld dword ptr ds:[g_blendDist_]
jmp short loc_7430a2
loc_74309e:
fld dword ptr [esp + 010h]
loc_7430a2:
fld dword ptr ds:[unk_859ad8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_7430bb
fld dword ptr ds:[unk_859ad8]
jmp short loc_7430bf
loc_7430bb:
fld dword ptr [esp + 014h]
loc_7430bf:
movzx dx, byte ptr [esi + 7]
fxch st(1)
fmul dword ptr ds:[unk_858c98]
push 0FFh
push ebp
push 03C23D70Ah
xor eax, eax
mov al, byte ptr [esi + 6]
xor ecx, ecx
mov cl, byte ptr [esi + 5]
push edx
xor edx, edx
mov dl, byte ptr [esi + 4]
push eax
mov eax, dword ptr [esp + 054h]
push ecx
push edx
sub esp, 8
fstp dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp]
push eax
fld dword ptr [esp + 064h]
sub esp, 8
fsub dword ptr ds:[unk_c8a898]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 068h]
fsub dword ptr ds:[unk_c8a89c]
fstp dword ptr [esp]
call near ptr _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh
add esp, 030h
xor ebp, ebp
loc_743127:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
add esp, 010h
jmp near ptr loc_7438db
loc_743149:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebp
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push ebp
push 1
call dword ptr [eax + 020h]
push ebp
push ebp
lea ecx, [esp + 038h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 068h]
push eax
lea edi, [esi - 8]
push edi
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
fild dword ptr ds:[unk_c17044]
add esp, 038h
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 5
jnp near ptr loc_7435c1
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_7435c1
fild dword ptr ds:[unk_c17048]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jnp near ptr loc_7435c1
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_7435c1
mov ecx, dword ptr [esi + 8]
push 03E99999Ah
push 03F99999Ah
push ecx
call near ptr _max
fstp dword ptr [esp + 4]
add esp, 4
call near ptr _max_0
fld st(0)
fxch st(1)
add esp, 8
fstp dword ptr [esi + 8]
fld dword ptr ds:[unk_858c80]
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858fe8]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 040h]
fcomp dword ptr ds:[unk_858fa0]
fnstsw ax
test ah, 5
jp short loc_743241
mov dword ptr [esp + 040h], 040200000h
loc_743241:
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [edx]
call near ptr _ZN10CPlayerPed23GetWeaponRadiusOnScreenEv
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_743276
fmul dword ptr ds:[unk_8d6148]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 018h]
jmp short loc_743278
loc_743276:
fstp st(0)
loc_743278:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Bh
call dword ptr [ecx + 020h]
add esp, 010h
xor edi, edi
mov dword ptr [esp + 028h], edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_7432a0:
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858bb0]
fld dword ptr ds:[unk_8595ec]
fmul st(0), st(1)
fadd dword ptr [esi + 0Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [ebx]
fld st(1)
fsin
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 050h]
fxch st(1)
fcos
fmul st(0), st(1)
fchs
fstp st(1)
fld st(1)
fadd dword ptr ds:[unk_858b48]
fmul dword ptr ds:[unk_8595ec]
fadd dword ptr [esi + 0Ch]
fld dword ptr [esp + 018h]
fadd dword ptr [ebx]
fld st(1)
fsin
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 058h]
fxch st(1)
fcos
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 05Ch]
fxch st(2)
fsub dword ptr ds:[unk_858b48]
fmul dword ptr ds:[unk_8595ec]
fadd dword ptr [esi + 0Ch]
fld st(0)
fsin
fmul st(0), st(3)
fchs
fstp dword ptr [esp + 060h]
fcos
fmul st(0), st(2)
fchs
fstp dword ptr [esp + 064h]
fstp st(1)
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 050h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 060h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 064h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 064h]
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 064h]
xor edx, edx
mov dl, byte ptr [esi + 7]
push edx
mov edx, dword ptr [esp + 064h]
push 03F800000h
push 0FFh
push ebp
push ebp
push ebp
push eax
mov eax, dword ptr [esp + 078h]
push ecx
mov ecx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esp + 078h]
push eax
mov eax, dword ptr [esp + 078h]
push ecx
push edx
push eax
call near ptr _ZN7CSprite27RenderOneXLUSprite_TriangleEfffffffhhhsfh
fld dword ptr [esp + 094h]
fadd dword ptr [esp + 08Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
fadd dword ptr [esp + 08Ch]
fmul dword ptr ds:[unk_859040]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 098h]
fadd dword ptr [esp + 090h]
fmul dword ptr ds:[unk_859040]
fld dword ptr [esp + 08Ch]
fsub st(0), st(2)
fmul dword ptr ds:[unk_858f34]
fadd st(0), st(2)
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 090h]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858f34]
fadd st(0), st(1)
fstp dword ptr [esp + 090h]
fld dword ptr [esp + 094h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_858f34]
fadd st(0), st(2)
fstp dword ptr [esp + 094h]
fld dword ptr [esp + 098h]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858f34]
fadd st(0), st(1)
fstp dword ptr [esp + 098h]
fld dword ptr [esp + 09Ch]
fsub st(0), st(2)
fmul dword ptr ds:[unk_858f34]
fadd st(0), st(2)
fstp dword ptr [esp + 09Ch]
fld dword ptr [esp + 0A0h]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858f34]
fadd st(0), st(1)
fstp dword ptr [esp + 0A0h]
fstp st(0)
fstp st(0)
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
add esp, 044h
push 1
mov eax, dword ptr ds:[_RwEngineInstance]
push 014h
call dword ptr [eax + 020h]
xor ecx, ecx
mov cl, byte ptr [esi + 7]
xor edx, edx
mov dl, byte ptr [esi + 6]
xor eax, eax
mov al, byte ptr [esi + 5]
push ecx
push 03F800000h
push 0FFh
push edx
mov edx, dword ptr [esp + 058h]
xor ecx, ecx
mov cl, byte ptr [esi + 4]
push eax
mov eax, dword ptr [esp + 080h]
push ecx
mov ecx, dword ptr [esp + 080h]
push edx
mov edx, dword ptr [esp + 080h]
push eax
mov eax, dword ptr [esp + 080h]
push ecx
mov ecx, dword ptr [esp + 080h]
push edx
mov edx, dword ptr [esp + 080h]
push eax
push ecx
push edx
call near ptr _ZN7CSprite27RenderOneXLUSprite_TriangleEfffffffhhhsfh
add esp, 03Ch
inc edi
cmp edi, 3
mov dword ptr [esp + 028h], edi
jl near ptr loc_7432a0
mov ecx, dword ptr [esi - 0Ch]
cmp ecx, ebp
jbe short loc_743538
cmp ecx, -1
je short loc_743538
fld dword ptr [esi + 0Ch]
fadd dword ptr ds:[unk_858f34]
fstp dword ptr [esi + 0Ch]
fld dword ptr [ebx]
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [ebx]
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 8]
jmp short loc_743544
loc_743538:
fld dword ptr [esi + 0Ch]
fadd dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esi + 0Ch]
loc_743544:
fld dword ptr [esi + 0Ch]
fcomp dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_743557
mov dword ptr [esi + 0Ch], ebp
loc_743557:
cmp ecx, ebp
jne near ptr loc_7438b3
mov ecx, dword ptr [esp + 024h]
mov al, byte ptr [ecx + unk_8d6144]
test al, al
je short loc_74359a
fld dword ptr [esi + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [ebx]
fst dword ptr [ebx]
fld dword ptr [esi + 8]
fmul dword ptr ds:[g_blendDist_]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_7438b3
mov byte ptr [ecx + unk_8d6144], 0
jmp near ptr loc_7438b3
loc_74359a:
fld dword ptr [ebx]
fsub dword ptr ds:[unk_858ca0]
fst dword ptr [ebx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_7438b3
mov byte ptr [ecx + unk_8d6144], 1
jmp near ptr loc_7438b3
loc_7435c1:
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
je near ptr loc_7438b3
fld dword ptr [edi]
mov eax, dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_b6f9cc]
mov eax, dword ptr [eax]
fld dword ptr [esi - 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
fsub dword ptr ds:[unk_b6f9d0]
fld dword ptr [esi]
fsub dword ptr ds:[unk_b6f9d4]
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(3)
fld dword ptr ds:[unk_b6f9c4]
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr ds:[unk_b6f9c0]
fmul st(0), st(3)
faddp st(1), st(0)
fxch st(3)
fmul dword ptr ds:[unk_b6f99c]
fld dword ptr ds:[unk_b6f9a4]
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr ds:[unk_b6f9a0]
fmul st(0), st(3)
faddp st(1), st(0)
fxch st(3)
fxch st(1)
fxch st(3)
fpatan
fstp st(2)
fstp st(0)
fld st(0)
fsin
fstp dword ptr [esp + 02Ch]
fcos
je short loc_743647
lea eax, [ecx + 030h]
jmp short loc_74364a
loc_743647:
add eax, 4
loc_74364a:
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [esi - 4]
fsub dword ptr [eax + 4]
fld dword ptr [esi]
fsub dword ptr [eax + 8]
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(3)
fld dword ptr ds:[unk_b6f9c4]
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr ds:[unk_b6f9c0]
fmul st(0), st(3)
faddp st(1), st(0)
fxch st(3)
fmul dword ptr ds:[unk_b6f99c]
fld dword ptr ds:[unk_b6f9a4]
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr ds:[unk_b6f9a0]
fmul st(0), st(3)
faddp st(1), st(0)
fxch st(3)
fxch st(1)
fxch st(3)
fpatan
fstp st(2)
fstp st(0)
fld st(0)
fsin
fstp dword ptr [esp + 020h]
fcos
fstp dword ptr [esp + 018h]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fimul dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 050h]
fstp st(0)
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 02Ch]
fimul dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 018h]
fst dword ptr [esp + 028h]
fmul dword ptr ds:[unk_8d6140]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 058h]
fld dword ptr ds:[unk_8d6140]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d6140]
fld st(1)
fadd dword ptr [esp + 054h]
fld st(1)
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
fstp dword ptr [esp + 05Ch]
fadd dword ptr [esp + 050h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 020h]
fst dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_8d6140]
mov edx, dword ptr [esp + 060h]
mov eax, dword ptr [esp + 05Ch]
push 0FFh
fadd dword ptr [esp + 058h]
push 03F800000h
push 0FFh
push ebp
push ebp
fstp dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 078h]
push ebp
push 040200000h
push ecx
mov ecx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esp + 078h]
push eax
mov eax, dword ptr [esp + 078h]
push ecx
push edx
push eax
call near ptr _ZN7CSprite27RenderOneXLUSprite_TriangleEfffffffhhhsfh
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_8d6140]
push 0FFh
xor ecx, ecx
mov cl, byte ptr [esi + 6]
fmul qword ptr ds:[unk_86eee0]
push 03F800000h
xor edx, edx
mov dl, byte ptr [esi + 5]
fadd dword ptr [esp + 08Ch]
push 0FFh
xor eax, eax
mov al, byte ptr [esi + 4]
fstp dword ptr [esp + 090h]
push ecx
fld dword ptr ds:[unk_8d6140]
fmul dword ptr [esp + 064h]
fld dword ptr ds:[unk_858b1c]
push edx
fmul st(0), st(1)
push eax
push 040200000h
fadd dword ptr [esp + 0A4h]
fstp dword ptr [esp + 0A4h]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_8d6140]
fmul dword ptr ds:[unk_858c98]
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 0A8h]
fld dword ptr [esp + 068h]
fmul dword ptr ds:[unk_8d6140]
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
fsubr st(0), st(2)
fmul dword ptr ds:[unk_858c98]
fadd dword ptr [esp + 0A4h]
fstp dword ptr [esp + 0ACh]
mov eax, dword ptr [esp + 0ACh]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fsubr st(0), st(1)
fmul dword ptr ds:[unk_858c98]
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 0B0h]
mov edx, dword ptr [esp + 0B0h]
fstp st(0)
fld dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_8d6140]
fmul dword ptr ds:[unk_858c98]
fadd dword ptr [esp + 0A4h]
fstp dword ptr [esp + 0B4h]
mov ecx, dword ptr [esp + 0B4h]
push ecx
push edx
mov ecx, dword ptr [esp + 0B0h]
mov edx, dword ptr [esp + 0ACh]
push eax
mov eax, dword ptr [esp + 0ACh]
push ecx
push edx
push eax
call near ptr _ZN7CSprite27RenderOneXLUSprite_TriangleEfffffffhhhsfh
add esp, 068h
loc_7438b3:
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
add esp, 018h
loc_7438db:
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 01Ch]
inc eax
add edx, 0190h
add esi, 02Ch
add ebx, 4
cmp esi, offset unk_c8a8a0
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 01Ch], edx
jl near ptr loc_742d20
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
cmp word ptr [ecx + unk_b6f1a8], 031h
jne near ptr loc_743bf8
mov edx, dword ptr ds:[_RwEngineInstance]
push ebp
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push ebp
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[gpCrossHairTex]
mov edx, dword ptr [ecx]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
movzx eax, byte ptr ds:[unk_b6f081]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul eax, eax, 0238h
and ecx, 03FFh
add esp, 030h
test ecx, ecx
mov dword ptr [esp + 02Ch], ecx
push 0FFh
fild dword ptr [esp + 030h]
jge short loc_7439a2
fadd dword ptr ds:[unk_858c54]
loc_7439a2:
fmul dword ptr ds:[unk_865034]
push ecx
fstp dword ptr [esp]
push 03C23D70Ah
fld dword ptr [eax + unk_b6f2a8]
push 080h
fadd dword ptr ds:[fOne]
push ebp
fimul dword ptr ds:[unk_c17048]
push 080h
push 0FFh
push 041200000h
push 041200000h
push 042C80000h
sub esp, 8
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
fld dword ptr [eax + unk_b6f2a4]
fadd dword ptr ds:[fOne]
fimul dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
call near ptr _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
mov eax, dword ptr [ecx + 058Ch]
mov esi, dword ptr ds:[unk_b7cf28]
add esp, 030h
cmp eax, ebp
je short loc_743a32
cmp dword ptr [eax + 0460h], ecx
je short loc_743a32
mov esi, ecx
loc_743a32:
xor eax, eax
cmp esi, ebp
je short loc_743aac
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov edi, dword ptr [edx + esi*1 + 05A0h]
mov ecx, esi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [esi + 014h]
add esp, 8
cmp ecx, ebp
je short loc_743a66
add ecx, 030h
jmp short loc_743a69
loc_743a66:
lea ecx, [esi + 4]
loc_743a69:
fld dword ptr [eax + 8]
movzx eax, byte ptr ds:[unk_b6f081]
mov esi, dword ptr [ecx]
imul eax, eax, 0238h
db 0DCh,0C0h ; fadd st(0), st(0)
push ebp
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], esi
push ecx
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [eax + unk_b6f2a8]
mov eax, dword ptr [eax + unk_b6f2a4]
fstp dword ptr [esp]
push edx
push eax
call near ptr _ZN7CWeapon38FindNearestTargetEntityWithScreenCoorsEfff7CVectorPfS1_
add esp, 020h
loc_743aac:
cmp eax, dword ptr ds:[unk_c8a894]
je short loc_743ac5
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_c8a894], eax
mov dword ptr ds:[unk_c8a890], ecx
loc_743ac5:
cmp eax, ebp
je near ptr loc_743bdc
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
je short loc_743ad9
lea eax, [ecx + 030h]
jmp short loc_743adc
loc_743ad9:
add eax, 4
loc_743adc:
push 1
push 1
lea edx, [esp + 018h]
push edx
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 048h]
push edx
push eax
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je near ptr loc_743bdc
fld dword ptr ds:[g_blendDist_]
fdiv dword ptr [esp + 010h]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_743b2b
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jmp short loc_743b2d
loc_743b2b:
fstp st(0)
loc_743b2d:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr ds:[unk_c8a890]
mov edx, ecx
sub edx, eax
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_863a44]
fsubr dword ptr ds:[unk_858b3c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_743b67
fstp st(0)
fld dword ptr ds:[fOne]
loc_743b67:
mov eax, edx
cdq
and edx, 3
add eax, edx
sar eax, 2
add eax, 046h
cmp eax, 0FFh
jle short loc_743b81
mov eax, 0FFh
loc_743b81:
and ecx, 03FFh
test ecx, ecx
mov dword ptr [esp + 02Ch], ecx
fild dword ptr [esp + 02Ch]
push 0FFh
jge short loc_743b9e
fadd dword ptr ds:[unk_858c54]
loc_743b9e:
fmul dword ptr ds:[unk_865034]
push ecx
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 040h]
fstp dword ptr [esp]
push 03C23D70Ah
fld dword ptr [esp + 01Ch]
push eax
push ebp
fmul st(0), st(1)
push ebp
push eax
mov eax, dword ptr [esp + 05Ch]
sub esp, 8
fstp dword ptr [esp + 4]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp]
push eax
push ecx
push edx
call near ptr _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh
add esp, 030h
loc_743bdc:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
add esp, 010h
loc_743bf8:
xor edi, edi
mov esi, offset unk_b7cef0
nop
loc_743c00:
push edi
mov ecx, esi
call near ptr _ZN16CPlayerCrossHair6RenderEi
add esi, 0190h
inc edi
cmp esi, offset unk_b7d210
jl short loc_743c00
loc_743c17:
pop edi
pop esi
pop ebp
pop ebx
add esp, 058h
ret
db 090h
.text ends
end
