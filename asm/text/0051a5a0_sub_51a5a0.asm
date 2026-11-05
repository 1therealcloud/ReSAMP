.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
extern _ZN7CCamera22CalculateDerivedValuesEbb:near
extern obj_B6FE40:byte
extern sub_50afa0:near
public sub_51a5a0
.text segment byte public use32 'CODE'
sub_51a5a0:
push esi
push offset obj_B6FE40
mov esi, ecx
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
push 1
mov ecx, esi
call near ptr sub_50afa0
push 0
push 0
mov ecx, esi
call near ptr _ZN7CCamera22CalculateDerivedValuesEbb
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
