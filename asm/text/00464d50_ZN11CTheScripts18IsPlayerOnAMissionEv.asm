.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts14OnAMissionFlagE:byte
public _ZN11CTheScripts18IsPlayerOnAMissionEv
public loc_464d65
.text segment byte public use32 'CODE'
_ZN11CTheScripts18IsPlayerOnAMissionEv:
mov eax, dword ptr ds:[_ZN11CTheScripts14OnAMissionFlagE]
test eax, eax
je short loc_464d65
cmp dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE], 1
jne short loc_464d65
mov al, 1
ret
loc_464d65:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
