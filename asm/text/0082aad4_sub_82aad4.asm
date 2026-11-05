.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _report_failure:near
extern unk_8e31bc:byte
public sub_82aad4
public loc_82aadd
.text segment byte public use32 'CODE'
sub_82aad4:
cmp ecx, dword ptr ds:[unk_8e31bc]
jne short loc_82aadd
ret
loc_82aadd:
jmp near ptr _report_failure
.text ends
end
