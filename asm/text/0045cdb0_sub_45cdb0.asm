.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_97f67c:byte
public sub_45cdb0
public loc_45ce05
public loc_45ce22
public loc_45ce2c
public loc_45ce3a
public loc_45ce57
public loc_45ce74
public loc_45ce7e
public loc_45ce8c
.text segment byte public use32 'CODE'
sub_45cdb0:
mov eax, dword ptr [esp + 8]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
push eax
push edi
mov esi, ecx
call near ptr _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef
mov ecx, dword ptr [esi + 034h]
mov dword ptr [edi + 05A4h], ecx
mov edx, dword ptr [esi + 038h]
mov dword ptr [edi + 05A8h], edx
mov eax, dword ptr [esi + 03Ch]
mov dword ptr [edi + 05ACh], eax
mov cl, byte ptr [esi + 048h]
mov byte ptr [edi + 05C0h], cl
mov eax, dword ptr [esi + 040h]
test eax, eax
je short loc_45ce3a
mov ecx, dword ptr [edi + 05D0h]
test ecx, ecx
lea ebx, [edi + 05D0h]
je short loc_45ce05
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_45ce05:
mov edx, dword ptr [esi + 040h]
mov eax, dword ptr [edx*4 + unk_97f67c]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
je short loc_45ce22
xor eax, eax
jmp short loc_45ce2c
loc_45ce22:
mov edx, dword ptr [ecx]
imul eax, eax, 0A18h
add eax, edx
loc_45ce2c:
test eax, eax
mov dword ptr [ebx], eax
je short loc_45ce3a
push ebx
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_45ce3a:
mov eax, dword ptr [esi + 044h]
test eax, eax
je short loc_45ce8c
mov ecx, dword ptr [edi + 05D4h]
add edi, 05D4h
test ecx, ecx
je short loc_45ce57
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_45ce57:
mov eax, dword ptr [esi + 044h]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov eax, dword ptr [eax*4 + unk_97f67c]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_45ce74
xor eax, eax
jmp short loc_45ce7e
loc_45ce74:
mov edx, dword ptr [ecx]
imul eax, eax, 0A18h
add eax, edx
loc_45ce7e:
test eax, eax
mov dword ptr [edi], eax
je short loc_45ce8c
push edi
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_45ce8c:
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
