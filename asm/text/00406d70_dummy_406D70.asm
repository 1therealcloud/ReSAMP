.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_406D70
.text segment byte public use32 'CODE'
dummy_406D70:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax]
fsub dword ptr [ecx]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fstp dword ptr [eax + 8]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
