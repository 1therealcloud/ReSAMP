.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN26CTaskSimpleThrowProjectile27FinishAnimThrowProjectileCBEP21CAnimBlendAssociationPv
public loc_61f8a5
.text segment byte public use32 'CODE'
_ZN26CTaskSimpleThrowProjectile27FinishAnimThrowProjectileCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov dl, byte ptr [eax + 9]
xor ecx, ecx
db 03Ah,0D1h ; cmp dl, cl
mov dword ptr [eax + 0Ch], ecx
jne short loc_61f8a5
mov byte ptr [eax + 9], 1
ret
loc_61f8a5:
mov byte ptr [eax + 8], 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
