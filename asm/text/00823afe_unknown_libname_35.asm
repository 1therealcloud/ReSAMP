.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ExitProcess:byte
extern __imp_GetModuleHandleA:byte
extern __imp_GetProcAddress:byte
extern aCorexitprocess:byte
extern aMscoree_dll:byte
public unknown_libname_35
public loc_823b23
.text segment byte public use32 'CODE'
unknown_libname_35:
push offset aMscoree_dll
call dword ptr ds:[__imp_GetModuleHandleA]
test eax, eax
je short loc_823b23
push offset aCorexitprocess
push eax
call dword ptr ds:[__imp_GetProcAddress]
test eax, eax
je short loc_823b23
push dword ptr [esp + 4]
call eax
loc_823b23:
push dword ptr [esp + 4]
call dword ptr ds:[ExitProcess]
db 0CCh ; int3 
.text ends
end
