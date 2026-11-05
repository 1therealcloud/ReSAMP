.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CVector__InvertVec
.text segment byte public use32 'CODE'
CVector__InvertVec:
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 8]
fchs
fld dword ptr [eax + 4]
fchs
fld dword ptr [eax]
mov eax, dword ptr [esp + 4]
fchs
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
ret
db 090h
.text ends
end
