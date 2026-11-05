.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ba940
public loc_7ba97a
public loc_7ba9c0
.text segment byte public use32 'CODE'
sub_7ba940:
sub esp, 0Ch
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], edi
mov dword ptr [esp], ebx
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 020h]
cmp ecx, 0
jle short loc_7ba9c0
mov esi, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 014h]
db 0Fh,010h,022h ; movups xmm4, xmmword ptr [edx]
db 0Fh,010h,06Ah,010h ; movups xmm5, xmmword ptr [edx + 0x10]
db 0Fh,010h,072h,020h ; movups xmm6, xmmword ptr [edx + 0x20]
db 0Fh,010h,07Ah,030h ; movups xmm7, xmmword ptr [edx + 0x30]
loc_7ba97a:
movss xmm0, dword ptr [ebx]
shufps xmm0, xmm0, 0
movss xmm1, dword ptr [ebx + 4]
shufps xmm1, xmm1, 0
movss xmm2, dword ptr [ebx + 8]
shufps xmm2, xmm2, 0
movss xmm3, dword ptr [ebx + 0Ch]
shufps xmm3, xmm3, 0
lea ebx, [esi + ebx*1]
mulps xmm0, xmm4
mulps xmm1, xmm5
mulps xmm2, xmm6
mulps xmm3, xmm7
addps xmm0, xmm1
addps xmm2, xmm3
addps xmm0, xmm2
db 0Fh,011h,00h ; movups xmmword ptr [eax], xmm0
lea eax, [edi + eax*1]
sub ecx, 1
jg short loc_7ba97a
loc_7ba9c0:
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [esp]
mov esi, dword ptr [esp + 4]
mov edi, dword ptr [esp + 8]
add esp, 0Ch
ret 018h
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
