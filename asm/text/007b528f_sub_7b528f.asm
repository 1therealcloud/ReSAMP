.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b528f
.text segment byte public use32 'CODE'
sub_7b528f:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov eax, ecx
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
mov edx, dword ptr [ecx + 010h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,040h,040h ; movaps xmmword ptr [eax + 0x40], xmm0
mov edx, dword ptr [ecx + 020h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,080h,080h,00h,00h,00h ; movaps xmmword ptr [eax + 0x80], xmm0
mov edx, dword ptr [ecx + 030h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,080h,0C0h,00h,00h,00h ; movaps xmmword ptr [eax + 0xc0], xmm0
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,040h,010h ; movaps xmmword ptr [eax + 0x10], xmm0
mov edx, dword ptr [ecx + 014h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,040h,050h ; movaps xmmword ptr [eax + 0x50], xmm0
mov edx, dword ptr [ecx + 024h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,080h,090h,00h,00h,00h ; movaps xmmword ptr [eax + 0x90], xmm0
mov edx, dword ptr [ecx + 034h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,080h,0D0h,00h,00h,00h ; movaps xmmword ptr [eax + 0xd0], xmm0
mov edx, dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,040h,020h ; movaps xmmword ptr [eax + 0x20], xmm0
mov edx, dword ptr [ecx + 018h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,040h,060h ; movaps xmmword ptr [eax + 0x60], xmm0
mov edx, dword ptr [ecx + 028h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,080h,0A0h,00h,00h,00h ; movaps xmmword ptr [eax + 0xa0], xmm0
mov edx, dword ptr [ecx + 038h]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,080h,0E0h,00h,00h,00h ; movaps xmmword ptr [eax + 0xe0], xmm0
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,040h,030h ; movaps xmmword ptr [eax + 0x30], xmm0
mov edx, dword ptr [ecx + 01Ch]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,040h,070h ; movaps xmmword ptr [eax + 0x70], xmm0
mov edx, dword ptr [ecx + 02Ch]
mov dword ptr [esp + 0Ch], edx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,080h,0B0h,00h,00h,00h ; movaps xmmword ptr [eax + 0xb0], xmm0
mov ecx, dword ptr [ecx + 03Ch]
mov dword ptr [esp + 0Ch], ecx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,080h,0F0h,00h,00h,00h ; movaps xmmword ptr [eax + 0xf0], xmm0
mov esp, ebp
pop ebp
ret 4
.text ends
end
