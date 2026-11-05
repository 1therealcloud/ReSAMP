.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c279a4:byte
extern unk_c279ac:byte
public _sub_6F10C0
public loc_6f10d0
public loc_6f10f5
public loc_6f1104
public loc_6f110b
.text segment byte public use32 'CODE'
_sub_6F10C0:
push esi
xor eax, eax
mov esi, 4
jmp short loc_6f10d0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6f10d0:
mov cx, word ptr [eax + unk_c279ac]
test cx, cx
jle short loc_6f10f5
cmp cx, 8
jge short loc_6f10f5
movsx edx, word ptr [eax + unk_c279a4]
movsx ecx, cx
dec edx
cmp ecx, edx
jg short loc_6f1104
mov ecx, edx
jmp short loc_6f1104
loc_6f10f5:
xor ecx, ecx
mov cx, word ptr [eax + unk_c279a4]
test cx, cx
jle short loc_6f110b
dec ecx
loc_6f1104:
mov word ptr [eax + unk_c279a4], cx
loc_6f110b:
mov word ptr [eax + unk_c279ac], 8
add eax, 2
dec esi
jne short loc_6f10d0
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
