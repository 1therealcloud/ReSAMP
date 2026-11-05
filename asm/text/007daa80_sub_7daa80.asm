.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2be0:near
public sub_7daa80
.text segment byte public use32 'CODE'
sub_7daa80:
mov ecx, dword ptr [esp + 4]
push 4
mov eax, dword ptr [ecx + 0110h]
mov edx, eax
mov byte ptr [esp + 0Bh], al
shr edx, 018h
mov byte ptr [esp + 8], dl
mov edx, eax
shr edx, 010h
mov byte ptr [esp + 9], dl
mov edx, eax
lea eax, [esp + 8]
shr edx, 8
push eax
push ecx
mov byte ptr [esp + 012h], dl
call near ptr sub_7d2be0
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
