.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwOsGetFileInterface:near
public _ZN8CFileMgr4TellEi
.text segment byte public use32 'CODE'
_ZN8CFileMgr4TellEi:
call near ptr _RwOsGetFileInterface
jmp dword ptr [eax + 028h]
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
