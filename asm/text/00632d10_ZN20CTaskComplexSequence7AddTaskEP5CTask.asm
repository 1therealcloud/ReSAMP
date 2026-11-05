.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CTaskComplexSequence7AddTaskEP5CTask
public loc_632d15
public loc_632d31
public loc_632d36
.text segment byte public use32 'CODE'
_ZN20CTaskComplexSequence7AddTaskEP5CTask:
xor eax, eax
lea edx, [ecx + 010h]
loc_632d15:
cmp dword ptr [edx], 0
je short loc_632d36
inc eax
add edx, 4
cmp eax, 8
jl short loc_632d15
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_632d31
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_632d31:
xor al, al
ret 4
loc_632d36:
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + eax*4 + 010h], edx
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
