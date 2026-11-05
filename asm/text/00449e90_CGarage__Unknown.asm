.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGarage__IsAnyOtherCarTouchingGarage:near
extern CGarage__IsAnyOtherPedTouchingGarage:near
extern CPlaceable__SetPositionVector:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf:near
extern unk_858b8c:byte
extern unk_858ee8:byte
public CGarage__Unknown
public loc_449ede
public loc_449f44
public loc_449f51
public loc_449fa5
public loc_449fc4
public loc_449fe1
public loc_449fe2
.text segment byte public use32 'CODE'
CGarage__Unknown:
sub esp, 024h
push esi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
mov ecx, esi
call near ptr CGarage__IsAnyOtherCarTouchingGarage
test al, al
jne near ptr loc_449fe2
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call near ptr CGarage__IsAnyOtherPedTouchingGarage
test al, al
jne near ptr loc_449fe2
push edi
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_449ede
lea eax, [edi + 4]
loc_449ede:
test ecx, ecx
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
mov edx, dword ptr [eax]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fld dword ptr [esi + 034h]
mov dword ptr [esp + 014h], edx
fadd dword ptr [esi + 030h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 01Ch]
mov eax, dword ptr [esp + 0Ch]
fadd dword ptr [esi + 8]
mov dword ptr [esp + 018h], eax
lea eax, [ecx + 030h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], edx
jne short loc_449f44
lea eax, [edi + 4]
loc_449f44:
test ecx, ecx
fld dword ptr [eax + 8]
lea eax, [ecx + 030h]
jne short loc_449f51
lea eax, [edi + 4]
loc_449f51:
fld dword ptr [esp + 014h]
fsub dword ptr [eax]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 0Ch]
fsub dword ptr [eax + 8]
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 5
jp short loc_449fa5
mov eax, dword ptr [esp + 014h]
fstp st(0)
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 030h], eax
mov ecx, dword ptr [edi + 014h]
mov dword ptr [ecx + 034h], edx
jmp short loc_449fc4
loc_449fa5:
fdivr dword ptr ds:[unk_858ee8]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fadd dword ptr [ecx + 030h]
fstp dword ptr [ecx + 030h]
mov eax, dword ptr [edi + 014h]
fmul dword ptr [esp + 0Ch]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
loc_449fc4:
push 03E99999Ah
push edi
mov ecx, esi
call near ptr _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
test al, al
jne short loc_449fe1
lea eax, [esp + 020h]
push eax
mov ecx, edi
call near ptr CPlaceable__SetPositionVector
loc_449fe1:
pop edi
loc_449fe2:
pop esi
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
