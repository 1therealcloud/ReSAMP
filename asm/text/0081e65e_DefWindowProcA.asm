.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_DefWindowProcA:byte
public DefWindowProcA
.text segment byte public use32 'CODE'
DefWindowProcA:
jmp dword ptr ds:[__imp_DefWindowProcA]
.text ends
end
