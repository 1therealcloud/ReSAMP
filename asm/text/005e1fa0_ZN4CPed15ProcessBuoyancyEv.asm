.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CEvent_85B4C8__ctor:near
extern CPlaceable__GetMatrix:near
extern _CEvent_85B4C8__destructor:near
extern _ZN10CPlayerPed18HandlePlayerBreathEbf:near
extern _ZN10CTimeCycle13GetAmbientRedEv:near
extern _ZN10CTimeCycle14GetAmbientBlueEv:near
extern _ZN10CTimeCycle15GetAmbientGreenEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN4CPed26GetTransformedBonePositionER5RwV3djb:near
extern _ZN4Fx_c18TriggerWaterSplashER7CVector:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9cBuoyancy15ProcessBuoyancyEP9CPhysicalfP7CVectorS3_:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern __CIpow:near
extern _eh_handler_5e1fa0:near
extern _rand:near
extern fZero:byte
extern g_fx:byte
extern gravity:byte
extern mod_Buoyancy:byte
extern sub_506f00:near
extern unk_858b3c:byte
extern unk_858b90:byte
extern unk_858cc8:byte
extern unk_858f14:byte
extern unk_859bb4:byte
extern unk_86c308:byte
extern unk_86c310:byte
extern unk_c1c8f4:byte
public _ZN4CPed15ProcessBuoyancyEv
public loc_5e1fe1
public loc_5e1fe9
public loc_5e2065
public loc_5e2090
public loc_5e20aa
public loc_5e20ad
public loc_5e214b
public loc_5e21cd
public loc_5e21d0
public loc_5e2245
public loc_5e22a0
public loc_5e22a3
public loc_5e22d9
public loc_5e2343
public loc_5e2358
public loc_5e2380
public loc_5e23a9
public loc_5e23fd
public loc_5e2425
public loc_5e2471
public loc_5e24d5
public loc_5e2516
public loc_5e2518
.text segment byte public use32 'CODE'
_ZN4CPed15ProcessBuoyancyEv:
mov eax, dword ptr fs:[0]
fld dword ptr ds:[unk_858f14]
push -1
push offset _eh_handler_5e1fa0
push eax
mov dword ptr fs:[0], esp
sub esp, 068h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_5e2516
mov eax, dword ptr [esi + 0530h]
cmp eax, 037h
je short loc_5e1fe1
cmp eax, 036h
jne short loc_5e1fe9
loc_5e1fe1:
fstp st(0)
fld dword ptr ds:[unk_859bb4]
loc_5e1fe9:
fmul dword ptr [esi + 08Ch]
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 03Ch]
fmul dword ptr ds:[gravity]
push ecx
push ecx
mov ecx, offset mod_Buoyancy
fstp dword ptr [esp]
push esi
call near ptr _ZN9cBuoyancy15ProcessBuoyancyEP9CPhysicalfP7CVectorS3_
test al, al
je near ptr loc_5e24d5
test byte ptr [esi + 046Ch], 1
je short loc_5e2090
mov eax, dword ptr [esi + 0584h]
test eax, eax
je short loc_5e2090
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 2
jne short loc_5e2090
cmp dword ptr [eax + 0590h], 5
jne short loc_5e2090
test dword ptr [eax + 040h], 020000000h
jne short loc_5e2090
mov edx, dword ptr [esi + 040h]
mov ecx, dword ptr [esi + 047Ch]
and edx, 0FFFFFEFFh
mov dword ptr [esi + 040h], edx
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
je near ptr loc_5e2518
loc_5e2065:
mov esi, dword ptr [esi + 047Ch]
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fadd dword ptr [eax + 054h]
fstp dword ptr [eax + 054h]
mov ecx, dword ptr [esp + 070h]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 074h
ret
loc_5e2090:
mov eax, dword ptr [esi + 0480h]
test eax, eax
je near ptr loc_5e214b
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e20aa
add eax, 030h
jmp short loc_5e20ad
loc_5e20aa:
lea eax, [esi + 4]
loc_5e20ad:
mov ecx, dword ptr [eax]
push 0
push 0
push 0
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
push 0
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 8]
push 0
mov dword ptr [esp + 02Ch], eax
fld dword ptr [esp + 02Ch]
fsub dword ptr ds:[unk_858b3c]
push 1
push 0
lea ecx, [esp + 028h]
push ecx
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
lea edx, [esp + 064h]
push edx
push eax
lea ecx, [esp + 038h]
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_5e214b
mov ecx, dword ptr [esp + 0Ch]
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
jne short loc_5e214b
cmp dword ptr [ecx + 0590h], 5
jne short loc_5e214b
test dword ptr [ecx + 040h], 020000000h
jne short loc_5e214b
call near ptr CPlaceable__GetMatrix
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5e214b
and dword ptr [esi + 040h], 0FFFFFEFFh
mov ecx, dword ptr [esp + 070h]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 074h
ret
loc_5e214b:
call near ptr _ZN10CTimeCycle13GetAmbientRedEv
fstp st(0)
call near ptr _ZN10CTimeCycle15GetAmbientGreenEv
fstp st(0)
call near ptr _ZN10CTimeCycle14GetAmbientBlueEv
fstp st(0)
call near ptr _rand
test dword ptr [esi + 040h], 08000000h
jne near ptr loc_5e2245
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[unk_86c310]
fnstsw ax
test ah, 5
jp near ptr loc_5e2245
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr [esi + 04Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 048h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b90]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b90]
je short loc_5e21cd
add eax, 030h
jmp short loc_5e21d0
loc_5e21cd:
lea eax, [esi + 4]
loc_5e21d0:
fld dword ptr [esp + 0Ch]
push 0
fadd dword ptr [eax + 8]
push 1
lea edx, [esp + 014h]
push edx
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
fxch st(1)
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fadd dword ptr [eax]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 020h], eax
mov eax, ecx
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_5e2245
mov eax, dword ptr [esp + 0Ch]
lea ecx, [esp + 010h]
push ecx
mov ecx, offset g_fx
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN4Fx_c18TriggerWaterSplashER7CVector
push 1
push 0C2C80000h
push esi
mov ecx, offset AudioEngine
call near ptr sub_506f00
loc_5e2245:
mov ecx, dword ptr [esi + 040h]
mov eax, dword ptr [esp + 020h]
or ecx, 08000100h
sub esp, 0Ch
mov dword ptr [esi + 040h], ecx
mov ecx, dword ptr [esp + 030h]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr [esp + 028h]
fdiv dword ptr [esi + 08Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[gravity]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_5e2343
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e22a0
add eax, 030h
jmp short loc_5e22a3
loc_5e22a0:
lea eax, [esi + 4]
loc_5e22a3:
fld dword ptr [eax + 8]
fadd dword ptr ds:[unk_858cc8]
fcomp dword ptr ds:[unk_c1c8f4]
fnstsw ax
test ah, 5
jnp near ptr loc_5e2343
test byte ptr [esi + 046Ch], 1
je short loc_5e22d9
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne near ptr loc_5e2065
loc_5e22d9:
mov eax, dword ptr [esi + 0480h]
test eax, eax
je near ptr loc_5e2518
push 0
push 5
lea ecx, [esp + 034h]
push ecx
mov ecx, esi
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 03DCCCCCDh
call near ptr _ZN4CPed26GetTransformedBonePositionER5RwV3djb
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_c1c8f4]
fnstsw ax
test ah, 5
jp near ptr loc_5e2518
push 03F800000h
push 1
mov ecx, esi
call near ptr _ZN10CPlayerPed18HandlePlayerBreathEbf
mov ecx, dword ptr [esp + 070h]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 074h
ret
loc_5e2343:
mov eax, dword ptr [esi + 0598h]
xor bl, bl
test eax, eax
je short loc_5e2358
cmp eax, 1
jne near ptr loc_5e2471
loc_5e2358:
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
je short loc_5e2380
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov dword ptr [eax + 054h], 0
mov bl, 1
jmp short loc_5e23fd
loc_5e2380:
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_5e23a9
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0FEh
jne short loc_5e23a9
mov bl, 1
jmp short loc_5e23fd
loc_5e23a9:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
fmul dword ptr [esi + 08Ch]
lea ecx, [esp + 014h]
fmul dword ptr ds:[gravity]
fdivr dword ptr [esp + 02Ch]
fstp dword ptr [esp]
call near ptr CEvent_85B4C8__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 014h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 080h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 078h], 0FFFFFFFFh
call near ptr _CEvent_85B4C8__destructor
loc_5e23fd:
mov ecx, dword ptr [esi + 046Ch]
mov eax, dword ptr [esi + 0470h]
and ecx, 0FFFFFFFEh
or eax, 080000h
test bl, bl
mov dword ptr [esi + 046Ch], ecx
mov dword ptr [esi + 0470h], eax
jne near ptr loc_5e2518
loc_5e2425:
fld qword ptr ds:[unk_86c308]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
fld st(0)
fmul dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_5e2516
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
mov ecx, dword ptr [esp + 070h]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 074h
ret
loc_5e2471:
mov ecx, dword ptr [esi + 046Ch]
mov eax, dword ptr [esi + 0470h]
and ecx, 0FFFFFFFEh
mov dword ptr [esi + 046Ch], ecx
or eax, 080000h
push 03F400000h
lea ecx, [esp + 014h]
mov dword ptr [esi + 0470h], eax
call near ptr CEvent_85B4C8__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 014h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 080h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 078h], 0FFFFFFFFh
call near ptr _CEvent_85B4C8__destructor
jmp near ptr loc_5e2425
loc_5e24d5:
mov edx, dword ptr [esi + 040h]
mov ecx, dword ptr [esi + 047Ch]
and edx, 0F7FFFFFFh
mov dword ptr [esi + 040h], edx
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
je short loc_5e2518
mov esi, dword ptr [esi + 047Ch]
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov dword ptr [eax + 054h], 0447A0000h
mov ecx, dword ptr [esp + 070h]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 074h
ret
loc_5e2516:
fstp st(0)
loc_5e2518:
mov ecx, dword ptr [esp + 070h]
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 074h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
