.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GetCurrentThreadId:byte
extern GetSystemTimeAsFileTime:byte
extern GetTickCount:byte
extern __imp_GetCurrentProcessId:byte
extern __imp_QueryPerformanceCounter:byte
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
call dword ptr ds:[GetSystemTimeAsFileTime]
mov esi, dword ptr [ebp - 4]
xor esi, dword ptr [ebp - 8]
call dword ptr ds:[__imp_GetCurrentProcessId]
xor esi, eax
call dword ptr ds:[GetCurrentThreadId]
xor esi, eax
call dword ptr ds:[GetTickCount]
xor esi, eax
lea eax, [ebp - 010h]
push eax
call dword ptr ds:[__imp_QueryPerformanceCounter]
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
