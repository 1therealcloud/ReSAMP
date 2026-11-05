.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_5FE960
public loc_5fe96c
public loc_5fe975
public loc_5fe981
public loc_5fe98b
.text segment byte public use32 'CODE'
dummy_5FE960:
mov al, byte ptr [ecx + 020h]
test al, al
jne short loc_5fe96c
mov al, 1
ret 4
loc_5fe96c:
push esi
mov esi, dword ptr [esp + 8]
xor al, al
xor edx, edx
loc_5fe975:
cmp dword ptr [ecx + edx*4], -2
jne short loc_5fe981
cmp dword ptr [ecx + edx*4 + 010h], esi
je short loc_5fe98b
loc_5fe981:
inc edx
cmp edx, 4
jl short loc_5fe975
pop esi
ret 4
loc_5fe98b:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
