.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CRestart15OverrideHeadingE:byte
extern _ZN8CRestart16OverridePositionE:byte
extern _ZN8CRestart16bOverrideRestartE:byte
extern _ZN8CRestart19PoliceRestartPointsE:byte
extern _ZN8CRestart21HospitalRestartPointsE:byte
extern _ZN8CRestart21PoliceRestartHeadingsE:byte
extern _ZN8CRestart21bFadeInAfterNextDeathE:byte
extern _ZN8CRestart22NumberOfPoliceRestartsE:byte
extern _ZN8CRestart22bFadeInAfterNextArrestE:byte
extern _ZN8CRestart23HospitalRestartHeadingsE:byte
extern _ZN8CRestart24NumberOfHospitalRestartsE:byte
extern _ZN8CRestart26ExtraHospitalRestartRadiusE:byte
extern _ZN8CRestart31ExtraPoliceStationRestartRadiusE:byte
extern _ZN8CRestart35bOverrideRespawnBasePointForMissionE:byte
extern unk_a4340c:byte
extern unk_a43410:byte
public _ZN8CRestart10InitialiseEv
public loc_460672
public loc_4606c0
.text segment byte public use32 'CODE'
_ZN8CRestart10InitialiseEv:
sub esp, 0Ch
push ebx
push esi
push edi
xor eax, eax
mov ecx, 0Ah
mov edi, offset _ZN8CRestart23HospitalRestartHeadingsE
rep stosd
mov dword ptr [esp + 0Ch], 0
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edi, dword ptr [esp + 014h]
mov edx, offset _ZN8CRestart21HospitalRestartPointsE
mov eax, 0Ah
loc_460672:
mov ebx, edx
mov dword ptr [ebx], esi
mov dword ptr [ebx + 4], ecx
add edx, 0Ch
dec eax
mov dword ptr [ebx + 8], edi
jne short loc_460672
xor eax, eax
mov ecx, 0Ah
mov edi, offset _ZN8CRestart21PoliceRestartHeadingsE
rep stosd
mov dword ptr [esp + 0Ch], 0
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edi, dword ptr [esp + 014h]
mov edx, offset _ZN8CRestart19PoliceRestartPointsE
mov eax, 0Ah
mov edi, edi
loc_4606c0:
mov ebx, edx
mov dword ptr [ebx], esi
mov dword ptr [ebx + 4], ecx
add edx, 0Ch
dec eax
mov dword ptr [ebx + 8], edi
jne short loc_4606c0
xor eax, eax
mov ecx, eax
pop edi
mov dword ptr ds:[_ZN8CRestart16OverridePositionE], ecx
mov dword ptr ds:[unk_a43410], ecx
mov cl, 1
mov edx, eax
pop esi
mov word ptr ds:[_ZN8CRestart24NumberOfHospitalRestartsE], ax
mov word ptr ds:[_ZN8CRestart22NumberOfPoliceRestartsE], ax
mov byte ptr ds:[_ZN8CRestart16bOverrideRestartE], al
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 0Ch], eax
mov dword ptr ds:[unk_a4340c], edx
mov dword ptr ds:[_ZN8CRestart15OverrideHeadingE], eax
mov byte ptr ds:[_ZN8CRestart21bFadeInAfterNextDeathE], cl
mov byte ptr ds:[_ZN8CRestart22bFadeInAfterNextArrestE], cl
mov dword ptr ds:[_ZN8CRestart26ExtraHospitalRestartRadiusE], eax
mov dword ptr ds:[_ZN8CRestart31ExtraPoliceStationRestartRadiusE], eax
mov byte ptr ds:[_ZN8CRestart35bOverrideRespawnBasePointForMissionE], al
pop ebx
add esp, 0Ch
ret
db 090h,090h
.text ends
end
