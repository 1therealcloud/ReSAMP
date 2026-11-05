.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleClimb:byte
extern _eh_handler_67a110:near
public CTaskSimpleClimb__ctor
public loc_67a161
.text segment byte public use32 'CODE'
CTaskSimpleClimb__ctor:
push -1
push offset _eh_handler_67a110
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 01Ch]
xor ebx, ebx
cmp ecx, ebx
lea eax, [esi + 024h]
mov dword ptr [esp + 014h], ebx
mov dword ptr [esi], offset __vt__CTaskSimpleClimb
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], bl
mov byte ptr [esi + 0Ah], bl
mov byte ptr [esi + 0Ch], bl
mov dword ptr [eax], ecx
mov dword ptr [esi + 02Ch], ebx
je short loc_67a161
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_67a161:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [ecx]
lea eax, [esi + 018h]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov al, byte ptr [esp + 028h]
mov cl, byte ptr [esp + 02Ch]
mov dword ptr [esi + 014h], edx
mov dl, byte ptr [esp + 030h]
mov byte ptr [esi + 0Fh], al
mov byte ptr [esi + 0Dh], cl
mov ecx, dword ptr [esp + 0Ch]
mov byte ptr [esi + 0Eh], bl
mov word ptr [esi + 028h], bx
mov byte ptr [esi + 0Bh], dl
mov byte ptr [esi + 010h], 0FFh
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
