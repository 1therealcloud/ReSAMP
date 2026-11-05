.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern fOne:byte
public _ZN11CAutomobile12BreakTowLinkEv
public loc_6a4435
public loc_6a4443
public loc_6a4458
public loc_6a4474
public loc_6a4485
public loc_6a44a6
.text segment byte public use32 'CODE'
_ZN11CAutomobile12BreakTowLinkEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 04C4h]
test eax, eax
push edi
lea edi, [esi + 04C4h]
je short loc_6a4443
mov ecx, dword ptr [eax + 04C8h]
add eax, 04C8h
test ecx, ecx
je short loc_6a4435
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov eax, dword ptr [edi]
mov dword ptr [eax + 04C8h], 0
loc_6a4435:
mov ecx, dword ptr [edi]
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_6a4443:
mov dl, byte ptr [esi + 036h]
mov al, dl
shr al, 3
cmp al, 0Ah
je short loc_6a4458
cmp al, 0Bh
je short loc_6a4458
pop edi
xor al, al
pop esi
ret
loc_6a4458:
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_6a4485
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6a4474
and byte ptr [esi + 036h], 7
pop edi
mov al, 1
pop esi
ret
loc_6a4474:
mov cl, byte ptr [esi + 036h]
and cl, 7
or cl, 018h
pop edi
mov byte ptr [esi + 036h], cl
mov al, 1
pop esi
ret
loc_6a4485:
fld dword ptr [esi + 04C0h]
and dl, 7
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6a44a6
or dl, 028h
pop edi
mov byte ptr [esi + 036h], dl
mov al, 1
pop esi
ret
loc_6a44a6:
or dl, 020h
pop edi
mov byte ptr [esi + 036h], dl
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
