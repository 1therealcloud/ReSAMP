.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern aTaskfleeentity:byte
extern g_InterestingEvents:byte
extern g_ikChainMan:byte
extern sub_65ba30:near
public CTaskComplexFleeEntity__m24
public loc_65bb4d
public loc_65bb4f
public loc_65bb60
public loc_65bb82
public loc_65bb85
.text segment byte public use32 'CODE'
CTaskComplexFleeEntity__m24:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
push 0Dh
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
jne short loc_65bb60
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [eax + 036h]
push 0
push 3
push 01F4h
push 03E800000h
and cl, 7
push 1
cmp cl, 3
push 0
mov ecx, offset g_ikChainMan
jne short loc_65bb4d
push 5
jmp short loc_65bb4f
loc_65bb4d:
push -1
loc_65bb4f:
push 0BB8h
push eax
push edi
push offset aTaskfleeentity
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_65bb60:
mov eax, dword ptr [esi + 034h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 024h], eax
mov byte ptr [esi + 028h], 1
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_65bb82
lea eax, [ecx + 030h]
jmp short loc_65bb85
loc_65bb82:
add eax, 4
loc_65bb85:
mov edx, dword ptr [eax]
lea ecx, [esi + 010h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
push 038Ch
mov ecx, esi
call near ptr sub_65ba30
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
