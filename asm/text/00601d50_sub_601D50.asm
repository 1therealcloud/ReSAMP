.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CheckTaskGoToPOINT:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
public _sub_601D50
public loc_601d5f
.text segment byte public use32 'CODE'
_sub_601D50:
add ecx, 4
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
jne short loc_601d5f
xor al, al
ret
loc_601d5f:
push eax
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
setne al
ret
db 090h,090h
.text ends
end
