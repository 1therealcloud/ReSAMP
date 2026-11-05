.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_MapViewOfFile:byte
public MapViewOfFile
.text segment byte public use32 'CODE'
MapViewOfFile:
jmp dword ptr ds:[__imp_MapViewOfFile]
.text ends
end
