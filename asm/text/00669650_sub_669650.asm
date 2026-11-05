.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_669650
public loc_66966c
public loc_66967c
.text segment byte public use32 'CODE'
sub_669650:
mov al, byte ptr [esp + 8]
test al, al
je short loc_66967c
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esp + 4]
cmp eax, ecx
jne short loc_66966c
mov eax, 0516h
ret
loc_66966c:
inc eax
sub eax, ecx
neg eax
sbb eax, eax
and eax, 0FFFFFFFDh
add eax, 0387h
ret
loc_66967c:
mov eax, 0384h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
