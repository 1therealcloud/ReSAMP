.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_9788cc:byte
extern unk_97d64c:byte
public _ZN8CPickups8PassTimeEj
public loc_455210
public loc_455228
public loc_45522e
.text segment byte public use32 'CODE'
_ZN8CPickups8PassTimeEj:
mov edx, dword ptr [esp + 4]
mov eax, offset unk_9788cc
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_455210:
mov cl, byte ptr [eax + 010h]
test cl, cl
je short loc_45522e
cmp cl, 010h
je short loc_45522e
mov ecx, dword ptr [eax]
cmp ecx, edx
jbe short loc_455228
sub ecx, edx
mov dword ptr [eax], ecx
jmp short loc_45522e
loc_455228:
mov dword ptr [eax], 0
loc_45522e:
add eax, 020h
cmp eax, offset unk_97d64c
jl short loc_455210
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
