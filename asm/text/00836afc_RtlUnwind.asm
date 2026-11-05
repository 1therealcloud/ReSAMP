.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ExitProcess@4:byte
extern __imp__GetCurrentProcess@0:byte
extern __imp__GetStartupInfoA@4:byte
extern __imp__GetSystemTimeAsFileTime@4:byte
extern __imp__HeapAlloc@12:byte
extern __imp__HeapFree@12:byte
extern __imp__HeapReAlloc@16:byte
extern __imp__RtlUnwind@16:byte
extern __imp__TerminateProcess@8:byte
extern __imp__TlsFree@4:byte
public RtlUnwind
.text segment byte public use32 'CODE'
RtlUnwind:
jmp dword ptr ds:[__imp__RtlUnwind@16]
jmp dword ptr ds:[__imp__ExitProcess@4]
jmp dword ptr ds:[__imp__TerminateProcess@8]
jmp dword ptr ds:[__imp__GetCurrentProcess@0]
jmp dword ptr ds:[__imp__GetSystemTimeAsFileTime@4]
jmp dword ptr ds:[__imp__HeapFree@12]
jmp dword ptr ds:[__imp__HeapAlloc@12]
jmp dword ptr ds:[__imp__HeapReAlloc@16]
jmp dword ptr ds:[__imp__GetStartupInfoA@4]
jmp dword ptr ds:[__imp__TlsFree@4]
.text ends
end
