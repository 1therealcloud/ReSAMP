.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CVector__OperatorMinus
.text segment byte public use32 'CODE'
CVector__OperatorMinus:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax]
mov edx, dword ptr [esp + 8]
fsub dword ptr [edx]
fstp dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fstp dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fstp dword ptr [ecx + 8]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
