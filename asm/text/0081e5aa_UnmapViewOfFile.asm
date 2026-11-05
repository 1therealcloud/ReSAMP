.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__UnmapViewOfFile@4:byte
public UnmapViewOfFile
.text segment byte public use32 'CODE'
UnmapViewOfFile:
jmp dword ptr ds:[__imp__UnmapViewOfFile@4]
.text ends
end
