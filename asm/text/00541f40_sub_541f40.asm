.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern unk_858c14:byte
public sub_541f40
public loc_541f5c
.text segment byte public use32 'CODE'
sub_541f40:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 041h
jp short loc_541f5c
mov dword ptr ds:[_ZN6CTimer12ms_fTimeStepE], 03727C5ACh
ret
loc_541f5c:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN6CTimer12ms_fTimeStepE], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
