.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86F938:byte
extern _eh_handler_65eaa0:near
public CTask_86F938__constructor
public loc_65eb46
public loc_65eb49
public loc_65eb5c
public loc_65eb7a
public loc_65eb7c
.text segment byte public use32 'CODE'
CTask_86F938__constructor:
push -1
push offset _eh_handler_65eaa0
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
mov eax, dword ptr [esp + 024h]
mov dl, byte ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 028h]
xor ebx, ebx
mov dword ptr [esi], offset __vt__CTask_86F938
mov dword ptr [esi + 040h], ebx
mov dword ptr [esi + 044h], ebx
mov byte ptr [esi + 048h], bl
mov byte ptr [esi + 049h], bl
mov dword ptr [esi + 0Ch], eax
lea eax, [esi + 02Ch]
mov byte ptr [esi + 03Ch], dl
mov edx, dword ptr [esp + 034h]
mov ebp, eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [ebp], eax
mov dword ptr [ebp + 4], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [ebp + 8], edx
lea ebp, [esi + 020h]
mov dword ptr [ebp], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [ebp + 4], eax
mov dword ptr [ebp + 8], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esi + 038h], edx
mov dl, byte ptr [esi + 03Dh]
or dl, 014h
cmp ecx, ebx
lea edi, [esi + 010h]
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [edi], ecx
mov byte ptr [esi + 03Dh], dl
je short loc_65eb5c
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_65eb46
lea eax, [ecx + 030h]
jmp short loc_65eb49
loc_65eb46:
add eax, 4
loc_65eb49:
mov edx, dword ptr [eax]
lea ecx, [esi + 014h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_65eb5c:
mov al, byte ptr [esi + 03Dh]
and al, 0FCh
push ebx
mov byte ptr [esi + 03Dh], al
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [edi]
add esp, 4
cmp ecx, eax
mov al, byte ptr [esi + 03Dh]
jne short loc_65eb7a
or al, 8
jmp short loc_65eb7c
loc_65eb7a:
and al, 0F7h
loc_65eb7c:
mov ecx, dword ptr [esp + 014h]
mov byte ptr [esi + 03Dh], al
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
