.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern ___crtInitCritSecNoSpinCount@8:near
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetProcAddress@8:byte
extern __imp__SetLastError@4:byte
extern __try:near
extern aInitializecrit:byte
extern aKernel32_dll:byte
extern unk_88dd88:byte
extern unk_c9ac08:byte
extern unk_c9af94:byte
public ___crtInitCritSecAndSpinCount
public loc_833be8
public loc_833bf2
public loc_833c25
public loc_833c27
.text segment byte public use32 'CODE'
___crtInitCritSecAndSpinCount:
push 010h
push offset unk_88dd88
call near ptr __try
mov eax, dword ptr ds:[unk_c9af94]
test eax, eax
jne short loc_833bf2
cmp dword ptr ds:[unk_c9ac08], 1
je short loc_833be8
push offset aKernel32_dll
call dword ptr ds:[__imp__GetModuleHandleA@4]
test eax, eax
je short loc_833be8
push offset aInitializecrit
push eax
call dword ptr ds:[__imp__GetProcAddress@8]
mov dword ptr ds:[unk_c9af94], eax
test eax, eax
jne short loc_833bf2
loc_833be8:
mov eax, offset ___crtInitCritSecNoSpinCount@8
mov dword ptr ds:[unk_c9af94], eax
loc_833bf2:
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call eax
mov dword ptr [ebp - 01Ch], eax
jmp short loc_833c27
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
mov eax, dword ptr [eax]
mov dword ptr [ebp - 020h], eax
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
cmp dword ptr [ebp - 020h], 0C0000017h
jne short loc_833c25
push 8
call dword ptr ds:[__imp__SetLastError@4]
loc_833c25:
xor eax, eax
loc_833c27:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr __SEH_epilog
ret
.text ends
end
