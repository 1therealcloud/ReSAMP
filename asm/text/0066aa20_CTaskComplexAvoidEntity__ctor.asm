.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexAvoidEntity:byte
extern _eh_handler_66aa20:near
public CTaskComplexAvoidEntity__ctor
public loc_66aaaa
.text segment byte public use32 'CODE'
CTaskComplexAvoidEntity__ctor:
push -1
push offset _eh_handler_66aa20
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
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi], offset __vt__CTaskComplexAvoidEntity
lea edx, [esi + 0Ch]
mov edi, eax
mov ebp, dword ptr [edi]
lea ecx, [esi + 020h]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [ecx + 4], ebp
mov edi, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [eax]
lea ecx, [esi + 02Ch]
mov dword ptr [ecx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edi
mov eax, dword ptr [eax + 8]
xor ebx, ebx
mov dword ptr [ecx + 8], eax
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], ebx
mov byte ptr [esi + 04Ch], bl
mov byte ptr [esi + 04Dh], bl
and byte ptr [esi + 050h], 0FEh
mov ecx, dword ptr [edx]
cmp ecx, ebx
mov dword ptr [esp + 01Ch], ebx
je short loc_66aaaa
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_66aaaa:
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
