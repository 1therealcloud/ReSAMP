.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CVector__Scale_1
.text segment byte public use32 'CODE'
CVector__Scale_1:
fld dword ptr [esp + 4]
mov eax, ecx
fmul dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [esp + 4]
fmul dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 4]
fmul dword ptr [eax + 8]
fstp dword ptr [eax + 8]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
