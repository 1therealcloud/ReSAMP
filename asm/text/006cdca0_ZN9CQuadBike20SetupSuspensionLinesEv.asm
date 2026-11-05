.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile20SetupSuspensionLinesEv:near
public _ZN9CQuadBike20SetupSuspensionLinesEv
.text segment byte public use32 'CODE'
_ZN9CQuadBike20SetupSuspensionLinesEv:
mov dword ptr [ecx + 09A8h], 03F800000h
jmp near ptr _ZN11CAutomobile20SetupSuspensionLinesEv
db 090h
.text ends
end
