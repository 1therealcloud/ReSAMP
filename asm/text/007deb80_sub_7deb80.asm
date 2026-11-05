.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public sub_7deb80
public loc_7debb9
public loc_7debc1
.text segment byte public use32 'CODE'
sub_7deb80:
mov ecx, dword ptr [esp + 4]
sub esp, 01F4h
test ecx, ecx
je short loc_7debc1
mov eax, dword ptr [esp + 01FCh]
push ecx
test eax, eax
je short loc_7debb9
mov edx, dword ptr [esp + 0204h]
lea ecx, [esp + 4]
push ecx
mov dword ptr [esp + 01F0h], edx
call eax
add esp, 8
add esp, 01F4h
ret
loc_7debb9:
call near ptr _free
add esp, 4
loc_7debc1:
add esp, 01F4h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
