.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexUseClosestFreeScriptedAttractor@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_636f70:near
public ?clone@CTaskComplexUseClosestFreeScriptedAttractor@@UAEPAVCTask@@@Z
public loc_636fb7
.text segment byte public use32 'CODE'
?clone@CTaskComplexUseClosestFreeScriptedAttractor@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_636f70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 010h], eax
je short loc_636fb7
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset ??_7CTaskComplexUseClosestFreeScriptedAttractor@@6B@
mov dword ptr [esi + 0Ch], 4
mov eax, esi
loc_636fb7:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
