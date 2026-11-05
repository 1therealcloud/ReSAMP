.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts24ScriptAttachedAnimGroupsE:byte
extern unk_a44854:byte
public _ZN11CTheScripts26InitialiseSpecialAnimGroupEt
.text segment byte public use32 'CODE'
_ZN11CTheScripts26InitialiseSpecialAnimGroupEt:
movzx eax, word ptr [esp + 4]
lea eax, [eax + eax*4]
shl eax, 2
mov dword ptr [eax + _ZN11CTheScripts24ScriptAttachedAnimGroupsE], 0FFFFFFFFh
mov byte ptr [eax + unk_a44854], 0
ret
db 090h,090h,090h
.text ends
end
