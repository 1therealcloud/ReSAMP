.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleSetPedAsAutoDriver:byte
extern _eh_handler_648f40:near
public CTaskSimpleSetPedAsAutoDriver__ctor
public loc_648f83
.text segment byte public use32 'CODE'
CTaskSimpleSetPedAsAutoDriver__ctor:
push -1
push offset _eh_handler_648f40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
lea eax, [esi + 8]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTaskSimpleSetPedAsAutoDriver
mov dword ptr [eax], ecx
je short loc_648f83
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_648f83:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
