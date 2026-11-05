.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN17CVehicleModelInfo22SetEnvMapCoeffAtomicCBEP8RpAtomicPv:near
extern __ftol2:near
extern _floor:near
extern unk_858c4c:byte
public _ZN17CVehicleModelInfo14SetEnvMapCoeffEf
public loc_4c9837
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo14SetEnvMapCoeffEf:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[unk_858c4c]
sub esp, 8
mov esi, ecx
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
pop esi
je short loc_4c9837
push eax
push offset _ZN17CVehicleModelInfo22SetEnvMapCoeffAtomicCBEP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_4c9837:
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
