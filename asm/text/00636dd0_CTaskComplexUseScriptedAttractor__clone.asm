.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskComplexUseScriptedAttractor:byte
extern _eh_handler_636dd0:near
public CTaskComplexUseScriptedAttractor__clone
public loc_636e19
.text segment byte public use32 'CODE'
CTaskComplexUseScriptedAttractor__clone:
push -1
push offset _eh_handler_636dd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 010h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_636e19
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset __vt__CTaskComplexUseScriptedAttractor
mov dword ptr [esi + 0Ch], edi
mov eax, esi
loc_636e19:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
