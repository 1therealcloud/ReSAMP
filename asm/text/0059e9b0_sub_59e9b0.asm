.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_59e750:near
public sub_59e9b0
public loc_59e9b5
public loc_59e9c3
public loc_59e9c8
.text segment byte public use32 'CODE'
sub_59e9b0:
xor eax, eax
lea edx, [ecx + 1]
loc_59e9b5:
cmp byte ptr [edx], 0
je short loc_59e9c8
inc eax
add edx, 020h
cmp eax, 040h
jl short loc_59e9b5
loc_59e9c3:
xor al, al
ret 010h
loc_59e9c8:
shl eax, 5
add eax, ecx
test eax, eax
je short loc_59e9c3
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr sub_59e750
test al, al
je short loc_59e9c3
mov al, 1
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
