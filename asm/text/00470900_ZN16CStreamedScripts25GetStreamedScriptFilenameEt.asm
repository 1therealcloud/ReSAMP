.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CStreamedScripts25GetStreamedScriptFilenameEt
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts25GetStreamedScriptFilenameEt:
movzx eax, word ptr [esp + 4]
shl eax, 5
lea eax, [eax + ecx*1 + 8]
ret 4
db 090h
.text ends
end
