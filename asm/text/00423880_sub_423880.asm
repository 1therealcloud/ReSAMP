.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_423880
public loc_4238a4
public loc_4238ae
public loc_4238c6
.text segment byte public use32 'CODE'
sub_423880:
mov eax, dword ptr [esp + 4]
mov cx, word ptr [eax + 020h]
and cx, 1
mov dword ptr [eax + 098Ch], 0BE99999Ah
je short loc_4238a4
mov dword ptr [eax + 0988h], 03F800000h
jmp short loc_4238ae
loc_4238a4:
mov dword ptr [eax + 0988h], 0BF800000h
loc_4238ae:
xor edx, edx
cmp cx, dx
mov dword ptr [eax + 0994h], edx
je short loc_4238c6
mov dword ptr [eax + 0990h], 03F800000h
ret
loc_4238c6:
mov dword ptr [eax + 0990h], 0BF800000h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
