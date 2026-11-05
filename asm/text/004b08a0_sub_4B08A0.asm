.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN16CEventGunAimedAtC2EP4CPed:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV16CEventGunAimedAt:byte
extern _ZTV6CEvent:byte
extern _eh_handler_4b08a0:near
public _sub_4B08A0
public loc_4b08d6
public loc_4b0926
public loc_4b0936
public loc_4b0946
public loc_4b099f
.text segment byte public use32 'CODE'
_sub_4B08A0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b08a0
push eax
mov dword ptr fs:[0], esp
sub esp, 030h
push ebx
push ebp
mov ebp, dword ptr [esp + 04Ch]
push edi
mov edi, dword ptr [esp + 04Ch]
mov al, byte ptr [edi + 0488h]
xor ebx, ebx
test al, al
jbe short loc_4b0946
push esi
lea esi, [edi + 0464h]
loc_4b08d6:
cmp dword ptr [esi], 0
je short loc_4b0936
push ebp
lea ecx, [esp + 014h]
call near ptr _ZN16CEventGunAimedAtC2EP4CPed
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + 047Ch]
push 0
lea ecx, [esp + 014h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 050h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 010h], offset _ZTV16CEventGunAimedAt
mov ecx, dword ptr [esp + 024h]
test ecx, ecx
mov dword ptr [esp + 048h], 1
je short loc_4b0926
lea edx, [esp + 024h]
push edx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4b0926:
mov dword ptr [esp + 048h], 0FFFFFFFFh
mov dword ptr [esp + 010h], offset _ZTV6CEvent
loc_4b0936:
movzx eax, byte ptr [edi + 0488h]
inc ebx
add esi, 4
cmp ebx, eax
jl short loc_4b08d6
pop esi
loc_4b0946:
mov eax, dword ptr [edi + 0460h]
test eax, eax
je short loc_4b099f
push ebp
lea ecx, [esp + 028h]
call near ptr _ZN16CEventGunAimedAtC2EP4CPed
mov ecx, dword ptr [edi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push 0
lea edx, [esp + 028h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 04Ch], 2
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 024h], offset _ZTV16CEventGunAimedAt
mov ecx, dword ptr [esp + 038h]
test ecx, ecx
mov dword ptr [esp + 044h], 3
je short loc_4b099f
lea eax, [esp + 038h]
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4b099f:
mov ecx, dword ptr [esp + 03Ch]
pop edi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
