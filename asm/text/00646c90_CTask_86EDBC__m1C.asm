.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_64ec90:near
public CTask_86EDBC__m1C
public loc_646c9c
.text segment byte public use32 'CODE'
CTask_86EDBC__m1C:
mov eax, dword ptr [ecx + 8]
test eax, eax
jne short loc_646c9c
mov al, 1
ret 4
loc_646c9c:
mov edx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx + 0Ch]
push edx
push ecx
push eax
call near ptr sub_64ec90
add esp, 0Ch
neg al
sbb al, al
inc al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
