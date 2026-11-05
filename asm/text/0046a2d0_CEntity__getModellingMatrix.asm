.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEntity__getModellingMatrix
public loc_46a2de
.text segment byte public use32 'CODE'
CEntity__getModellingMatrix:
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_46a2de
mov eax, dword ptr [eax + 4]
add eax, 010h
ret
loc_46a2de:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
