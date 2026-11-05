.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN8CRestart16OverridePositionE:byte
extern _ZN8CRestart16bOverrideRestartE:byte
extern _ZN8CRestart19PoliceRestartPointsE:byte
extern _ZN8CRestart21HospitalRestartPointsE:byte
extern _ZN8CRestart21PoliceRestartHeadingsE:byte
extern _ZN8CRestart21bFadeInAfterNextDeathE:byte
extern _ZN8CRestart22NumberOfPoliceRestartsE:byte
extern _ZN8CRestart22PoliceRestartWhenToUseE:byte
extern _ZN8CRestart22bFadeInAfterNextArrestE:byte
extern _ZN8CRestart23HospitalRestartHeadingsE:byte
extern _ZN8CRestart24HospitalRestartWhenToUseE:byte
extern _ZN8CRestart24NumberOfHospitalRestartsE:byte
extern _ZN8CRestart25ExtraHospitalRestartCoorsE:byte
extern _ZN8CRestart26ExtraHospitalRestartRadiusE:byte
extern _ZN8CRestart27ExtraHospitalRestartHeadingE:byte
extern _ZN8CRestart30ExtraPoliceStationRestartCoorsE:byte
extern _ZN8CRestart31ExtraPoliceStationRestartRadiusE:byte
extern _ZN8CRestart32ExtraPoliceStationRestartHeadingE:byte
public _ZN8CRestart4SaveEv
public loc_5d3640
public loc_5d3680
public loc_5d36a0
public loc_5d36e0
.text segment byte public use32 'CODE'
_ZN8CRestart4SaveEv:
push esi
push edi
push 2
push offset _ZN8CRestart24NumberOfHospitalRestartsE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
xor edi, edi
add esp, 8
cmp word ptr ds:[_ZN8CRestart24NumberOfHospitalRestartsE], di
jbe short loc_5d3680
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d3640:
movzx esi, di
lea eax, [esi + esi*2]
lea ecx, [eax*4 + _ZN8CRestart21HospitalRestartPointsE]
push 0Ch
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea edx, [esi*4 + _ZN8CRestart23HospitalRestartHeadingsE]
push 4
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea eax, [esi*4 + _ZN8CRestart24HospitalRestartWhenToUseE]
push 4
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 018h
inc edi
cmp di, word ptr ds:[_ZN8CRestart24NumberOfHospitalRestartsE]
jb short loc_5d3640
loc_5d3680:
push 2
push offset _ZN8CRestart22NumberOfPoliceRestartsE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
xor edi, edi
add esp, 8
cmp word ptr ds:[_ZN8CRestart22NumberOfPoliceRestartsE], di
jbe short loc_5d36e0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5d36a0:
movzx esi, di
lea ecx, [esi + esi*2]
lea edx, [ecx*4 + _ZN8CRestart19PoliceRestartPointsE]
push 0Ch
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea eax, [esi*4 + _ZN8CRestart21PoliceRestartHeadingsE]
push 4
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea ecx, [esi*4 + _ZN8CRestart22PoliceRestartWhenToUseE]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 018h
inc edi
cmp di, word ptr ds:[_ZN8CRestart22NumberOfPoliceRestartsE]
jb short loc_5d36a0
loc_5d36e0:
push 1
push offset _ZN8CRestart16bOverrideRestartE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 0Ch
push offset _ZN8CRestart16OverridePositionE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN8CRestart21bFadeInAfterNextDeathE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN8CRestart22bFadeInAfterNextArrestE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 0Ch
push offset _ZN8CRestart25ExtraHospitalRestartCoorsE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 4
push offset _ZN8CRestart26ExtraHospitalRestartRadiusE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 4
push offset _ZN8CRestart27ExtraHospitalRestartHeadingE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 0Ch
push offset _ZN8CRestart30ExtraPoliceStationRestartCoorsE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 040h
push 4
push offset _ZN8CRestart31ExtraPoliceStationRestartRadiusE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 4
push offset _ZN8CRestart32ExtraPoliceStationRestartHeadingE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 010h
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
