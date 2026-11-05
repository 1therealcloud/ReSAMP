.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DefaultPCSaveFileName:byte
extern aSIS:byte
extern a_b:byte
extern sprintf:near
public _ZN8C_PcSave20GenerateGameFilenameEiPc
.text segment byte public use32 'CODE'
_ZN8C_PcSave20GenerateGameFilenameEiPc:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push offset a_b
inc eax
push eax
push offset DefaultPCSaveFileName
push offset aSIS
push ecx
call near ptr sprintf
add esp, 014h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
