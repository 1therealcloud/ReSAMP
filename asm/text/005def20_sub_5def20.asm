.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5def20
public loc_5def45
public loc_5def52
.text segment byte public use32 'CODE'
sub_5def20:
mov eax, dword ptr [ecx + 046Ch]
xor edx, edx
test al, 010h
je short loc_5def45
and eax, 0FFFFFFEFh
or eax, 020h
mov dword ptr [ecx + 046Ch], eax
and dword ptr [ecx + 0528h], 0FFFFFFFBh
mov dword ptr [ecx + 0748h], edx
loc_5def45:
mov ecx, dword ptr [ecx + 0480h]
cmp ecx, edx
je short loc_5def52
mov dword ptr [ecx + 054h], edx
loc_5def52:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
