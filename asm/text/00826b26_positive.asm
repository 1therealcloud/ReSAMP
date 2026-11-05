.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859ef8:byte
public __positive
public loc_826b3d
.text segment byte public use32 'CODE'
__positive:
mov eax, dword ptr [esp + 4]
fld qword ptr [eax]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 1
jne short loc_826b3d
xor eax, eax
inc eax
ret
loc_826b3d:
xor eax, eax
ret
.text ends
end
