.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts12ScriptsArrayE:byte
extern _ZN11CTheScripts12pIdleScriptsE:byte
extern _ZN11CTheScripts14pActiveScriptsE:byte
extern _ZN14CRunningScript4InitEv:near
public _ZN11CTheScripts14StartNewScriptEPht
public loc_464cad
public loc_464cbb
public loc_464ccc
public loc_464cd4
public loc_464ce0
public loc_464d08
public loc_464d15
.text segment byte public use32 'CODE'
_ZN11CTheScripts14StartNewScriptEPht:
movzx eax, word ptr [esp + 8]
imul eax, eax, 0E0h
push esi
mov esi, dword ptr ds:[_ZN11CTheScripts12pIdleScriptsE]
add eax, offset _ZN11CTheScripts12ScriptsArrayE
test esi, esi
je short loc_464d15
jmp short loc_464cad
loc_464cad:
cmp esi, eax
je short loc_464cbb
mov esi, dword ptr [esi]
test esi, esi
jne short loc_464cad
mov eax, esi
pop esi
ret
loc_464cbb:
test esi, esi
je short loc_464d15
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_464ccc
mov ecx, dword ptr [esi]
mov dword ptr [eax], ecx
jmp short loc_464cd4
loc_464ccc:
mov edx, dword ptr [esi]
mov dword ptr ds:[_ZN11CTheScripts12pIdleScriptsE], edx
loc_464cd4:
mov eax, dword ptr [esi]
test eax, eax
je short loc_464ce0
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
loc_464ce0:
mov ecx, esi
call near ptr _ZN14CRunningScript4InitEv
mov edx, dword ptr [esp + 8]
mov dword ptr [esi + 014h], edx
mov eax, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], 0
mov eax, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
test eax, eax
je short loc_464d08
mov dword ptr [eax + 4], esi
loc_464d08:
mov dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE], esi
mov byte ptr [esi + 0C4h], 1
loc_464d15:
mov eax, esi
pop esi
ret
db 0B7h,0Dh,04Bh,090h,090h,090h,090h
.text ends
end
