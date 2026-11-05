.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _ZN12CEventDamage4FromERKS_
public loc_4ad9da
.text segment byte public use32 'CODE'
_ZN12CEventDamage4FromERKS_:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [eax], ecx
je short loc_4ad9da
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ad9da:
mov eax, dword ptr [edi + 018h]
mov dword ptr [esi + 018h], eax
mov ecx, dword ptr [edi + 01Ch]
mov dword ptr [esi + 01Ch], ecx
mov edx, dword ptr [edi + 020h]
mov cl, byte ptr [esi + 025h]
mov dword ptr [esi + 020h], edx
mov al, byte ptr [edi + 024h]
mov byte ptr [esi + 024h], al
xor cl, byte ptr [edi + 025h]
mov dl, byte ptr [esi + 025h]
and cl, 1
xor dl, cl
mov byte ptr [esi + 025h], dl
lea edx, [edi + 038h]
mov ecx, dword ptr [edx]
lea eax, [esi + 038h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [edi + 028h]
mov dword ptr [esi + 028h], eax
mov ecx, dword ptr [edi + 02Ch]
mov dword ptr [esi + 02Ch], ecx
mov edx, dword ptr [edi + 030h]
mov cl, byte ptr [esi + 025h]
mov dword ptr [esi + 030h], edx
mov eax, dword ptr [edi + 034h]
mov dword ptr [esi + 034h], eax
xor cl, byte ptr [edi + 025h]
mov al, byte ptr [esi + 025h]
and cl, 4
xor al, cl
mov byte ptr [esi + 025h], al
mov cl, al
mov al, byte ptr [edi + 025h]
xor al, cl
and al, 2
xor al, cl
mov byte ptr [esi + 025h], al
mov cl, byte ptr [edi + 025h]
xor cl, al
and cl, 8
xor cl, al
mov byte ptr [esi + 025h], cl
mov dl, byte ptr [edi + 025h]
xor dl, cl
and dl, 010h
xor dl, cl
pop edi
mov byte ptr [esi + 025h], dl
pop esi
ret 4
db 090h
.text ends
end
