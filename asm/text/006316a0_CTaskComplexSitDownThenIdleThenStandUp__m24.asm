.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleStandStill@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6316a0:near
public CTaskComplexSitDownThenIdleThenStandUp__m24
public loc_631714
.text segment byte public use32 'CODE'
CTaskComplexSitDownThenIdleThenStandUp__m24:
push -1
push offset _eh_handler_6316a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 014h], ebx
je short loc_631714
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset ??_7CTaskSimpleStandStill@@6B@
mov dword ptr [esi + 8], 064h
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov byte ptr [esi + 014h], bl
mov byte ptr [esi + 015h], bl
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], bl
mov dword ptr [esi + 01Ch], 041000000h
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_631714:
mov ecx, dword ptr [esp + 0Ch]
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
