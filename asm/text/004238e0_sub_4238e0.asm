.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4238e0
public loc_423906
public loc_423914
public loc_42392e
.text segment byte public use32 'CODE'
sub_4238e0:
mov eax, dword ptr [esp + 4]
mov cx, word ptr [eax + 020h]
and cx, 1
mov dword ptr [eax + 0990h], 0BE99999Ah
je short loc_423906
mov edx, dword ptr [eax + 0A14h]
mov dword ptr [eax + 098Ch], edx
jmp short loc_423914
loc_423906:
fld dword ptr [eax + 0A14h]
fchs
fstp dword ptr [eax + 098Ch]
loc_423914:
test cx, cx
mov dword ptr [eax + 0998h], 0BF000000h
je short loc_42392e
mov dword ptr [eax + 0994h], 03F800000h
ret
loc_42392e:
mov dword ptr [eax + 0994h], 0BF800000h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
