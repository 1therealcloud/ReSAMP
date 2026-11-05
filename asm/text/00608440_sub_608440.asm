.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_608440
public loc_608454
.text segment byte public use32 'CODE'
sub_608440:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
push edi
lea edi, [esi + 0Ch]
je short loc_608454
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_608454:
mov ecx, dword ptr [esp + 0Ch]
push edi
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 010h], 3
mov dword ptr [esi], 0FFFFFFFFh
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
pop edi
mov dword ptr [esi], eax
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 010h], 5
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
