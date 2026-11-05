.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern apCarsToKeep:byte
extern unk_858f4c:byte
extern unk_96907c:byte
public _ZN8CCarCtrl23PruneVehiclesOfInterestEv
public loc_423f50
public loc_423f6e
public loc_423f77
.text segment byte public use32 'CODE'
_ZN8CCarCtrl23PruneVehiclesOfInterestEv:
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and eax, 03Fh
sub esp, 0Ch
cmp al, 013h
jne short loc_423f77
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858f4c]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_423f77
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
xor edx, edx
xor eax, eax
push esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_423f50:
cmp dword ptr [eax + apCarsToKeep], edx
je short loc_423f6e
mov esi, dword ptr [eax + unk_96907c]
add esi, 02BF20h
cmp ecx, esi
jbe short loc_423f6e
mov dword ptr [eax + apCarsToKeep], edx
loc_423f6e:
add eax, 4
cmp eax, 8
jl short loc_423f50
pop esi
loc_423f77:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
