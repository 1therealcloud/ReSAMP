.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats23UpdateFatAndMuscleStatsEj:near
extern __ftol2:near
extern unk_b78f90:byte
public _ZN6CStats23UpdateStatsWhenFightingEv
.text segment byte public use32 'CODE'
_ZN6CStats23UpdateStatsWhenFightingEv:
fld dword ptr ds:[unk_b78f90]
call near ptr __ftol2
push eax
call near ptr _ZN6CStats23UpdateFatAndMuscleStatsEj
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
