.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
public CRunningScript__SetIP
public loc_464db3
.text segment byte public use32 'CODE'
CRunningScript__SetIP:
mov eax, dword ptr [esp + 4]
test eax, eax
jge short loc_464db3
mov edx, dword ptr [ecx + 010h]
sub edx, eax
mov dword ptr [ecx + 014h], edx
ret 4
loc_464db3:
lea eax, [eax + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], eax
ret 4
db 090h
.text ends
end
