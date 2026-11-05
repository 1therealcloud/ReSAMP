.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CoUninitialize:byte
public CoUninitialize
.text segment byte public use32 'CODE'
CoUninitialize:
jmp dword ptr ds:[__imp_CoUninitialize]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
