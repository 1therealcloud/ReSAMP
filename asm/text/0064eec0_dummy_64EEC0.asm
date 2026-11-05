.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_64EEC0
.text segment byte public use32 'CODE'
dummy_64EEC0:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
xor eax, eax
cmp cl, 028h
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
