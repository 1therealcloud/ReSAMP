.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_78109a
.text segment byte public use32 'CODE'
sub_78109a:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [eax + 8]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [eax + 4]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [eax]
mov eax, dword ptr [ebp + 8]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
pop ebp
ret 0Ch
.text ends
end
