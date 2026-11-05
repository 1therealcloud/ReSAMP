.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__Scale_1:near
extern CVector__Sub:near
extern _Z15FindPlayerCoorsi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN12CPointLights9NumLightsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN8CShadows23StoreShadowToBeRenderedEhP9RwTextureP7CVectorffffshhhfbfP15CRealTimeShadowb:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern gpShadowCarTex:byte
extern unk_858b8c:byte
extern unk_858f08:byte
extern unk_b7c4ea:byte
extern unk_c3f10e:byte
public _ZN8CShadows24RenderExtraPlayerShadowsEv
public loc_708022
public loc_70806b
public loc_7080cb
public loc_7080f2
public loc_708121
public loc_708124
public loc_70822a
public loc_70825f
public loc_708261
public loc_70827e
public loc_70827f
.text segment byte public use32 'CODE'
_ZN8CShadows24RenderExtraPlayerShadowsEv:
sub esp, 030h
cmp word ptr ds:[unk_b7c4ea], 0
je near ptr loc_70827f
push esi
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov esi, eax
add esp, 8
test esi, esi
je near ptr loc_70827e
cmp word ptr [esi + 022h], 01B9h
je near ptr loc_70827e
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 2
je near ptr loc_70827e
mov eax, dword ptr [esi + 0590h]
cmp eax, 9
je near ptr loc_70827e
cmp eax, 8
je near ptr loc_70827e
cmp eax, 5
je near ptr loc_70827e
mov eax, dword ptr ds:[_ZN12CPointLights9NumLightsE]
test eax, eax
mov dword ptr [esp + 8], 0
jle near ptr loc_70827e
push ebx
push ebp
push edi
mov ebp, offset unk_c3f10e
loc_708022:
mov al, byte ptr [ebp - 2]
test al, al
jne near ptr loc_708261
cmp byte ptr [ebp], 0
je near ptr loc_708261
fld dword ptr [ebp - 012h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_70806b
fld dword ptr [ebp - 0Eh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_70806b
fld dword ptr [ebp - 0Ah]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_708261
loc_70806b:
lea eax, [esp + 034h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
push eax
lea ecx, [ebp - 02Eh]
push ecx
lea edx, [esp + 038h]
push edx
call near ptr CVector__Sub
add esp, 014h
lea ecx, [esp + 028h]
call near ptr CVector__Magnitude
fcom dword ptr [ebp - 016h]
fnstsw ax
test ah, 5
jp near ptr loc_70825f
fld dword ptr [ebp - 016h]
fmul dword ptr ds:[unk_858b8c]
fld st(1)
fcompp
fnstsw ax
test ah, 5
movsx eax, word ptr ds:[unk_b7c4ea]
lea eax, [eax + eax*4]
cdq
jp short loc_7080cb
and edx, 7
add eax, edx
mov edi, eax
sar edi, 3
jmp short loc_7080f2
loc_7080cb:
fld st(0)
and edx, 7
fadd st(0), st(1)
add eax, edx
sar eax, 3
mov dword ptr [esp + 010h], eax
fsub dword ptr [ebp - 016h]
fdiv dword ptr [ebp - 016h]
fsubr dword ptr ds:[fOne]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov edi, eax
loc_7080f2:
fld dword ptr ds:[fOne]
push ecx
fdiv st(0), st(1)
lea ecx, [esp + 02Ch]
fstp dword ptr [esp]
fstp st(0)
call near ptr CVector__Scale_1
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_708121
lea eax, [ecx + 030h]
jmp short loc_708124
loc_708121:
add eax, 4
loc_708124:
mov ecx, dword ptr [eax]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858f08]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ecx
fsubr dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], edx
mov ecx, esi
mov dword ptr [esp + 024h], eax
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858f08]
fsubr dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, esi
mov ebx, eax
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [ebx + 010h]
fsub dword ptr [eax + 4]
mov ecx, esi
fstp dword ptr [esp + 018h]
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, esi
mov ebx, eax
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [ebx + 0Ch]
fsub dword ptr [eax]
mov ecx, esi
fstp dword ptr [esp + 010h]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 014h]
fmul dword ptr ds:[unk_858b8c]
push 0
push 0
push 03F800000h
fld st(0)
push 0
fsub dword ptr [eax + 010h]
push 040900000h
push 0
push 0
fld st(0)
push 0
fmul dword ptr [ecx + 010h]
push edi
sub esp, 010h
fsubr dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
fmul dword ptr [ecx + 014h]
fsubr dword ptr [esp + 054h]
fstp dword ptr [esp + 054h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b8c]
fnstsw ax
fld st(0)
test ah, 041h
fmul dword ptr [ecx + 4]
jne short loc_70822a
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr ds:[gpShadowCarTex]
fmul dword ptr [ecx]
fstp dword ptr [esp + 8]
fld st(0)
fmul dword ptr [ecx + 014h]
fstp dword ptr [esp + 4]
fmul dword ptr [ecx + 010h]
lea ecx, [esp + 050h]
fstp dword ptr [esp]
push ecx
push edx
push 1
call near ptr _ZN8CShadows23StoreShadowToBeRenderedEhP9RwTextureP7CVectorffffshhhfbfP15CRealTimeShadowb
add esp, 040h
jmp short loc_708261
loc_70822a:
fchs
lea eax, [esp + 050h]
fstp dword ptr [esp + 0Ch]
fmul dword ptr [ecx]
fchs
fstp dword ptr [esp + 8]
fld st(0)
fmul dword ptr [ecx + 014h]
fstp dword ptr [esp + 4]
fmul dword ptr [ecx + 010h]
mov ecx, dword ptr ds:[gpShadowCarTex]
fstp dword ptr [esp]
push eax
push ecx
push 1
call near ptr _ZN8CShadows23StoreShadowToBeRenderedEhP9RwTextureP7CVectorffffshhhfbfP15CRealTimeShadowb
add esp, 040h
jmp short loc_708261
loc_70825f:
fstp st(0)
loc_708261:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[_ZN12CPointLights9NumLightsE]
inc eax
add ebp, 030h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_708022
pop edi
pop ebp
pop ebx
loc_70827e:
pop esi
loc_70827f:
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
