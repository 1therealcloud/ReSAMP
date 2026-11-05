.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CCamera22CalculateDerivedValuesEbb:near
extern _ZN7CMatrixaSERKS_:near
extern obj_B6FE40:byte
extern sub_50afa0:near
public sub_51a560
.text segment byte public use32 'CODE'
sub_51a560:
push esi
mov esi, ecx
push edi
lea edi, [esi + 0974h]
push edi
mov ecx, offset obj_B6FE40
call near ptr _ZN7CMatrixaSERKS_
lea eax, [esi + 0ADCh]
push eax
mov ecx, edi
call near ptr _ZN7CMatrixaSERKS_
push 1
mov ecx, esi
call near ptr sub_50afa0
push 0
push 1
mov ecx, esi
call near ptr _ZN7CCamera22CalculateDerivedValuesEbb
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
