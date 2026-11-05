.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleCarAlign:byte
extern _eh_handler_645b40:near
public CTaskSimpleCarAlign__ctor
public loc_645baf
.text segment byte public use32 'CODE'
CTaskSimpleCarAlign__ctor:
push -1
push offset _eh_handler_645b40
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
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 028h]
xor edx, edx
cmp ecx, edx
mov dword ptr [esi], offset __vt__CTaskSimpleCarAlign
mov byte ptr [esi + 8], dl
mov dword ptr [esi + 0Ch], edx
lea eax, [esi + 010h]
mov dword ptr [eax], ecx
mov ebp, dword ptr [ebx]
lea edi, [esi + 014h]
mov dword ptr [edi], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [edi + 4], ebp
mov ebx, dword ptr [ebx + 8]
mov dword ptr [edi + 8], ebx
mov edi, dword ptr [esp + 02Ch]
mov dword ptr [esi + 020h], edi
mov edi, dword ptr [esp + 030h]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esi + 024h], edi
je short loc_645baf
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_645baf:
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
