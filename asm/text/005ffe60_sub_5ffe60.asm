.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK4CPed7IsAliveEv:near
public sub_5ffe60
public loc_5ffe9b
public loc_5ffeab
public loc_5ffec2
public loc_5ffecc
.text segment byte public use32 'CODE'
sub_5ffe60:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_5ffecc
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_5ffec2
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_5ffec2
cmp byte ptr [edi + 0484h], 2
jne short loc_5ffe9b
push edi
push 0
mov ecx, esi
call near ptr _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed
loc_5ffe9b:
mov ecx, dword ptr [esi + 04Ch]
add esi, 04Ch
test ecx, ecx
je short loc_5ffeab
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5ffeab:
mov ecx, dword ptr [edi + 058Ch]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_5ffecc
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop edi
pop esi
ret 4
loc_5ffec2:
push edi
push 0
mov ecx, esi
call near ptr _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed
loc_5ffecc:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
