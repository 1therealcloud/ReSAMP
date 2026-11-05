.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public sub_6822b0
public loc_6822ce
.text segment byte public use32 'CODE'
sub_6822b0:
mov eax, dword ptr [ecx + 038h]
mov ecx, dword ptr [ecx + 034h]
mov eax, dword ptr [eax + 047Ch]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_6822ce
movsx eax, byte ptr [eax + 059h]
ret
loc_6822ce:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
