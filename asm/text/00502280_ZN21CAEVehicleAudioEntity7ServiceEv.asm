.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility19FindVehicleOfPlayerEv:near
extern _ZN21CAEVehicleAudioEntity14ProcessVehicleEP9CPhysical:near
extern _ZN21CAEVehicleAudioEntity15s_pPlayerDriverE:byte
extern _ZN21CAEVehicleAudioEntity18JustWreckedVehicleEv:near
extern _ZN21CAEVehicleAudioEntity21TurnOnRadioForVehicleEv:near
extern _ZN21CAEVehicleAudioEntity22TurnOffRadioForVehicleEv:near
extern _ZN21CAEVehicleAudioEntity27JustGotOutOfVehicleAsDriverEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_4f5700:near
extern sub_4f5ba0:near
public _ZN21CAEVehicleAudioEntity7ServiceEv
public loc_5022c7
public loc_5022ce
public loc_5022f2
public loc_50230f
public loc_502311
public loc_502335
public loc_502346
public loc_502362
public loc_50237a
public loc_502381
public loc_502385
public loc_5023a1
public loc_5023a8
public loc_5023c5
public loc_5023c8
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity7ServiceEv:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 0A4h]
test al, al
je near ptr loc_5023c5
mov al, byte ptr [esi + 0A5h]
test al, al
push ebx
push edi
mov edi, dword ptr [esi + 4]
je short loc_5022ce
mov ecx, dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE]
test ecx, ecx
je short loc_5022ce
mov al, byte ptr [esi + 0A7h]
test al, al
jne short loc_5022ce
cmp dword ptr [ecx + 0530h], 03Fh
je short loc_5022c7
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_5022ce
loc_5022c7:
mov ecx, esi
call near ptr sub_4f5ba0
loc_5022ce:
mov eax, dword ptr [esi + 4]
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 028h
sete bl
test bl, bl
je short loc_5022f2
mov al, byte ptr [esi + 0A8h]
test al, al
jne short loc_5022f2
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity18JustWreckedVehicleEv
loc_5022f2:
mov byte ptr [esi + 0A8h], bl
mov ecx, dword ptr [edi + 0460h]
test ecx, ecx
je short loc_50230f
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_50230f
mov bl, 1
jmp short loc_502311
loc_50230f:
xor bl, bl
loc_502311:
call near ptr _ZN15CAEAudioUtility19FindVehicleOfPlayerEv
cmp eax, dword ptr [esi + 4]
sete al
test al, al
mov byte ptr [esp + 0Fh], al
je near ptr loc_5023c8
test bl, bl
jne near ptr loc_5023c8
mov byte ptr [esp + 0Eh], 1
loc_502335:
mov al, byte ptr [esi + 0A5h]
test al, al
je short loc_502346
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity27JustGotOutOfVehicleAsDriverEv
loc_502346:
mov al, byte ptr [esp + 0Eh]
test al, al
je short loc_502362
mov al, byte ptr [esi + 0A6h]
test al, al
jne short loc_502362
mov al, byte ptr [esi + 0A5h]
test al, al
je short loc_50237a
loc_502362:
test bl, bl
je short loc_502385
mov al, byte ptr [esi + 0A5h]
test al, al
jne short loc_502381
mov al, byte ptr [esi + 0A6h]
test al, al
jne short loc_502381
loc_50237a:
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity21TurnOnRadioForVehicleEv
loc_502381:
test bl, bl
jne short loc_5023a8
loc_502385:
mov al, byte ptr [esp + 0Fh]
test al, al
jne short loc_5023a8
mov al, byte ptr [esi + 0A5h]
test al, al
jne short loc_5023a1
mov al, byte ptr [esi + 0A6h]
test al, al
je short loc_5023a8
loc_5023a1:
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22TurnOffRadioForVehicleEv
loc_5023a8:
mov eax, dword ptr [esi + 4]
mov dl, byte ptr [esp + 0Eh]
push eax
mov ecx, esi
mov byte ptr [esi + 0A5h], bl
mov byte ptr [esi + 0A6h], dl
call near ptr _ZN21CAEVehicleAudioEntity14ProcessVehicleEP9CPhysical
pop edi
pop ebx
loc_5023c5:
pop esi
pop ecx
ret
loc_5023c8:
test bl, bl
mov byte ptr [esp + 0Eh], 0
je near ptr loc_502335
mov al, byte ptr [esi + 0A5h]
test al, al
jne short loc_502362
mov ecx, esi
call near ptr sub_4f5700
jmp near ptr loc_502362
db 090h,090h,090h,090h,090h
.text ends
end
