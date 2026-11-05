.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_constructor:near
extern nullsub_31:near
extern sub_56cde0:near
public sub_56ce30
public loc_56ce51
.text segment byte public use32 'CODE'
sub_56ce30:
push esi
push offset nullsub_31
push offset sub_56cde0
push 010h
mov esi, ecx
push 8
push esi
call near ptr __vector_constructor
lea eax, [esi + 5]
mov ecx, 010h
xor edx, edx
loc_56ce51:
mov dword ptr [eax - 5], edx
mov byte ptr [eax - 1], dl
mov byte ptr [eax], dl
add eax, 8
dec ecx
jne short loc_56ce51
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
