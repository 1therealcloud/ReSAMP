.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern gCrossHair:byte
extern unk_c8a83c:byte
public _ZN14CWeaponEffects25ClearCrossHairImmediatelyEi
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects25ClearCrossHairImmediatelyEi:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul eax, eax, 02Ch
add ecx, -064h
mov dword ptr [eax + unk_c8a83c], ecx
mov byte ptr [eax + gCrossHair], 0
ret
db 090h,090h
.text ends
end
