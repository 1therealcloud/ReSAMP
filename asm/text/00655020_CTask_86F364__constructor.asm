.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutenwEj:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86F364:byte
extern _eh_handler_655020:near
public CTask_86F364__constructor
public loc_65508f
public loc_6550a4
public loc_6550a7
.text segment byte public use32 'CODE'
CTask_86F364__constructor:
push -1
push offset _eh_handler_655020
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTask_86F364
mov eax, dword ptr [edx]
lea ecx, [esi + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 024h]
xor ebx, ebx
mov dword ptr [esi + 01Ch], ecx
lea eax, [esi + 01Ch]
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 028h], ebx
mov byte ptr [esi + 02Ch], bl
mov byte ptr [esi + 02Dh], bl
mov ecx, dword ptr [eax]
cmp ecx, ebx
mov dword ptr [esp + 014h], ebx
je short loc_65508f
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65508f:
push 064h
call near ptr _ZN11CPointRoutenwEj
add esp, 4
cmp eax, ebx
je short loc_6550a4
mov dword ptr [eax], ebx
mov dword ptr [esi + 020h], eax
jmp short loc_6550a7
loc_6550a4:
mov dword ptr [esi + 020h], ebx
loc_6550a7:
mov ecx, dword ptr [esp + 0Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
