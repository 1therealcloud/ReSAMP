.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts14MissionCleanUpE:byte
extern _ZN15CMissionCleanup20RemoveEntityFromListEih:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN8CVehicle19SetVehicleCreatedByEi:near
extern unk_b7ce48:byte
extern unk_b7ce75:byte
extern unk_b7ce76:byte
extern unk_b7ce77:byte
extern unk_b7ce78:byte
public _ZN7CRemote33TakeRemoteControlledCarFromPlayerEb
public loc_45aeea
.text segment byte public use32 'CODE'
_ZN7CRemote33TakeRemoteControlledCarFromPlayerEb:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce48]
cmp byte ptr [ecx + 04A4h], 2
jne short loc_45aeea
push esi
push 1
call near ptr _ZN8CVehicle19SetVehicleCreatedByEi
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
imul ecx, ecx, 0190h
mov ecx, dword ptr [ecx + unk_b7ce48]
sub ecx, dword ptr [esi]
mov eax, 06572EC3h
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [edx + ecx*1]
shl edx, 8
push 1
add eax, edx
push eax
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup20RemoveEntityFromListEih
pop esi
loc_45aeea:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov eax, dword ptr [ecx + unk_b7ce48]
and byte ptr [eax + 0428h], 0F7h
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul eax, eax, 0190h
mov cl, byte ptr [esp + 4]
mov dword ptr [eax + unk_b7ce78], edx
mov byte ptr [eax + unk_b7ce75], 1
mov byte ptr [eax + unk_b7ce76], cl
mov byte ptr [eax + unk_b7ce77], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
