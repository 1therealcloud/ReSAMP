.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts14StartNewScriptEPh:near
public _ZN11CTheScripts15StartTestScriptEv
.text segment byte public use32 'CODE'
_ZN11CTheScripts15StartTestScriptEv:
push offset _ZN11CTheScripts11ScriptSpaceE
call near ptr _ZN11CTheScripts14StartNewScriptEPh
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
