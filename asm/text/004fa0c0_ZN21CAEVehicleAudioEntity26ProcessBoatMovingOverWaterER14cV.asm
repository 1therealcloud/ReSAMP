.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN8CWeather14UnderWaternessE:byte
extern g_blendDist_:byte
extern sub_4f9e90:near
extern unk_858b8c:byte
extern unk_858c14:byte
extern unk_858c98:byte
extern unk_858f34:byte
extern unk_85f09c:byte
extern unk_862d00:byte
extern unk_8cbed8:byte
extern unk_8cbedc:byte
extern unk_8cbeec:byte
extern unk_8cbef0:byte
public _ZN21CAEVehicleAudioEntity26ProcessBoatMovingOverWaterER14cVehicleParams
public loc_4fa0e5
public loc_4fa10a
public loc_4fa114
public loc_4fa135
public loc_4fa14b
public loc_4fa152
public loc_4fa195
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity26ProcessBoatMovingOverWaterER14cVehicleParams:
push ecx
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 01Ch]
push esi
fabs
fcom dword ptr ds:[unk_858f34]
mov esi, ecx
mov ecx, dword ptr [eax + 010h]
fnstsw ax
test ah, 5
jnp short loc_4fa0e5
fstp st(0)
fld dword ptr ds:[unk_858f34]
loc_4fa0e5:
fmul dword ptr ds:[unk_85f09c]
mov al, byte ptr [ecx + 05ACh]
test al, 1
fstp dword ptr [esp + 4]
je short loc_4fa10a
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 5
jp short loc_4fa114
loc_4fa10a:
mov dword ptr [esp + 0Ch], 0C2C80000h
jmp short loc_4fa152
loc_4fa114:
cmp byte ptr [esi + 080h], 6
jne short loc_4fa135
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cbedc]
jmp short loc_4fa14b
loc_4fa135:
mov ecx, dword ptr [esp + 4]
push ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cbed8]
loc_4fa14b:
fstp dword ptr [esp + 010h]
add esp, 4
loc_4fa152:
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_862d00]
fadd dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 4]
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 1
jne short loc_4fa195
fld dword ptr ds:[unk_8cbeec]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_8cbef0]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
loc_4fa195:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 4]
push edx
push eax
push 3
push 2
push 6
mov ecx, esi
call near ptr sub_4f9e90
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
