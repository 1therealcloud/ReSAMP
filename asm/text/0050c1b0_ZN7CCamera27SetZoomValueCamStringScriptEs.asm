.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CCamera27SetZoomValueFollowPedScriptEs:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern sub_50af00:near
extern unk_8cc3e0:byte
extern unk_8cc3f4:byte
extern unk_8cc408:byte
public _ZN7CCamera27SetZoomValueCamStringScriptEs
public loc_50c1d4
public loc_50c211
public loc_50c231
public loc_50c248
.text segment byte public use32 'CODE'
_ZN7CCamera27SetZoomValueCamStringScriptEs:
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0390h]
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 2
je short loc_50c1d4
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN7CCamera27SetZoomValueFollowPedScriptEs
pop esi
pop ecx
ret 4
loc_50c1d4:
lea edx, [esp + 4]
push edx
mov dword ptr [esp + 8], 0
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
push eax
mov ecx, esi
call near ptr sub_50af00
mov eax, dword ptr [esp + 0Ch]
test ax, ax
jne short loc_50c211
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + unk_8cc3e0]
mov dword ptr [esi + 0C4h], ecx
mov byte ptr [esi + 039h], 1
pop esi
pop ecx
ret 4
loc_50c211:
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_50c231
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx*4 + unk_8cc3f4]
mov dword ptr [esi + 0C4h], eax
mov byte ptr [esi + 039h], 1
pop esi
pop ecx
ret 4
loc_50c231:
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_50c248
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx*4 + unk_8cc408]
mov dword ptr [esi + 0C4h], edx
loc_50c248:
mov byte ptr [esi + 039h], 1
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
