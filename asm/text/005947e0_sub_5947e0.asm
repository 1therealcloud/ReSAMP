.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5947e0
public loc_594800
.text segment byte public use32 'CODE'
sub_5947e0:
mov edx, ecx
push ebx
push edi
xor eax, eax
lea edi, [edx + 010h]
mov ecx, 8
rep stosd
lea eax, [edx + 078h]
mov ecx, 010h
xor ebx, ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_594800:
mov dword ptr [eax - 040h], ebx
mov dword ptr [eax], ebx
add eax, 4
dec ecx
jne short loc_594800
mov eax, dword ptr [esp + 0Ch]
mov cl, byte ptr [esp + 010h]
pop edi
mov byte ptr [edx + 0Fh], bl
mov byte ptr [edx + 0B8h], bl
mov byte ptr [edx + 0B9h], bl
mov byte ptr [edx + 034h], bl
mov byte ptr [edx + 035h], bl
mov byte ptr [edx + 0BAh], bl
mov dword ptr [edx + 8], eax
mov byte ptr [edx + 0Dh], cl
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
