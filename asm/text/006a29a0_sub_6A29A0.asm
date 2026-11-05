.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6A29A0
public loc_6a29b1
.text segment byte public use32 'CODE'
_sub_6A29A0:
mov eax, dword ptr [ecx + 0514h]
test eax, eax
jbe short loc_6a29b1
dec eax
mov dword ptr [ecx + 0514h], eax
loc_6a29b1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
