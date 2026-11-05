.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts17ScriptSphereArrayE:byte
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern unk_a9126c:byte
public __removeSphere
public loc_483bcb
.text segment byte public use32 'CODE'
__removeSphere:
mov eax, dword ptr [esp + 4]
push 0
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
add esp, 8
cmp eax, -1
je short loc_483bcb
lea eax, [eax + eax*2]
shl eax, 3
mov byte ptr [eax + _ZN11CTheScripts17ScriptSphereArrayE], 0
mov dword ptr [eax + unk_a9126c], 0
loc_483bcb:
ret
db 090h,090h,090h,090h
.text ends
end
