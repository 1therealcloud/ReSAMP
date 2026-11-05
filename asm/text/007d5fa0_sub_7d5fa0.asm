.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859068:byte
extern unk_85a310:byte
public sub_7d5fa0
public loc_7d5fd0
.text segment byte public use32 'CODE'
sub_7d5fa0:
fld qword ptr [esp + 8]
fld qword ptr [esp + 010h]
fld st(1)
fmul st(0), st(1)
fsub qword ptr ds:[unk_85a310]
fabs
fcomp qword ptr ds:[unk_859068]
fnstsw ax
and eax, 04100h
mov eax, dword ptr [esp + 4]
jne short loc_7d5fd0
mov ecx, dword ptr [eax + 070h]
or ch, 020h
mov dword ptr [eax + 070h], ecx
loc_7d5fd0:
fstp dword ptr [eax + 015Ch]
fstp dword ptr [eax + 0160h]
ret
db 090h,090h,090h
.text ends
end
