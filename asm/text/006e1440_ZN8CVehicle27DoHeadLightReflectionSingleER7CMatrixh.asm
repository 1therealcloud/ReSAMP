.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN8CShadows19StoreCarLightShadowEP8CVehicleiP9RwTextureP7CVectorffffhhhf:near
extern fOne:byte
extern fZero:byte
extern gpShadowHeadLightsTex2:byte
extern unk_858b90:byte
extern unk_858ca0:byte
extern unk_8595f0:byte
public _ZN8CVehicle27DoHeadLightReflectionSingleER7CMatrixh
public loc_6e147b
public loc_6e1487
public loc_6e148a
public loc_6e14cf
public loc_6e150d
public loc_6e1544
public loc_6e154c
.text segment byte public use32 'CODE'
_ZN8CVehicle27DoHeadLightReflectionSingleER7CMatrixh:
sub esp, 020h
push esi
mov si, word ptr [ecx + 022h]
movsx eax, si
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 05Ch]
mov eax, dword ptr [edx]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 01Ch], eax
mov al, byte ptr [esp + 02Ch]
test al, al
mov dword ptr [esp + 020h], edx
jne short loc_6e147b
fld dword ptr [esp + 018h]
fchs
fstp dword ptr [esp + 018h]
loc_6e147b:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6e1487
add eax, 030h
jmp short loc_6e148a
loc_6e1487:
lea eax, [ecx + 4]
loc_6e148a:
mov edx, dword ptr [eax]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 028h]
fld dword ptr [edx + 014h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [edx + 010h]
fld st(0)
mov dword ptr [esp + 02Ch], eax
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6e14cf
fsqrt
fdivr dword ptr ds:[fOne]
loc_6e14cf:
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [edx]
fmul st(0), st(1)
mov dword ptr [esp + 028h], eax
fstp dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 4]
fstp st(0)
fld dword ptr [edx + 4]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6e150d
fsqrt
fdivr dword ptr ds:[fOne]
loc_6e150d:
fld dword ptr [esp + 028h]
mov edx, dword ptr [ecx + 0594h]
cmp edx, 9
fmul st(0), st(1)
mov eax, dword ptr ds:[gpShadowHeadLightsTex2]
fstp dword ptr [esp + 028h]
fxch st(1)
fmul st(0), st(1)
fstp dword ptr [esp + 8]
fstp st(0)
fld dword ptr [esp + 018h]
fabs
fmul dword ptr ds:[unk_858b90]
je short loc_6e1544
cmp si, 01D7h
jne short loc_6e154c
loc_6e1544:
fstp st(0)
fld dword ptr ds:[unk_8595f0]
loc_6e154c:
fld st(0)
push 040E00000h
fadd st(0), st(1)
push 02Dh
fld dword ptr ds:[fOne]
push 02Dh
push 02Dh
fadd st(0), st(1)
sub esp, 010h
lea edx, [esp + 02Ch]
fadd dword ptr [esp + 03Ch]
fld dword ptr [esp + 04Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [esp + 024h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 038h]
fadd st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 038h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
fld st(1)
fmul dword ptr [esp + 04Ch]
fchs
fstp dword ptr [esp + 0Ch]
fxch st(1)
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 024h]
fmul st(0), st(1)
fstp dword ptr [esp + 4]
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp]
push edx
push eax
lea eax, [ecx + 016h]
push eax
push ecx
call near ptr _ZN8CShadows19StoreCarLightShadowEP8CVehicleiP9RwTextureP7CVectorffffhhhf
add esp, 030h
pop esi
add esp, 020h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
