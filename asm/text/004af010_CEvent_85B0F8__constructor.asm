.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_4af010:near
extern _vmt_CEvent_85B0F8:byte
public _CEvent_85B0F8__constructor
public loc_4af052
.text segment byte public use32 'CODE'
_CEvent_85B0F8__constructor:
push -1
push offset _eh_handler_4af010
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor edx, edx
mov dword ptr [esp + 4], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov ecx, dword ptr [esp + 018h]
cmp ecx, edx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], edx
mov dword ptr [esi], offset _vmt_CEvent_85B0F8
mov dword ptr [eax], ecx
je short loc_4af052
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4af052:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
