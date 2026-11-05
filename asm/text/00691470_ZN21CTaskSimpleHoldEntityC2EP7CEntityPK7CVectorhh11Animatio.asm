.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_870B2C:byte
extern _eh_handler_691470:near
extern _getIfpAnimationByName:near
public _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhh11AnimationId12AssocGroupIdb
public loc_6914f0
public loc_691505
.text segment byte public use32 'CODE'
_ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhh11AnimationId12AssocGroupIdb:
push -1
push offset _eh_handler_691470
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edx, dword ptr [esp + 01Ch]
xor eax, eax
mov dword ptr [esi + 8], edx
mov dl, byte ptr [esp + 024h]
lea ecx, [esi + 8]
mov dword ptr [esi], offset __vt__CTask_870B2C
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 018h], dl
mov dl, byte ptr [esp + 028h]
mov byte ptr [esi + 019h], dl
mov edx, dword ptr [esp + 020h]
cmp edx, eax
mov dword ptr [esp + 014h], eax
mov dword ptr [esi + 020h], 0BFh
mov dword ptr [esi + 024h], eax
mov byte ptr [esi + 034h], al
mov byte ptr [esi + 035h], 1
mov byte ptr [esi + 036h], al
mov dword ptr [esi + 038h], eax
je short loc_6914f0
mov edi, dword ptr [edx]
mov dword ptr [esi + 0Ch], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 010h], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 014h], edx
loc_6914f0:
mov edx, dword ptr [ecx]
cmp edx, eax
je short loc_691505
or dword ptr [edx + 01Ch], 0400h
push ecx
mov ecx, dword ptr [ecx]
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_691505:
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 034h]
push ecx
mov dword ptr [esi + 028h], eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov edx, dword ptr [esp + 030h]
push eax
push edx
mov dword ptr [esi + 02Ch], eax
call near ptr _getIfpAnimationByName
mov dword ptr [esi + 030h], eax
mov eax, dword ptr [esi + 02Ch]
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
mov ecx, dword ptr [esp + 01Ch]
add esp, 010h
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 01Ch
.text ends
end
