.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutenwEj:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexWalkRoundCarWhileWandering:byte
extern _eh_handler_6541b0:near
public CTaskComplexWalkRoundCarWhileWandering__ctor
public loc_654249
public loc_65425e
public loc_654261
.text segment byte public use32 'CODE'
CTaskComplexWalkRoundCarWhileWandering__ctor:
push -1
push offset _eh_handler_6541b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov cl, byte ptr [esi + 0Dh]
mov dl, byte ptr [esp + 028h]
mov al, byte ptr [esp + 01Ch]
and cl, 0FCh
mov byte ptr [esi + 0Ch], al
mov al, byte ptr [esi + 0Eh]
and dl, 1
or cl, dl
mov edx, dword ptr [esp + 020h]
mov byte ptr [esi + 0Dh], cl
xor al, byte ptr [esp + 02Ch]
mov cl, byte ptr [esi + 0Eh]
and al, 0Fh
xor cl, al
mov byte ptr [esi + 0Eh], cl
mov dword ptr [esi], offset __vt__CTaskComplexWalkRoundCarWhileWandering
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
mov dword ptr [esi + 054h], 0FFFFFFFFh
je short loc_654249
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_654249:
push 064h
call near ptr _ZN11CPointRoutenwEj
add esp, 4
cmp eax, ebx
je short loc_65425e
mov dword ptr [eax], ebx
mov dword ptr [esi + 020h], eax
jmp short loc_654261
loc_65425e:
mov dword ptr [esi + 020h], ebx
loc_654261:
mov ecx, dword ptr [esp + 0Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
