.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _ZN8CVehicle23ActivateBombWhenEnteredEv
public loc_6d25b4
public loc_6d25bd
.text segment byte public use32 'CODE'
_ZN8CVehicle23ActivateBombWhenEnteredEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0460h]
test eax, eax
mov al, byte ptr [esi + 042Ch]
je short loc_6d25bd
test al, 020h
jne short loc_6d25b4
mov al, byte ptr [esi + 04A8h]
and al, 7
cmp al, 5
jne short loc_6d25b4
mov ecx, dword ptr [esi + 04CCh]
test ecx, ecx
lea eax, [esi + 04E0h]
mov word ptr [esi + 04DEh], 03E8h
mov dword ptr [eax], ecx
je short loc_6d25b4
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6d25b4:
or byte ptr [esi + 042Ch], 020h
pop esi
ret
loc_6d25bd:
and al, 0DFh
mov byte ptr [esi + 042Ch], al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
