.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern fOne:byte
extern unk_858b1c:byte
extern unk_858ce8:byte
public _ZN11CPopulation25PedCreationDistMultiplierEv
public loc_611737
public loc_61174f
public loc_611755
.text segment byte public use32 'CODE'
_ZN11CPopulation25PedCreationDistMultiplierEv:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_61174f
push ebx
push esi
push edi
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
push 0
push -1
mov esi, eax
call near ptr _Z17FindPlayerVehicleib
push 0
push -1
mov edi, eax
call near ptr _Z17FindPlayerVehicleib
push 0
push -1
mov ebx, eax
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [eax + 048h]
fmul dword ptr [ebx + 048h]
add esp, 020h
fld dword ptr [edi + 044h]
pop edi
fmul dword ptr [esi + 044h]
pop esi
pop ebx
faddp st(1), st(0)
fsqrt
fsub dword ptr ds:[unk_858b1c]
fadd dword ptr ds:[fOne]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_611737
fstp st(0)
fld dword ptr ds:[fOne]
ret
loc_611737:
fld dword ptr ds:[unk_858ce8]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_611755
fstp st(0)
fld dword ptr ds:[unk_858ce8]
ret
loc_61174f:
fld dword ptr ds:[fOne]
loc_611755:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
