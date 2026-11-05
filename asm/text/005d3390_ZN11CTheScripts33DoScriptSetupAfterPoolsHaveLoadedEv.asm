.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts24ScriptConnectLodsObjectsE:byte
extern _ZN11CTheScripts25ScriptConnectLodsFunctionEii:near
extern unk_a44804:byte
public _ZN11CTheScripts33DoScriptSetupAfterPoolsHaveLoadedEv
public loc_5d3393
public loc_5d33b3
.text segment byte public use32 'CODE'
_ZN11CTheScripts33DoScriptSetupAfterPoolsHaveLoadedEv:
push esi
xor esi, esi
loc_5d3393:
mov ecx, dword ptr [esi + _ZN11CTheScripts24ScriptConnectLodsObjectsE]
cmp ecx, -1
je short loc_5d33b3
mov eax, dword ptr [esi + unk_a44804]
cmp eax, -1
je short loc_5d33b3
push eax
push ecx
call near ptr _ZN11CTheScripts25ScriptConnectLodsFunctionEii
add esp, 8
loc_5d33b3:
add esi, 8
cmp esi, 050h
jb short loc_5d3393
pop esi
ret
db 090h,090h,090h
.text ends
end
