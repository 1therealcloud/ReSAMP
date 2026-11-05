.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CompareStringA@24:byte
extern __imp__CompareStringW@24:byte
extern __imp__EnumSystemLocalesA@8:byte
extern __imp__FatalAppExitA@8:byte
extern __imp__FlushFileBuffers@4:byte
extern __imp__FreeEnvironmentStringsA@4:byte
extern __imp__FreeEnvironmentStringsW@4:byte
extern __imp__GetACP@0:byte
extern __imp__GetCPInfo@8:byte
extern __imp__GetCurrentThreadId@0:byte
extern __imp__GetDateFormatA@24:byte
extern __imp__GetEnvironmentStrings@0:byte
extern __imp__GetEnvironmentStringsW@0:byte
extern __imp__GetFileType@4:byte
extern __imp__GetLocaleInfoA@16:byte
extern __imp__GetLocaleInfoW@16:byte
extern __imp__GetOEMCP@0:byte
extern __imp__GetStdHandle@4:byte
extern __imp__GetStringTypeA@20:byte
extern __imp__GetStringTypeW@16:byte
extern __imp__GetTickCount@0:byte
extern __imp__GetTimeFormatA@24:byte
extern __imp__GetTimeZoneInformation@4:byte
extern __imp__HeapCreate@12:byte
extern __imp__HeapDestroy@4:byte
extern __imp__HeapSize@12:byte
extern __imp__IsBadCodePtr@4:byte
extern __imp__IsBadReadPtr@8:byte
extern __imp__IsBadWritePtr@8:byte
extern __imp__IsValidCodePage@4:byte
extern __imp__IsValidLocale@8:byte
extern __imp__LCMapStringA@24:byte
extern __imp__LCMapStringW@24:byte
extern __imp__SetConsoleCtrlHandler@8:byte
extern __imp__SetEndOfFile@4:byte
extern __imp__SetEnvironmentVariableA@8:byte
extern __imp__SetHandleCount@4:byte
extern __imp__SetStdHandle@8:byte
extern __imp__SetUnhandledExceptionFilter@4:byte
extern __imp__TlsAlloc@0:byte
extern __imp__TlsGetValue@4:byte
extern __imp__TlsSetValue@8:byte
extern __imp__UnhandledExceptionFilter@4:byte
extern __imp__VirtualAlloc@16:byte
extern __imp__VirtualFree@12:byte
extern __imp__VirtualProtect@16:byte
extern __imp__VirtualQuery@12:byte
extern __imp__WriteFile@20:byte
public ___threadid_0
public TlsAlloc
.text segment byte public use32 'CODE'
___threadid_0:
jmp dword ptr ds:[__imp__GetCurrentThreadId@0]
jmp dword ptr ds:[__imp__TlsSetValue@8]
jmp dword ptr ds:[__imp__TlsGetValue@4]
TlsAlloc:
jmp dword ptr ds:[__imp__TlsAlloc@0]
jmp dword ptr ds:[__imp__HeapSize@12]
jmp dword ptr ds:[__imp__SetUnhandledExceptionFilter@4]
jmp dword ptr ds:[__imp__FatalAppExitA@8]
jmp dword ptr ds:[__imp__WriteFile@20]
jmp dword ptr ds:[__imp__LCMapStringA@24]
jmp dword ptr ds:[__imp__LCMapStringW@24]
jmp dword ptr ds:[__imp__FlushFileBuffers@4]
jmp dword ptr ds:[__imp__SetHandleCount@4]
jmp dword ptr ds:[__imp__GetStdHandle@4]
jmp dword ptr ds:[__imp__GetFileType@4]
jmp dword ptr ds:[__imp__HeapDestroy@4]
jmp dword ptr ds:[__imp__HeapCreate@12]
jmp dword ptr ds:[__imp__VirtualFree@12]
jmp dword ptr ds:[__imp__VirtualAlloc@16]
jmp dword ptr ds:[__imp__IsBadWritePtr@8]
jmp dword ptr ds:[__imp__UnhandledExceptionFilter@4]
jmp dword ptr ds:[__imp__FreeEnvironmentStringsA@4]
jmp dword ptr ds:[__imp__GetEnvironmentStrings@0]
jmp dword ptr ds:[__imp__FreeEnvironmentStringsW@4]
jmp dword ptr ds:[__imp__GetEnvironmentStringsW@0]
jmp dword ptr ds:[__imp__SetConsoleCtrlHandler@8]
jmp dword ptr ds:[__imp__GetTimeFormatA@24]
jmp dword ptr ds:[__imp__GetDateFormatA@24]
jmp dword ptr ds:[__imp__GetCPInfo@8]
jmp dword ptr ds:[__imp__GetLocaleInfoA@16]
jmp dword ptr ds:[__imp__EnumSystemLocalesA@8]
jmp dword ptr ds:[__imp__IsValidLocale@8]
jmp dword ptr ds:[__imp__IsValidCodePage@4]
jmp dword ptr ds:[__imp__GetStringTypeA@20]
jmp dword ptr ds:[__imp__GetStringTypeW@16]
jmp dword ptr ds:[__imp__IsBadReadPtr@8]
jmp dword ptr ds:[__imp__IsBadCodePtr@4]
jmp dword ptr ds:[__imp__GetACP@0]
jmp dword ptr ds:[__imp__GetOEMCP@0]
jmp dword ptr ds:[__imp__VirtualProtect@16]
jmp dword ptr ds:[__imp__VirtualQuery@12]
jmp dword ptr ds:[__imp__GetTickCount@0]
jmp dword ptr ds:[__imp__SetStdHandle@8]
jmp dword ptr ds:[__imp__CompareStringA@24]
jmp dword ptr ds:[__imp__CompareStringW@24]
jmp dword ptr ds:[__imp__SetEnvironmentVariableA@8]
jmp dword ptr ds:[__imp__GetTimeZoneInformation@4]
jmp dword ptr ds:[__imp__SetEndOfFile@4]
jmp dword ptr ds:[__imp__GetLocaleInfoW@16]
.text ends
end
