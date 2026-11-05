.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleThrowProjectile:byte
extern _eh_handler_61f660:near
public CTaskSimpleThrowProjectile__ctor
public loc_61f6d0
public loc_61f6d9
.text segment byte public use32 'CODE'
CTaskSimpleThrowProjectile__ctor:
push -1
push offset _eh_handler_61f660
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ebx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
lea edi, [esi + 014h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
xor edx, edx
cmp ecx, edx
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 02Ch]
lea eax, [esi + 010h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esi], offset __vt__CTaskSimpleThrowProjectile
mov byte ptr [esi + 8], dl
mov byte ptr [esi + 9], dl
mov byte ptr [esi + 0Ah], dl
mov dword ptr [esi + 0Ch], edx
mov dword ptr [eax], ecx
mov dword ptr [edi + 8], ebx
je short loc_61f6d0
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 020h], eax
jmp short loc_61f6d9
loc_61f6d0:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 020h], ecx
loc_61f6d9:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h
.text ends
end
