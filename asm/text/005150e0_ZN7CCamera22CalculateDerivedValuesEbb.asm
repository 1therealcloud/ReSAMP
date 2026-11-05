.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z6InvertRK7CMatrix:near
extern _ZN7CCamera22CalculateFrustumPlanesEb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _eh_handler_5150e0:near
extern fOne:byte
extern fZero:byte
public _ZN7CCamera22CalculateDerivedValuesEbb
public loc_515172
public loc_51518e
public loc_5151cd
public loc_5151e5
.text segment byte public use32 'CODE'
_ZN7CCamera22CalculateDerivedValuesEbb:
push -1
push offset _eh_handler_5150e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push esi
mov esi, ecx
lea eax, [esi + 0974h]
push eax
lea ecx, [esp + 8]
push ecx
call near ptr _Z6InvertRK7CMatrix
add esp, 8
push eax
lea ecx, [esi + 0A4Ch]
mov dword ptr [esp + 058h], 0
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 4]
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov edx, dword ptr [esp + 05Ch]
push edx
mov ecx, esi
call near ptr _ZN7CCamera22CalculateFrustumPlanesEb
fld dword ptr [esi + 0984h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_515172
fld dword ptr [esi + 0988h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_515172
mov dword ptr [esi + 0984h], 038D1B717h
jmp short loc_51518e
loc_515172:
mov al, byte ptr [esp + 060h]
test al, al
je short loc_51518e
fld dword ptr [esi + 0984h]
fld dword ptr [esi + 0988h]
fpatan
fstp dword ptr [esi + 0150h]
loc_51518e:
fld dword ptr [esi + 0984h]
fst dword ptr [esi + 0DCh]
fld dword ptr [esi + 0988h]
fst dword ptr [esi + 0E0h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5151cd
fstp st(0)
mov dword ptr [esi + 0DCh], 03F800000h
jmp short loc_5151e5
loc_5151cd:
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esi + 0DCh]
fmul st(0), st(1)
fstp dword ptr [esi + 0E0h]
loc_5151e5:
mov ecx, dword ptr [esp + 04Ch]
fstp st(0)
fstp st(0)
pop esi
mov dword ptr fs:[0], ecx
add esp, 054h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
