.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_c8a83c:byte
public _ZN14CWeaponEffects14ClearCrossHairEi
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects14ClearCrossHairEi:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul ecx, ecx, 02Ch
add eax, 0190h
mov dword ptr [ecx + unk_c8a83c], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
