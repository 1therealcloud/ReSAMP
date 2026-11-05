.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern unk_96c088:byte
extern unk_96c095:byte
public CGarages__SetTargetCarForMissionGarage
public loc_447c5a
public loc_447c84
.text segment byte public use32 'CODE'
CGarages__SetTargetCarForMissionGarage:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
jne short loc_447c5a
movsx eax, word ptr [esp + 4]
imul eax, eax, 0D8h
mov dword ptr [eax + unk_96c088], ecx
ret
loc_447c5a:
push esi
movsx esi, word ptr [esp + 8]
imul esi, esi, 0D8h
lea eax, [esi + unk_96c088]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
cmp byte ptr [esi + unk_96c095], 5
jne short loc_447c84
mov byte ptr [esi + unk_96c095], 0
loc_447c84:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
