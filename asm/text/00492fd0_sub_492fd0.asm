.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts23ScriptEffectSystemArrayE:byte
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern unk_a44114:byte
public sub_492fd0
public loc_492ff4
.text segment byte public use32 'CODE'
sub_492fd0:
mov eax, dword ptr [esp + 4]
push 1
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
add esp, 8
cmp eax, -1
je short loc_492ff4
xor ecx, ecx
mov byte ptr [eax*8 + _ZN11CTheScripts23ScriptEffectSystemArrayE], cl
mov dword ptr [eax*8 + unk_a44114], ecx
loc_492ff4:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
