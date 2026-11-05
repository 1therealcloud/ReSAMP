.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4dfb60
public loc_4dfb70
.text segment byte public use32 'CODE'
sub_4dfb60:
push esi
push edi
or edi, 0FFFFFFFFh
lea eax, [ecx + 03Eh]
mov esi, 032h
xor edx, edx
nop
loc_4dfb70:
mov word ptr [eax - 2], di
mov word ptr [eax], di
mov word ptr [eax + 2], di
mov dword ptr [eax - 01Ah], edx
mov dword ptr [eax - 6], edx
add eax, 020h
dec esi
jne short loc_4dfb70
pop edi
mov word ptr [ecx + 0664h], dx
mov word ptr [ecx + 0666h], dx
mov word ptr [ecx + 0668h], dx
pop esi
ret
db 090h
.text ends
end
