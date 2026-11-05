.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN8CShadows19StoreCarLightShadowEP8CVehicleiP9RwTextureP7CVectorffffhhhf:near
extern fOne:byte
extern fZero:byte
extern gpShadowHeadLightsTex:byte
extern unk_858b90:byte
extern unk_858ca0:byte
public _ZN8CVehicle25DoHeadLightReflectionTwinER7CMatrix
public loc_6e1631
public loc_6e1634
public loc_6e1679
.text segment byte public use32 'CODE'
_ZN8CVehicle25DoHeadLightReflectionTwinER7CMatrix:
sub esp, 01Ch
movsx eax, word ptr [ecx + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 05Ch]
mov eax, dword ptr [edx]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [ecx + 014h]
test eax, eax
mov dword ptr [esp + 018h], edx
je short loc_6e1631
add eax, 030h
jmp short loc_6e1634
loc_6e1631:
lea eax, [ecx + 4]
loc_6e1634:
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 8], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [esp + 020h]
fld dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
fld st(0)
mov dword ptr [esp + 020h], edx
fmul st(0), st(1)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6e1679
fsqrt
fdivr dword ptr ds:[fOne]
loc_6e1679:
fld dword ptr [esp + 020h]
push 040E00000h
fmul st(0), st(1)
push 02Dh
push 02Dh
push 02Dh
fstp dword ptr [esp + 030h]
sub esp, 010h
mov edx, dword ptr ds:[gpShadowHeadLightsTex]
fmulp st(1), st(0)
lea eax, [esp + 024h]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b90]
fld st(0)
fadd st(0), st(1)
fst dword ptr [esp + 020h]
fadd dword ptr ds:[fOne]
fadd dword ptr [esp + 034h]
fld dword ptr [esp + 040h]
fmul st(0), st(1)
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fmul st(0), st(2)
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 040h]
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 8]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fstp dword ptr [esp + 4]
fstp st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 040h]
fstp dword ptr [esp]
push eax
push edx
lea eax, [ecx + 016h]
push eax
push ecx
call near ptr _ZN8CShadows19StoreCarLightShadowEP8CVehicleiP9RwTextureP7CVectorffffhhhf
add esp, 04Ch
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
