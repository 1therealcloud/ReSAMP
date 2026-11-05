.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b6052
.text segment byte public use32 'CODE'
sub_7b6052:
movlps qword ptr [eax], xmm0
movaps xmm1, xmm0
add eax, 8
movhlps xmm1, xmm0
movss dword ptr [eax], xmm1
ret
.text ends
end
