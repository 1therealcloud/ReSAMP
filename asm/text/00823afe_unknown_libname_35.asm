.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ExitProcess@4:byte
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetProcAddress@8:byte
extern aCorexitprocess:byte
extern aMscoree_dll:byte
public unknown_libname_35
public loc_823b23
.text segment byte public use32 'CODE'
unknown_libname_35:
push offset aMscoree_dll
call dword ptr ds:[__imp__GetModuleHandleA@4]
test eax, eax
je short loc_823b23
push offset aCorexitprocess
push eax
call dword ptr ds:[__imp__GetProcAddress@8]
test eax, eax
je short loc_823b23
push dword ptr [esp + 4]
call eax
loc_823b23:
push dword ptr [esp + 4]
call dword ptr ds:[__imp__ExitProcess@4]
int 3
.text ends
end
