.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleWaitUntilAreaCodesMatch@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_635540:near
public ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z
public loc_6355a2
.text segment byte public use32 'CODE'
??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z:
push -1
push offset _eh_handler_635540
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN11CTaskSimpleC2Ev
xor eax, eax
mov dword ptr [esi + 8], 03E8h
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 014h], al
mov byte ptr [esi + 015h], al
mov byte ptr [esi + 018h], 1
mov byte ptr [esi + 019h], al
mov dword ptr [esi + 01Ch], 041000000h
mov ecx, dword ptr [esp + 018h]
cmp ecx, eax
lea edx, [esi + 020h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esi], offset ??_7CTaskSimpleWaitUntilAreaCodesMatch@@6B@
mov dword ptr [edx], ecx
je short loc_6355a2
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6355a2:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
