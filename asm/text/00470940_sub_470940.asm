.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts24ScriptConnectLodsObjectsE:byte
extern unk_a44804:byte
public _sub_470940
.text segment byte public use32 'CODE'
_sub_470940:
movzx eax, word ptr [esp + 4]
shl eax, 3
or ecx, 0FFFFFFFFh
mov dword ptr [eax + _ZN11CTheScripts24ScriptConnectLodsObjectsE], ecx
mov dword ptr [eax + unk_a44804], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
