.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexFollowLeaderInFormation:byte
extern _eh_handler_695b20:near
extern _sub_611F20:near
extern unk_c196e8:byte
public _sub_695B20
public loc_695ba2
.text segment byte public use32 'CODE'
_sub_695B20:
push -1
push offset _eh_handler_695b20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 030h]
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esp + 028h]
push edx
mov dword ptr [esi + 024h], ecx
lea edi, [esi + 010h]
push eax
mov ecx, offset unk_c196e8
mov dword ptr [esp + 020h], 0
mov dword ptr [esi], offset __vt__CTaskComplexFollowLeaderInFormation
mov dword ptr [edi], ebx
mov dword ptr [esi + 020h], 4
call near ptr _sub_611F20
test ebx, ebx
mov ecx, dword ptr [eax]
mov dword ptr [esi + 014h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 018h], edx
mov dword ptr [esi + 01Ch], 0
je short loc_695ba2
push edi
mov ecx, ebx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_695ba2:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
