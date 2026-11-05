.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DefaultPCSaveFileName:byte
extern aGtasasf:byte
extern aSS_0:byte
extern sprintf:near
public _ZN8C_PcSave16SetSaveDirectoryEPKc
.text segment byte public use32 'CODE'
_ZN8C_PcSave16SetSaveDirectoryEPKc:
mov eax, dword ptr [esp + 4]
push offset aGtasasf
push eax
push offset aSS_0
push offset DefaultPCSaveFileName
call near ptr sprintf
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
