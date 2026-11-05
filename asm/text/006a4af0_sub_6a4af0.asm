.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14SurfaceInfos_c16GetAdhesionGroupEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CWeather8WetRoadsE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern fOne:byte
extern g_surfaceInfos:byte
extern unk_858c24:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
extern unk_858f08:byte
extern unk_870fd0:byte
extern unk_87102c:byte
extern unk_871030:byte
extern unk_8d34ac:byte
public sub_6a4af0
public loc_6a4b24
public loc_6a4b4e
public loc_6a4b78
public loc_6a4baa
public loc_6a4cc9
public loc_6a4cd1
public loc_6a4ce7
public loc_6a4cfc
public loc_6a4d09
public loc_6a4d2a
public loc_6a4d88
public loc_6a4da5
public loc_6a4dc0
public loc_6a4ddb
public loc_6a4dfe
public loc_6a4eb1
.text segment byte public use32 'CODE'
sub_6a4af0:
sub esp, 028h
push esi
mov esi, ecx
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6a4b24
movzx eax, byte ptr [esi + 0747h]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je near ptr loc_6a4baa
loc_6a4b24:
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6a4b4e
movzx ecx, byte ptr [esi + 0773h]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je short loc_6a4baa
loc_6a4b4e:
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6a4b78
movzx edx, byte ptr [esi + 079Fh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je short loc_6a4baa
loc_6a4b78:
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6a4d88
movzx eax, byte ptr [esi + 07CBh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
jne near ptr loc_6a4d88
loc_6a4baa:
mov ax, word ptr [esi + 022h]
cmp ax, 01B9h
je near ptr loc_6a4d88
cmp ax, 01B0h
je near ptr loc_6a4d88
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 028h]
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 024h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld st(0)
fmul dword ptr [eax + 020h]
fld st(1)
fmul dword ptr [eax + 024h]
fstp dword ptr [esp + 018h]
fxch st(1)
fmul dword ptr [eax + 028h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 044h]
fsub st(0), st(1)
fstp dword ptr [esp + 8]
fstp st(0)
fld dword ptr [esi + 048h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 04Ch]
fsub dword ptr [esp + 01Ch]
fst dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fld dword ptr ds:[unk_871030]
fmul dword ptr ds:[unk_871030]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_6a4cd1
fsqrt
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_871030]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_871030]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_871030]
fstp dword ptr [esp + 028h]
fld dword ptr ds:[fOne]
fdiv st(0), st(3)
fst dword ptr [esp + 4]
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 8], ecx
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fstp st(0)
mov dword ptr [esp + 0Ch], edx
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr [esp + 010h], eax
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[unk_858cc4]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6a4cc9
fstp st(0)
fld dword ptr ds:[unk_858cc4]
loc_6a4cc9:
fmul dword ptr ds:[unk_87102c]
jmp short loc_6a4ce7
loc_6a4cd1:
mov al, byte ptr [esi + 0868h]
fstp st(0)
fld dword ptr ds:[unk_87102c]
or al, 040h
mov byte ptr [esi + 0868h], al
loc_6a4ce7:
mov eax, dword ptr [esi + 038Ch]
test eax, 0200000h
je short loc_6a4cfc
fmul dword ptr ds:[unk_858c24]
jmp short loc_6a4d09
loc_6a4cfc:
test eax, 0100000h
je short loc_6a4d09
fmul dword ptr ds:[unk_858cc8]
loc_6a4d09:
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
jne short loc_6a4d2a
fld dword ptr ds:[unk_858f08]
fsub dword ptr ds:[_ZN8CWeather8WetRoadsE]
fmulp st(1), st(0)
loc_6a4d2a:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
sub esp, 0Ch
fmul dword ptr [esi + 08Ch]
mov ecx, esp
fmulp st(1), st(0)
fchs
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
mov dword ptr [ecx], edx
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 024h]
fmul st(0), st(1)
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], edx
fstp st(0)
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov eax, dword ptr [esp + 030h]
or dword ptr [eax], 8
pop esi
add esp, 028h
ret 4
loc_6a4d88:
fld dword ptr [esi + 07D4h]
mov cl, 0B2h
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6a4da5
cmp byte ptr [esi + 0747h], cl
je short loc_6a4dfe
loc_6a4da5:
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6a4dc0
cmp byte ptr [esi + 0773h], cl
je short loc_6a4dfe
loc_6a4dc0:
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6a4ddb
cmp byte ptr [esi + 079Fh], cl
je short loc_6a4dfe
loc_6a4ddb:
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6a4eb1
cmp byte ptr [esi + 07CBh], cl
jne near ptr loc_6a4eb1
loc_6a4dfe:
mov ax, word ptr [esi + 022h]
cmp ax, 01B9h
je near ptr loc_6a4eb1
cmp ax, 01B0h
je near ptr loc_6a4eb1
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 028h]
sub esp, 0Ch
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 024h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld st(0)
fmul dword ptr [eax + 020h]
fld st(1)
fmul dword ptr [eax + 024h]
fstp dword ptr [esp + 024h]
fxch st(1)
fmul dword ptr [eax + 028h]
mov eax, esp
fstp dword ptr [esp + 028h]
fsubr dword ptr [esi + 044h]
fld dword ptr [esi + 048h]
fsub dword ptr [esp + 024h]
fld dword ptr [esi + 04Ch]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 034h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_8d34ac]
fchs
fstp dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax], ecx
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 024h]
fmul dword ptr [esp + 03Ch]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_6a4eb1:
pop esi
add esp, 028h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
