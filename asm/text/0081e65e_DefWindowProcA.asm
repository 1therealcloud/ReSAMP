.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DefWindowProcA@16:byte
public DefWindowProcA
.text segment byte public use32 'CODE'
DefWindowProcA:
jmp dword ptr ds:[__imp__DefWindowProcA@16]
.text ends
end
