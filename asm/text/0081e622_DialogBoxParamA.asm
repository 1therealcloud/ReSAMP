.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_DialogBoxParamA:byte
public DialogBoxParamA
.text segment byte public use32 'CODE'
DialogBoxParamA:
jmp dword ptr ds:[__imp_DialogBoxParamA]
.text ends
end
