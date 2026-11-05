.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6B5F90
public loc_6b5fa1
.text segment byte public use32 'CODE'
dummy_6B5F90:
mov eax, dword ptr [ecx + 0514h]
test eax, eax
jbe short loc_6b5fa1
dec eax
mov dword ptr [ecx + 0514h], eax
loc_6b5fa1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
