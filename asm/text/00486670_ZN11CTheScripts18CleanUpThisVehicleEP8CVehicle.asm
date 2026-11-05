.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording23StopPlaybackRecordedCarEP8CVehicle:near
extern _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle:near
extern _ZN8CVehicle19SetVehicleCreatedByEi:near
public _ZN11CTheScripts18CleanUpThisVehicleEP8CVehicle
public loc_4866b4
.text segment byte public use32 'CODE'
_ZN11CTheScripts18CleanUpThisVehicleEP8CVehicle:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_4866b4
cmp byte ptr [esi + 04A4h], 2
jne short loc_4866b4
mov al, byte ptr [esi + 0428h]
mov edx, dword ptr [esi + 040h]
and al, 0F7h
and edx, 0FFFFDFFBh
push esi
mov byte ptr [esi + 0428h], al
mov dword ptr [esi + 040h], edx
call near ptr _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle
push esi
call near ptr _ZN17CVehicleRecording23StopPlaybackRecordedCarEP8CVehicle
add esp, 8
push 1
mov ecx, esi
call near ptr _ZN8CVehicle19SetVehicleCreatedByEi
loc_4866b4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
