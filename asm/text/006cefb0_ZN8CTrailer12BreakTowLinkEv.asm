.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN8CTrailer12BreakTowLinkEv
public loc_6cefd3
public loc_6ceffa
public loc_6cf008
public loc_6cf01f
.text segment byte public use32 'CODE'
_ZN8CTrailer12BreakTowLinkEv:
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 04C4h]
test eax, eax
lea esi, [edi + 04C4h]
je short loc_6cefd3
push 0
push 072h
lea ecx, [eax + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6cefd3:
mov eax, dword ptr [esi]
test eax, eax
je short loc_6cf008
mov ecx, dword ptr [eax + 04C8h]
add eax, 04C8h
test ecx, ecx
je short loc_6ceffa
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov eax, dword ptr [esi]
mov dword ptr [eax + 04C8h], 0
loc_6ceffa:
mov ecx, dword ptr [esi]
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_6cf008:
mov al, byte ptr [edi + 036h]
mov cl, al
shr cl, 3
cmp cl, 0Ah
je short loc_6cf01f
cmp cl, 0Bh
je short loc_6cf01f
pop edi
xor al, al
pop esi
ret
loc_6cf01f:
and al, 7
or al, 020h
mov byte ptr [edi + 036h], al
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
