.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86EDBC:byte
extern _eh_handler_646b70:near
public CTask_86EDBC__constructor
public loc_646bc1
.text segment byte public use32 'CODE'
CTask_86EDBC__constructor:
push -1
push offset _eh_handler_646b70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov dword ptr [esi + 0Ch], edx
mov edx, dword ptr [esp + 020h]
lea eax, [esi + 8]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTask_86EDBC
mov dword ptr [eax], ecx
mov dword ptr [esi + 010h], edx
je short loc_646bc1
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_646bc1:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
