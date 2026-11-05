.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FindClose@4:byte
public FindClose
.text segment byte public use32 'CODE'
FindClose:
jmp dword ptr ds:[__imp__FindClose@4]
.text ends
end
