.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_4ae990:near
extern _vmt_CEvent_85AFA8:byte
public _CEvent_85AFA8__constructor
.text segment byte public use32 'CODE'
_CEvent_85AFA8__constructor:
push -1
push offset _eh_handler_4ae990
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor eax, eax
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 8], al
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 01Ch]
lea edi, [esi + 0Ch]
mov dword ptr [edi], eax
lea eax, [esi + 010h]
push eax
mov dword ptr [esi], offset _vmt_CEvent_85AFA8
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [edi]
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
