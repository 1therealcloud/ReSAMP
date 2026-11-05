.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN17CScriptsForBrainsC2Ev:near
public unknown_libname_128
.text segment byte public use32 'CODE'
unknown_libname_128:
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
jmp near ptr _ZN17CScriptsForBrainsC2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
