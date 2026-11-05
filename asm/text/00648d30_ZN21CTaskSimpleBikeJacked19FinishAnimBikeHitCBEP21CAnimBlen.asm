.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CTaskSimpleBikeJacked19FinishAnimBikeHitCBEP21CAnimBlendAssociationPv
public loc_648d54
.text segment byte public use32 'CODE'
_ZN21CTaskSimpleBikeJacked19FinishAnimBikeHitCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 018h]
cmp ecx, 0Ah
mov dword ptr [eax + 0Ch], 0
mov byte ptr [eax + 8], 1
je short loc_648d54
cmp ecx, 8
je short loc_648d54
mov dword ptr [eax + 010h], 06Ah
ret
loc_648d54:
mov dword ptr [eax + 010h], 069h
ret
db 090h,090h,090h,090h
.text ends
end
