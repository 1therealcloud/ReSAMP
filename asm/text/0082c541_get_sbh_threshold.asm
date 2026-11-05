.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9c2e4:byte
extern unk_c9c2f8:byte
public __get_sbh_threshold
.text segment byte public use32 'CODE'
__get_sbh_threshold:
mov eax, dword ptr ds:[unk_c9c2f8]
sub eax, 3
neg eax
sbb eax, eax
not eax
and eax, dword ptr ds:[unk_c9c2e4]
ret
.text ends
end
