.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern unk_858c24:byte
extern unk_870fd0:byte
public _ZN11CAutomobile23DoHoverSuspensionRatiosEv
public loc_6a4610
public loc_6a4688
public loc_6a4690
public loc_6a46f3
public loc_6a470a
public loc_6a471e
public loc_6a47cd
public loc_6a47e5
.text segment byte public use32 'CODE'
_ZN11CAutomobile23DoHoverSuspensionRatiosEv:
sub esp, 070h
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jnp near ptr loc_6a47e5
test byte ptr [ebp + 042Bh], 040h
jne near ptr loc_6a47e5
push ebx
push esi
push edi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [eax + 02Ch]
mov dword ptr [esp + 018h], ecx
xor esi, esi
lea ebx, [ebp + 0724h]
lea edi, [ebp + 07D4h]
jmp short loc_6a4610
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6a4610:
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [edx + 010h]
mov eax, dword ptr [ebp + 014h]
add ecx, esi
push ecx
push eax
lea edx, [esp + 070h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [ecx + 010h]
lea ecx, [edx + esi*1 + 010h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [ebp + 014h]
push ecx
push eax
lea edx, [esp + 088h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [edi]
mov ecx, dword ptr [eax]
fcomp dword ptr ds:[unk_870fd0]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], eax
fnstsw ax
add esp, 018h
mov dword ptr [esp + 020h], ecx
test ah, 5
mov dword ptr [esp + 024h], edx
jp short loc_6a4688
mov eax, dword ptr [ebx + 8]
mov dword ptr [esp + 01Ch], eax
jmp short loc_6a4690
loc_6a4688:
mov dword ptr [esp + 01Ch], 0C2C80000h
loc_6a4690:
push 0
push 0
lea eax, [esp + 018h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
push edx
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je near ptr loc_6a47cd
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_6a47cd
fld dword ptr [esp + 028h]
fsub dword ptr ds:[fOne]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_6a47cd
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jp short loc_6a46f3
mov dword ptr [edi], 03F7FFF58h
jmp short loc_6a471e
loc_6a46f3:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne short loc_6a470a
mov dword ptr [edi], 0
jmp short loc_6a471e
loc_6a470a:
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 028h]
fdivp st(1), st(0)
fstp dword ptr [edi]
loc_6a471e:
fld dword ptr [esp + 020h]
mov ecx, dword ptr [edi]
fsub dword ptr [esp + 02Ch]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 024h]
mov dword ptr [esp + 044h], 0
fsub dword ptr [esp + 030h]
mov dword ptr [esp + 048h], 0
fld dword ptr [esp + 028h]
mov dword ptr [esp + 04Ch], 03F800000h
fsub dword ptr [esp + 034h]
mov byte ptr [ebx + 023h], 027h
fstp dword ptr [esp + 058h]
fxch st(1)
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 05Ch]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
fxch st(1)
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 03Ch]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 028h], edx
mov edx, ebx
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 048h]
lea ecx, [ebx + 010h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
loc_6a47cd:
add esi, 020h
add edi, 4
add ebx, 02Ch
cmp esi, 080h
jl near ptr loc_6a4610
pop edi
pop esi
pop ebx
loc_6a47e5:
pop ebp
add esp, 070h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
