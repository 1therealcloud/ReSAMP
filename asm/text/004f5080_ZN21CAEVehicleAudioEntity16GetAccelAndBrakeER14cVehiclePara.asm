.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN21CAEVehicleAudioEntity15s_pPlayerDriverE:byte
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZNK4CPed7IsAliveEv:near
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern sniperZoomValue:byte
public _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams
public loc_4f50c8
public loc_4f50e3
public loc_4f50e9
public loc_4f513c
public loc_4f5169
public loc_4f5183
public loc_4f51d8
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
push esi
push edi
jne near ptr loc_4f5183
mov edi, dword ptr [esp + 0Ch]
fld dword ptr ds:[fOne]
mov esi, dword ptr [edi + 010h]
fcomp dword ptr [esi + 049Ch]
fnstsw ax
test ah, 5
jnp short loc_4f50c8
fld dword ptr [esi + 049Ch]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4f50c8
fld dword ptr ds:[fZero]
jmp short loc_4f50e9
loc_4f50c8:
fld dword ptr ds:[fOne]
fcomp dword ptr [esi + 049Ch]
fnstsw ax
test ah, 5
jp short loc_4f50e3
fld dword ptr ds:[fOne]
jmp short loc_4f50e9
loc_4f50e3:
fld dword ptr [esi + 049Ch]
loc_4f50e9:
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
fld dword ptr ds:[fOne]
mov word ptr [edi + 020h], ax
fcomp dword ptr [esi + 04A0h]
fnstsw ax
test ah, 5
jnp short loc_4f513c
fld dword ptr [esi + 04A0h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4f513c
fld dword ptr ds:[fZero]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov word ptr [edi + 022h], ax
pop edi
pop esi
ret 4
loc_4f513c:
fld dword ptr ds:[fOne]
fcomp dword ptr [esi + 04A0h]
fnstsw ax
test ah, 5
jp short loc_4f5169
fld dword ptr ds:[fOne]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov word ptr [edi + 022h], ax
pop edi
pop esi
ret 4
loc_4f5169:
fld dword ptr [esi + 04A0h]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov word ptr [edi + 022h], ax
pop edi
pop esi
ret 4
loc_4f5183:
mov eax, dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE]
push ebx
xor ebx, ebx
cmp eax, ebx
je short loc_4f51d8
cmp byte ptr [ecx + 0A7h], bl
jne short loc_4f51d8
cmp dword ptr [eax + 0530h], 03Fh
je short loc_4f51d8
mov ecx, eax
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4f51d8
mov ecx, dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov esi, eax
mov ecx, esi
call near ptr _ZN4CPad13GetAccelerateEv
mov edi, dword ptr [esp + 010h]
mov ecx, esi
mov word ptr [edi + 020h], ax
call near ptr _ZN4CPad8GetBrakeEv
pop ebx
mov word ptr [edi + 022h], ax
pop edi
pop esi
ret 4
loc_4f51d8:
mov eax, dword ptr [esp + 010h]
mov word ptr [eax + 020h], bx
mov word ptr [eax + 022h], bx
pop ebx
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
