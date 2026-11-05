.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c0ec78:byte
public _sub_406F40
.text segment byte public use32 'CODE'
_sub_406F40:
mov eax, dword ptr [esp + 4]
movsx eax, word ptr [eax*2 + unk_c0ec78]
ret
db 090h,090h,090h
.text ends
end
