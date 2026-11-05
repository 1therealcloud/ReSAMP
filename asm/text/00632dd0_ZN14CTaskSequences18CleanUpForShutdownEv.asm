.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN20CTaskComplexSequence5FlushEv:near
extern unk_c17898:byte
extern unk_c188f0:byte
public _ZN14CTaskSequences18CleanUpForShutdownEv
public loc_632de0
.text segment byte public use32 'CODE'
_ZN14CTaskSequences18CleanUpForShutdownEv:
push esi
push edi
xor edi, edi
mov esi, offset _ZN14CTaskSequences15ms_taskSequenceE
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_632de0:
mov ecx, esi
mov byte ptr [edi + unk_c17898], 0
call near ptr _ZN20CTaskComplexSequence5FlushEv
add esi, 040h
inc edi
cmp esi, offset unk_c188f0
jl short loc_632de0
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
