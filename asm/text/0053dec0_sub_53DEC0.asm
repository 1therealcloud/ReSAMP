.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cd4dc:byte
public _sub_53DEC0
.text segment byte public use32 'CODE'
_sub_53DEC0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + unk_8cd4dc]
ret
db 090h,090h,090h,090h
.text ends
end
