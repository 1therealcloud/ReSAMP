.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97030:byte
extern unk_c97040:byte
extern unk_c97050:byte
public sub_7b79e0
public loc_7b7a10
public loc_7b7a17
public loc_7b7a3e
public loc_7b7a45
.text segment byte public use32 'CODE'
sub_7b79e0:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 020h
test byte ptr ds:[unk_c97050], 1
jne short loc_7b7a10
or dword ptr ds:[unk_c97050], 1
mov dword ptr [esp + 0Ch], 03F000000h
movss xmm2, dword ptr [esp + 0Ch]
db 0Fh,029h,015h ; movaps xmmword ptr [0xc97040], xmm2
dd offset unk_c97040
jmp short loc_7b7a17
loc_7b7a10:
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0xc97040]
dd offset unk_c97040
loc_7b7a17:
test byte ptr ds:[unk_c97050], 2
jne short loc_7b7a3e
or dword ptr ds:[unk_c97050], 2
mov dword ptr [esp + 0Ch], 040400000h
movss xmm1, dword ptr [esp + 0Ch]
db 0Fh,029h,0Dh ; movaps xmmword ptr [0xc97030], xmm1
dd offset unk_c97030
jmp short loc_7b7a45
loc_7b7a3e:
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0xc97030]
dd offset unk_c97030
loc_7b7a45:
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
mov eax, dword ptr [ebp + 8]
db 0Fh,029h,044h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm0
rsqrtss xmm3, xmm0
movss dword ptr [esp + 010h], xmm3
db 0Fh,028h,05Ch,024h,010h ; movaps xmm3, xmmword ptr [esp + 0x10]
mulss xmm0, xmm3
mulss xmm0, xmm3
subss xmm1, xmm0
mulss xmm2, xmm3
mulss xmm2, xmm1
db 0Fh,029h,010h ; movaps xmmword ptr [eax], xmm2
mov esp, ebp
pop ebp
ret 8
.text ends
end
