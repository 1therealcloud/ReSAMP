.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern nullsub_141:near
extern unk_c1a4dc:byte
public sub_853280
.text segment byte public use32 'CODE'
sub_853280:
push edi
xor eax, eax
mov ecx, 01Eh
mov edi, offset unk_c1a4dc
push offset nullsub_141
rep stosd
call near ptr _atexit
add esp, 4
pop edi
ret
db 090h,090h
.text ends
end
