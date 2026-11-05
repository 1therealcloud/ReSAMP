.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleCarGetOut:byte
extern _eh_handler_6471d0:near
public CTaskSimpleCarGetOut__ctor
public loc_64722c
.text segment byte public use32 'CODE'
CTaskSimpleCarGetOut__ctor:
push -1
push offset _eh_handler_6471d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edi, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
cmp ecx, edx
mov dword ptr [esi + 018h], edi
mov edi, dword ptr [esp + 024h]
lea eax, [esi + 014h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset __vt__CTaskSimpleCarGetOut
mov byte ptr [esi + 8], dl
mov byte ptr [esi + 9], dl
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 010h], dl
mov dword ptr [eax], ecx
mov dword ptr [esi + 01Ch], edi
je short loc_64722c
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_64722c:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
