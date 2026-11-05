.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b10:byte
extern unk_c0e978:byte
public _sub_406E60
public loc_406e79
.text segment byte public use32 'CODE'
_sub_406E60:
fld dword ptr ds:[unk_c0e978]
fcomp dword ptr ds:[unk_858b10]
fnstsw ax
test ah, 041h
jne short loc_406e79
mov eax, 1
ret
loc_406e79:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
