.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV16CEventSoundQuiet:byte
extern _eh_handler_5e05b0:near
public _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
public loc_5e061d
public loc_5e063a
public loc_5e063d
public loc_5e064d
.text segment byte public use32 'CODE'
_ZN16CEventSoundQuietC2EP7CEntityfiR7CVector:
push -1
push offset _eh_handler_5e05b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 010h], esi
call near ptr _ZN22CEventEditableResponseC2Ev
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
test ecx, ecx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [esi + 01Ch], edx
mov dword ptr [esi], offset _ZTV16CEventSoundQuiet
lea edi, [esi + 014h]
mov dword ptr [edi], ecx
mov ebp, dword ptr [eax]
lea ebx, [esi + 020h]
mov edx, ebx
mov dword ptr [edx], ebp
mov ebp, dword ptr [eax + 4]
mov dword ptr [edx + 4], ebp
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], 0
mov dword ptr [edx + 8], eax
je short loc_5e061d
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_5e061d:
cmp dword ptr [esi + 01Ch], -1
jne short loc_5e064d
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [edi]
mov dword ptr [esi + 01Ch], ecx
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5e063a
add eax, 030h
jmp short loc_5e063d
loc_5e063a:
lea eax, [edi + 4]
loc_5e063d:
mov edx, dword ptr [eax]
mov dword ptr [ebx], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [ebx + 4], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [ebx + 8], edx
loc_5e064d:
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
