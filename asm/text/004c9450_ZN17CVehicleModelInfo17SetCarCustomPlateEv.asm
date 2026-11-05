.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CCustomCarPlateMgr10SetupClumpEP7RpClumpPch:near
extern _ZN18CCustomCarPlateMgr17GeneratePlateTextEPci:near
extern aDefault_1:byte
extern unk_85c65c:byte
public _ZN17CVehicleModelInfo17SetCarCustomPlateEv
public loc_4c94ad
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo17SetCarCustomPlateEv:
sub esp, 010h
push esi
mov esi, ecx
mov dword ptr [esi + 024h], 0
mov byte ptr [esi + 028h], 0
mov byte ptr [esi + 031h], 0FFh
mov eax, dword ptr ds:[aDefault_1]
mov ecx, dword ptr ds:[unk_85c65c]
lea edx, [esp + 8]
push 8
push edx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
mov byte ptr [esp + 018h], 0
call near ptr _ZN18CCustomCarPlateMgr17GeneratePlateTextEPci
mov al, byte ptr [esi + 031h]
mov byte ptr [esp + 0Ch], al
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 01Ch]
push ecx
lea edx, [esp + 014h]
push edx
push eax
call near ptr _ZN18CCustomCarPlateMgr10SetupClumpEP7RpClumpPch
add esp, 014h
test eax, eax
je short loc_4c94ad
mov dword ptr [esi + 024h], eax
loc_4c94ad:
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
