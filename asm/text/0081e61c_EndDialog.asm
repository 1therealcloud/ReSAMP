.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__EndDialog@8:byte
public EndDialog
.text segment byte public use32 'CODE'
EndDialog:
jmp dword ptr ds:[__imp__EndDialog@8]
.text ends
end
