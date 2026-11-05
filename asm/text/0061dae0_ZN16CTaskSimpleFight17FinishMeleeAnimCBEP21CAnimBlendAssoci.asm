.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CTaskSimpleFight17FinishMeleeAnimCBEP21CAnimBlendAssociationPv
public loc_61daf6
public loc_61db02
public loc_61db0e
public loc_61db2b
public loc_61db2e
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleFight17FinishMeleeAnimCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
cmp dword ptr [eax + 01Ch], ecx
jne short loc_61daf6
mov dword ptr [eax + 01Ch], 0
jmp short loc_61db02
loc_61daf6:
cmp dword ptr [eax + 020h], ecx
jne short loc_61db02
mov dword ptr [eax + 020h], 0
loc_61db02:
cmp word ptr [ecx + 02Ch], 02Fh
mov dl, 1
jne short loc_61db0e
mov byte ptr [eax + 8], dl
loc_61db0e:
mov ecx, dword ptr [eax + 020h]
test ecx, ecx
jne short loc_61db2e
mov cl, byte ptr [eax + 027h]
cmp cl, 010h
je short loc_61db2b
cmp cl, 011h
je short loc_61db2b
cmp cl, 0Fh
je short loc_61db2b
db 03Ah,0CAh ; cmp cl, dl
jne short loc_61db2e
loc_61db2b:
mov byte ptr [eax + 8], dl
loc_61db2e:
ret
db 090h
.text ends
end
