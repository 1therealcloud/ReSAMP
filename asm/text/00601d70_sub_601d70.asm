.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CheckTaskGoToPOINT:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
public sub_601d70
public loc_601d91
.text segment byte public use32 'CODE'
sub_601d70:
push esi
add ecx, 4
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_601d91
push esi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_601d91
mov eax, dword ptr [esi + 8]
pop esi
ret
loc_601d91:
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
