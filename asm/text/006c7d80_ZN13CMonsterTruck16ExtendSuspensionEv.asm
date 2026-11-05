.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern unk_8d33ac:byte
public _ZN13CMonsterTruck16ExtendSuspensionEv
public loc_6c7d90
public loc_6c7dbd
public loc_6c7dce
public loc_6c7dd0
.text segment byte public use32 'CODE'
_ZN13CMonsterTruck16ExtendSuspensionEv:
push ecx
push esi
lea edx, [ecx + 0838h]
mov esi, 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c7d90:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [ecx + 0998h]
fmul dword ptr ds:[unk_8d33ac]
fsubr dword ptr [edx]
fst dword ptr [esp + 4]
fstp dword ptr [edx]
fld dword ptr [esp + 4]
fcomp dword ptr [edx + 050h]
fnstsw ax
test ah, 5
jp short loc_6c7dbd
mov eax, dword ptr [edx + 050h]
jmp short loc_6c7dce
loc_6c7dbd:
fld dword ptr [esp + 4]
fcomp dword ptr [edx + 040h]
fnstsw ax
test ah, 041h
jne short loc_6c7dd0
mov eax, dword ptr [edx + 040h]
loc_6c7dce:
mov dword ptr [edx], eax
loc_6c7dd0:
mov dword ptr [edx - 064h], 03F800000h
add edx, 4
dec esi
jne short loc_6c7d90
pop esi
pop ecx
ret
.text ends
end
