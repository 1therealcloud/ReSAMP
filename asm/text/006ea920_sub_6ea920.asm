.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6e76f0:near
extern sub_6ea8a0:near
public sub_6ea920
public loc_6ea938
.text segment byte public use32 'CODE'
sub_6ea920:
push esi
mov esi, dword ptr [esp + 8]
push 0
push esi
call near ptr sub_6e76f0
add esp, 8
test al, al
je short loc_6ea938
xor al, al
pop esi
ret
loc_6ea938:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push eax
push ecx
push edx
push esi
call near ptr sub_6ea8a0
add esp, 010h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
