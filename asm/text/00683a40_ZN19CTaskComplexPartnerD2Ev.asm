.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV19CTaskComplexPartner:byte
extern _eh_handler_683a40:near
extern gta_empty_string:byte
public _ZN19CTaskComplexPartnerD2Ev
public loc_683a7c
public loc_683aab
public loc_683aaf
.text segment byte public use32 'CODE'
_ZN19CTaskComplexPartnerD2Ev:
push -1
push offset _eh_handler_683a40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebp
mov ebp, ecx
mov dword ptr [esp + 4], ebp
mov dword ptr [ebp], offset _ZTV19CTaskComplexPartner
mov ecx, dword ptr [ebp + 038h]
test ecx, ecx
lea eax, [ebp + 038h]
mov dword ptr [esp + 010h], 0
je short loc_683a7c
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_683a7c:
mov al, byte ptr [ebp + 06Eh]
test al, al
je short loc_683aaf
push esi
push edi
lea eax, [ebp + 05Eh]
mov edi, offset gta_empty_string
mov esi, eax
mov ecx, 1
xor edx, edx
repe cmpsb
pop edi
pop esi
je short loc_683aab
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 8
loc_683aab:
mov byte ptr [ebp + 06Eh], 0
loc_683aaf:
mov ecx, ebp
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop ebp
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
