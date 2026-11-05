.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gCrossHair:byte
extern unk_c8a83c:byte
extern unk_c8a840:byte
extern unk_c8a84c:byte
extern unk_c8a84d:byte
extern unk_c8a84e:byte
extern unk_c8a84f:byte
extern unk_c8a850:byte
extern unk_c8a860:byte
public _ZN14CWeaponEffects10MarkTargetEi7CVectorhhhhfh
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects10MarkTargetEi7CVectorhhhhfh:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
imul eax, eax, 02Ch
lea ecx, [eax + unk_c8a840]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edx
mov cl, byte ptr [esp + 014h]
mov dl, byte ptr [esp + 018h]
mov byte ptr [eax + unk_c8a84c], cl
mov cl, byte ptr [esp + 01Ch]
mov byte ptr [eax + unk_c8a84d], dl
mov dl, byte ptr [esp + 020h]
mov byte ptr [eax + unk_c8a84e], cl
mov ecx, dword ptr [esp + 024h]
mov byte ptr [eax + unk_c8a84f], dl
mov dl, byte ptr [esp + 028h]
mov byte ptr [eax + gCrossHair], 1
mov dword ptr [eax + unk_c8a850], ecx
mov dword ptr [eax + unk_c8a83c], 0FFFFFFFFh
mov byte ptr [eax + unk_c8a860], dl
ret
db 090h
.text ends
end
