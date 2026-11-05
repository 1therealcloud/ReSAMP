.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e37d4:byte
public __cropzeros
public loc_826ae8
public loc_826aed
public loc_826af3
public loc_826afc
public loc_826b07
public loc_826b0d
public loc_826b0f
public loc_826b1a
public loc_826b24
.text segment byte public use32 'CODE'
__cropzeros:
mov eax, dword ptr [esp + 4]
push ebx
mov bl, byte ptr ds:[unk_8e37d4]
jmp short loc_826aed
loc_826ae8:
db 03Ah,0CBh ; cmp cl, bl
je short loc_826af3
inc eax
loc_826aed:
mov cl, byte ptr [eax]
test cl, cl
jne short loc_826ae8
loc_826af3:
mov cl, byte ptr [eax]
inc eax
test cl, cl
je short loc_826b24
jmp short loc_826b07
loc_826afc:
cmp cl, 065h
je short loc_826b0d
cmp cl, 045h
je short loc_826b0d
inc eax
loc_826b07:
mov cl, byte ptr [eax]
test cl, cl
jne short loc_826afc
loc_826b0d:
mov edx, eax
loc_826b0f:
dec eax
cmp byte ptr [eax], 030h
je short loc_826b0f
cmp byte ptr [eax], bl
jne short loc_826b1a
dec eax
loc_826b1a:
mov cl, byte ptr [edx]
inc eax
inc edx
test cl, cl
mov byte ptr [eax], cl
jne short loc_826b1a
loc_826b24:
pop ebx
ret
.text ends
end
