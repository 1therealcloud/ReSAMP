.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern gCrossHair:byte
extern unk_c8a890:byte
public _ZN14CWeaponEffects26ClearCrossHairsImmediatelyEv
public loc_742cd0
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects26ClearCrossHairsImmediatelyEv:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, -064h
mov eax, offset gCrossHair
mov edi, edi
loc_742cd0:
mov dword ptr [eax + 4], ecx
mov byte ptr [eax], 0
add eax, 02Ch
cmp eax, offset unk_c8a890
jl short loc_742cd0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
