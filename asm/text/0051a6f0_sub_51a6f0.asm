.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_516560:near
extern unk_858c54:byte
public sub_51a6f0
public loc_51a706
public loc_51a732
.text segment byte public use32 'CODE'
sub_51a6f0:
push ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_51a706
fadd dword ptr ds:[unk_858c54]
loc_51a706:
fcom dword ptr [ecx + 0C98h]
fnstsw ax
test ah, 041h
jp short loc_51a732
fsub dword ptr [ecx + 0C94h]
push ecx
fld dword ptr [ecx + 0C98h]
fsub dword ptr [ecx + 0C94h]
fdivp st(1), st(0)
fstp dword ptr [esp]
call near ptr sub_516560
pop ecx
ret
loc_51a732:
fstp st(0)
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
