.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleFightCtrl@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_61dc10:near
public ??0CTaskSimpleFightCtrl@@QAE@PAVCEntity@@II@Z
public loc_61dc59
.text segment byte public use32 'CODE'
??0CTaskSimpleFightCtrl@@QAE@PAVCEntity@@II@Z:
push -1
push offset _eh_handler_61dc10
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
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], ebx
mov dword ptr [esi], offset ??_7CTaskSimpleFightCtrl@@6B@
mov byte ptr [esi + 8], bl
mov word ptr [esi + 0Ah], bx
mov dword ptr [eax], ecx
je short loc_61dc59
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_61dc59:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ebx
mov dword ptr [esi + 018h], 03F800000h
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
