.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b74550:byte
extern unk_b7456c:byte
extern unk_b74588:byte
public _ZN8CProfile14SuspendProfileE8eProfile
.text segment byte public use32 'CODE'
_ZN8CProfile14SuspendProfileE8eProfile:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax*4 + unk_b74588]
fchs
fst dword ptr [eax*4 + unk_b7456c]
lea eax, [eax*4 + unk_b74550]
fadd dword ptr [eax]
fstp dword ptr [eax]
ret
.text ends
end
