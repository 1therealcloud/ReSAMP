.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts24InvisibilitySettingArrayE:byte
public _ZN11CTheScripts30UndoEntityInvisibilitySettingsEv
public loc_4812e0
public loc_4812f8
.text segment byte public use32 'CODE'
_ZN11CTheScripts30UndoEntityInvisibilitySettingsEv:
push edi
mov eax, offset _ZN11CTheScripts24InvisibilitySettingArrayE
mov edi, 014h
mov edx, 1
loc_4812e0:
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_4812f8
or dword ptr [ecx + 01Ch], 080h
mov ecx, dword ptr [eax]
or dword ptr [ecx + 01Ch], edx
mov dword ptr [eax], 0
loc_4812f8:
add eax, 4
dec edi
jne short loc_4812e0
pop edi
ret
.text ends
end
