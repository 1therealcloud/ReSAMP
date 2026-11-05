.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public sub_7dec70
public loc_7dec94
public loc_7dec9b
.text segment byte public use32 'CODE'
sub_7dec70:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_7dec9b
mov edx, dword ptr [esp + 8]
test edx, edx
je short loc_7dec9b
mov eax, dword ptr [ecx + 01F0h]
test eax, eax
je short loc_7dec94
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 4], ecx
jmp eax
loc_7dec94:
push edx
call near ptr _free
pop ecx
loc_7dec9b:
ret
db 090h,090h,090h,090h
.text ends
end
