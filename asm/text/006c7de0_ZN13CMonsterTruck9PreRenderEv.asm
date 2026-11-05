.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile9PreRenderEv:near
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle20SetComponentRotationEP7RwFrameifb:near
extern _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb:near
extern _eh_handler_6c7de0:near
extern unk_8d33a8:byte
public _ZN13CMonsterTruck9PreRenderEv
public loc_6c7e1b
public loc_6c7e3a
public loc_6c7e59
public loc_6c7e78
public loc_6c7f67
.text segment byte public use32 'CODE'
_ZN13CMonsterTruck9PreRenderEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6c7de0
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push esi
mov esi, ecx
fld dword ptr [esi + 0838h]
push edi
fcomp dword ptr [esi + 0878h]
fnstsw ax
test ah, 041h
jne short loc_6c7e1b
mov eax, dword ptr [esi + 0878h]
mov dword ptr [esi + 0838h], eax
loc_6c7e1b:
fld dword ptr [esi + 083Ch]
fcomp dword ptr [esi + 087Ch]
fnstsw ax
test ah, 041h
jne short loc_6c7e3a
mov ecx, dword ptr [esi + 087Ch]
mov dword ptr [esi + 083Ch], ecx
loc_6c7e3a:
fld dword ptr [esi + 0840h]
fcomp dword ptr [esi + 0880h]
fnstsw ax
test ah, 041h
jne short loc_6c7e59
mov edx, dword ptr [esi + 0880h]
mov dword ptr [esi + 0840h], edx
loc_6c7e59:
fld dword ptr [esi + 0844h]
fcomp dword ptr [esi + 0884h]
fnstsw ax
test ah, 041h
jne short loc_6c7e78
mov eax, dword ptr [esi + 0884h]
mov dword ptr [esi + 0844h], eax
loc_6c7e78:
mov ecx, esi
call near ptr _ZN11CAutomobile9PreRenderEv
movsx ecx, word ptr [esi + 022h]
mov edi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 0
push 0
lea edx, [esp + 010h]
push edx
push 0
mov ecx, edi
mov dword ptr [esp + 074h], 0
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
push 1
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esi + 0840h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 0838h]
mov ecx, dword ptr [esi + 0694h]
push edx
push eax
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb
push 0
lea edx, [esp + 010h]
push edx
push 1
mov ecx, edi
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esi + 0844h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 083Ch]
mov ecx, dword ptr [esi + 0698h]
push edx
push eax
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb
cmp word ptr [esi + 022h], 0196h
jne short loc_6c7f67
mov eax, dword ptr [esi + 06A0h]
test eax, eax
je short loc_6c7f67
movzx edx, word ptr [esi + 086Ch]
mov dword ptr [esp + 8], edx
push 1
push ecx
fild dword ptr [esp + 010h]
mov ecx, esi
fmul dword ptr ds:[unk_8d33a8]
fstp dword ptr [esp]
push 0
push eax
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
loc_6c7f67:
lea ecx, [esp + 018h]
mov dword ptr [esp + 068h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 060h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 064h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
