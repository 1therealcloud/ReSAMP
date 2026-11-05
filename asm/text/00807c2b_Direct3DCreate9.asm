.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_Direct3DCreate9:byte
public Direct3DCreate9
.text segment byte public use32 'CODE'
Direct3DCreate9:
jmp dword ptr ds:[__imp_Direct3DCreate9]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
