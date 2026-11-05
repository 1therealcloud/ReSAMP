.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN9CGangWars13PointOfAttackE:byte
extern _ZN9CGangWars5Gang1E:byte
extern _ZN9CGangWars6State2E:byte
extern fTrainPlaneLODDistance:byte
extern unk_96abcc:byte
public _ZN9CGangWars32TellStreamingWhichGangsAreNeededEPi
public loc_443dac
.text segment byte public use32 'CODE'
_ZN9CGangWars32TellStreamingWhichGangsAreNeededEPi:
mov eax, dword ptr ds:[_ZN9CGangWars6State2E]
sub esp, 0Ch
test eax, eax
je short loc_443dac
db 08Dh,044h,024h,00h ; lea eax, [esp]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr ds:[_ZN9CGangWars13PointOfAttackE]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_96abcc]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 5
jp short loc_443dac
mov ecx, dword ptr ds:[_ZN9CGangWars5Gang1E]
mov eax, dword ptr [esp + 010h]
mov edx, 1
shl edx, cl
or dword ptr [eax], edx
loc_443dac:
add esp, 0Ch
ret
.text ends
end
