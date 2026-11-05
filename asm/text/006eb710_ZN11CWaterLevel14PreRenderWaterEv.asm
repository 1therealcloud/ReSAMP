.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel17ScanThroughBlocksEv:near
extern _ZN11CWaterLevel26FindNearestWaterAndItsFlowEv:near
extern _ZN5CGame23CanSeeWaterFromCurrAreaEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern fZero:byte
extern sub_6eab50:near
extern unk_858cdc:byte
extern unk_c22890:byte
extern unk_c22894:byte
extern unk_c22898:byte
extern unk_c2289c:byte
public _ZN11CWaterLevel14PreRenderWaterEv
public loc_6eb733
public loc_6eb75c
public loc_6eb775
public loc_6eb78c
public loc_6eb78e
public loc_6eb794
public loc_6eb7b1
public loc_6eb7cf
public loc_6eb7f1
public loc_6eb800
.text segment byte public use32 'CODE'
_ZN11CWaterLevel14PreRenderWaterEv:
call near ptr _ZN5CGame23CanSeeWaterFromCurrAreaEv
test al, al
je near ptr loc_6eb800
call near ptr _ZN11CWaterLevel17ScanThroughBlocksEv
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and eax, 01Fh
cmp al, 01Dh
jne short loc_6eb733
call near ptr _ZN11CWaterLevel26FindNearestWaterAndItsFlowEv
loc_6eb733:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858cdc]
fld dword ptr ds:[unk_c22898]
fsub dword ptr ds:[unk_c22890]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_6eb75c
fchs
loc_6eb75c:
fcomp st(2)
fnstsw ax
test ah, 5
jp short loc_6eb775
mov ecx, dword ptr ds:[unk_c22898]
fstp st(0)
mov dword ptr ds:[unk_c22890], ecx
jmp short loc_6eb794
loc_6eb775:
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[unk_c22890]
fnstsw ax
test ah, 5
jp short loc_6eb78c
fsub st(0), st(1)
jmp short loc_6eb78e
loc_6eb78c:
fadd st(0), st(1)
loc_6eb78e:
fstp dword ptr ds:[unk_c22890]
loc_6eb794:
fld dword ptr ds:[unk_c2289c]
fsub dword ptr ds:[unk_c22894]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_6eb7b1
fchs
loc_6eb7b1:
fcomp st(2)
fnstsw ax
test ah, 5
jp short loc_6eb7cf
mov edx, dword ptr ds:[unk_c2289c]
fstp st(0)
mov dword ptr ds:[unk_c22894], edx
fstp st(0)
jmp near ptr sub_6eab50
loc_6eb7cf:
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[unk_c22894]
fnstsw ax
test ah, 5
jp short loc_6eb7f1
fsub st(0), st(1)
fstp dword ptr ds:[unk_c22894]
fstp st(0)
jmp near ptr sub_6eab50
loc_6eb7f1:
fadd st(0), st(1)
fstp dword ptr ds:[unk_c22894]
fstp st(0)
jmp near ptr sub_6eab50
loc_6eb800:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
