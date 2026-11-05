.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetCurrentProcessId@0:byte
extern __imp__GetCurrentThreadId@0:byte
extern __imp__GetSystemTimeAsFileTime@4:byte
extern __imp__GetTickCount@0:byte
extern __imp__QueryPerformanceCounter@4:byte
extern unk_8e31bc:byte
public ___security_init_cookie
public loc_833a1d
.text segment byte public use32 'CODE'
___security_init_cookie:
push ebp
mov ebp, esp
sub esp, 010h
push esi
lea eax, [ebp - 8]
push eax
call dword ptr ds:[__imp__GetSystemTimeAsFileTime@4]
mov esi, dword ptr [ebp - 4]
xor esi, dword ptr [ebp - 8]
call dword ptr ds:[__imp__GetCurrentProcessId@0]
xor esi, eax
call dword ptr ds:[__imp__GetCurrentThreadId@0]
xor esi, eax
call dword ptr ds:[__imp__GetTickCount@0]
xor esi, eax
lea eax, [ebp - 010h]
push eax
call dword ptr ds:[__imp__QueryPerformanceCounter@4]
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 010h]
xor esi, eax
mov dword ptr ds:[unk_8e31bc], esi
jne short loc_833a1d
mov dword ptr ds:[unk_8e31bc], 0BB40E64Eh
loc_833a1d:
pop esi
leave
ret
.text ends
end
