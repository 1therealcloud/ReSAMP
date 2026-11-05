.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPedAcquaintance__reset
.text segment byte public use32 'CODE'
CPedAcquaintance__reset:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + eax*4], 0
ret 4
db 090h,090h
.text ends
end
