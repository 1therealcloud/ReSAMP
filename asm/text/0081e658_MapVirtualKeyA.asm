.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__MapVirtualKeyA@8:byte
public MapVirtualKeyA
.text segment byte public use32 'CODE'
MapVirtualKeyA:
jmp dword ptr ds:[__imp__MapVirtualKeyA@8]
.text ends
end
