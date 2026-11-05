.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
public _ZN10CPlayerPed17ResetPlayerBreathEv
.text segment byte public use32 'CODE'
_ZN10CPlayerPed17ResetPlayerBreathEv:
push esi
push edi
mov esi, ecx
mov edi, dword ptr [esi + 0480h]
push 8
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fstp dword ptr [edi + 044h]
mov esi, dword ptr [esi + 0480h]
mov eax, dword ptr [esi + 034h]
add esp, 4
and eax, 0FFFFFF7Fh
pop edi
mov dword ptr [esi + 034h], eax
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
