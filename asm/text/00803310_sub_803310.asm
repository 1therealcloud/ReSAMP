.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_8030c0:near
extern sub_803340:near
public sub_803310
.text segment byte public use32 'CODE'
sub_803310:
push ecx
mov ecx, dword ptr [esp + 8]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push offset sub_803340
push 014h
push ecx
mov dword ptr [esp + 010h], 0
call near ptr sub_8030c0
mov eax, dword ptr [esp + 010h]
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
