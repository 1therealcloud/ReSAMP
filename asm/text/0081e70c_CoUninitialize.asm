.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CoUninitialize@0:byte
public CoUninitialize
.text segment byte public use32 'CODE'
CoUninitialize:
jmp dword ptr ds:[__imp__CoUninitialize@0]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
