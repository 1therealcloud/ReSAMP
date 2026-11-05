.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_67A380
.text segment byte public use32 'CODE'
dummy_67A380:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 02Ch], 0
ret
db 090h,090h,090h,090h
.text ends
end
