.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts12pIdleScriptsE:byte
extern _ZN11CTheScripts14pActiveScriptsE:byte
extern _ZN14CRunningScript4InitEv:near
public _ZN11CTheScripts14StartNewScriptEPh
public loc_464c34
public loc_464c3c
public loc_464c48
public loc_464c70
.text segment byte public use32 'CODE'
_ZN11CTheScripts14StartNewScriptEPh:
push esi
mov esi, dword ptr ds:[_ZN11CTheScripts12pIdleScriptsE]
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_464c34
mov ecx, dword ptr [esi]
mov dword ptr [eax], ecx
jmp short loc_464c3c
loc_464c34:
mov edx, dword ptr [esi]
mov dword ptr ds:[_ZN11CTheScripts12pIdleScriptsE], edx
loc_464c3c:
mov eax, dword ptr [esi]
test eax, eax
je short loc_464c48
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
loc_464c48:
mov ecx, esi
call near ptr _ZN14CRunningScript4InitEv
mov edx, dword ptr [esp + 8]
mov dword ptr [esi + 014h], edx
mov eax, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], 0
mov eax, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
test eax, eax
je short loc_464c70
mov dword ptr [eax + 4], esi
loc_464c70:
mov dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE], esi
mov byte ptr [esi + 0C4h], 1
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
