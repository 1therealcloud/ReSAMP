.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c2ef0:near
extern unk_8827f0:byte
extern unk_882800:byte
extern unk_882810:byte
public sub_7b6f90
.text segment byte public use32 'CODE'
sub_7b6f90:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [esp + 0Ch], eax
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
call near ptr sub_7c2ef0
mov eax, offset unk_882810
db 0Fh,028h,08h ; movaps xmm1, xmmword ptr [eax]
mov eax, offset unk_882800
db 0Fh,028h,010h ; movaps xmm2, xmmword ptr [eax]
mov eax, offset unk_8827f0
db 0Fh,028h,018h ; movaps xmm3, xmmword ptr [eax]
mov eax, dword ptr [ebp + 8]
db 0Fh,011h,018h ; movups xmmword ptr [eax], xmm3
lea ecx, [eax + 010h]
movss dword ptr [ecx], xmm1
lea ecx, [eax + 014h]
movlps qword ptr [ecx], xmm0
lea ecx, [eax + 01Ch]
movlps qword ptr [ecx], xmm1
movaps xmm3, xmm0
lea ecx, [eax + 024h]
shufps xmm3, xmm0, 011h
xorps xmm3, xmm2
movlps qword ptr [ecx], xmm3
lea ecx, [eax + 02Ch]
movss dword ptr [ecx], xmm1
lea ecx, [eax + 030h]
db 0Fh,011h,09h ; movups xmmword ptr [ecx], xmm1
mov esp, ebp
pop ebp
ret 8
.text ends
end
