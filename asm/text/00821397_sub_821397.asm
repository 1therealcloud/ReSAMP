.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __cfltcvt_init_0:near
extern __ms_p5_mp_test_fdiv:near
extern __setdefaultprecision:near
extern unk_c9ac00:byte
public sub_821397
.text segment byte public use32 'CODE'
sub_821397:
call near ptr __cfltcvt_init_0
call near ptr __ms_p5_mp_test_fdiv
mov dword ptr ds:[unk_c9ac00], eax
call near ptr __setdefaultprecision
fnclex
ret
.text ends
end
