.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_882a40:byte
extern unk_882a50:byte
extern unk_882a60:byte
extern unk_882a70:byte
extern unk_882a80:byte
extern unk_882a90:byte
extern unk_882aa0:byte
extern unk_882ab0:byte
extern unk_882ac0:byte
extern unk_882ad0:byte
extern unk_882ae0:byte
extern unk_882af0:byte
extern unk_882b00:byte
extern unk_882b10:byte
extern unk_882b20:byte
extern unk_882b30:byte
extern unk_882b40:byte
extern unk_882b50:byte
extern unk_882b60:byte
extern unk_882b70:byte
extern unk_882b80:byte
extern unk_882b90:byte
extern unk_882ba0:byte
extern unk_882bb0:byte
extern unk_882bc0:byte
extern unk_882bd0:byte
extern unk_882be0:byte
extern unk_882bf0:byte
public sub_7c3267
public loc_7c3710
public loc_7c3720
.text segment byte public use32 'CODE'
sub_7c3267:
push ebp
mov ebp, esp
push ebx
push esi
push edi
push esi
push edi
push edx
mov esi, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 0Ch]
mov eax, esp
and esp, 0FFFFFFF0h
sub esp, 03F0h
mov dword ptr [esp], ebx
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 8], ebp
movss xmm2, dword ptr [edx]
movss xmm3, dword ptr [esi]
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x882a60]
dd offset unk_882a60
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882a60]
dd offset unk_882a60
andps xmm0, xmm2
andps xmm1, xmm3
db 0Fh,029h,044h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm0
db 0Fh,029h,04Ch,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm1
andnps xmm0, xmm2
andnps xmm1, xmm3
db 0Fh,029h,084h,024h,090h,01h,00h,00h ; movaps xmmword ptr [esp + 0x190], xmm0
db 0Fh,029h,08Ch,024h,0A0h,01h,00h,00h ; movaps xmmword ptr [esp + 0x1a0], xmm1
movaps xmm1, xmm0
movaps xmm2, xmm0
movaps xmm3, xmm0
mulss xmm0, dword ptr ds:[unk_882ab0]
mulss xmm1, dword ptr ds:[unk_882ac0]
mulss xmm2, dword ptr ds:[unk_882ad0]
mulss xmm3, dword ptr ds:[unk_882ae0]
db 0Fh,0C2h,084h,024h,0A0h,01h,00h,00h,06h ; cmpnleps xmm0, xmmword ptr [esp + 0x1a0]
db 0Fh,029h,044h,024h,030h ; movaps xmmword ptr [esp + 0x30], xmm0
db 0Fh,0C2h,08Ch,024h,0A0h,01h,00h,00h,06h ; cmpnleps xmm1, xmmword ptr [esp + 0x1a0]
andnps xmm0, xmm1
db 0Fh,029h,044h,024h,040h ; movaps xmmword ptr [esp + 0x40], xmm0
db 0Fh,028h,084h,024h,0A0h,01h,00h,00h ; movaps xmm0, xmmword ptr [esp + 0x1a0]
cmpnleps xmm0, xmm3
db 0Fh,029h,044h,024h,070h ; movaps xmmword ptr [esp + 0x70], xmm0
db 0Fh,0C2h,094h,024h,0A0h,01h,00h,00h,06h ; cmpnleps xmm2, xmmword ptr [esp + 0x1a0]
andnps xmm1, xmm2
db 0Fh,029h,04Ch,024h,050h ; movaps xmmword ptr [esp + 0x50], xmm1
db 0Fh,0C2h,09Ch,024h,0A0h,01h,00h,00h,06h ; cmpnleps xmm3, xmmword ptr [esp + 0x1a0]
andnps xmm2, xmm3
db 0Fh,029h,054h,024h,060h ; movaps xmmword ptr [esp + 0x60], xmm2
db 0Fh,028h,084h,024h,0A0h,01h,00h,00h ; movaps xmm0, xmmword ptr [esp + 0x1a0]
db 0Fh,054h,044h,024h,030h ; andps xmm0, xmmword ptr [esp + 0x30]
db 0Fh,028h,094h,024h,090h,01h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x190]
db 0Fh,028h,08Ch,024h,0A0h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x1a0]
mulss xmm2, dword ptr ds:[unk_882af0]
subss xmm1, xmm2
db 0Fh,054h,04Ch,024h,040h ; andps xmm1, xmmword ptr [esp + 0x40]
orps xmm0, xmm1
db 0Fh,028h,094h,024h,090h,01h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x190]
db 0Fh,028h,08Ch,024h,0A0h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x1a0]
mulss xmm2, dword ptr ds:[unk_882b00]
subss xmm1, xmm2
db 0Fh,054h,04Ch,024h,050h ; andps xmm1, xmmword ptr [esp + 0x50]
orps xmm0, xmm1
db 0Fh,028h,094h,024h,090h,01h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x190]
db 0Fh,028h,08Ch,024h,0A0h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x1a0]
mulss xmm2, dword ptr ds:[unk_882b10]
subss xmm1, xmm2
db 0Fh,054h,04Ch,024h,060h ; andps xmm1, xmmword ptr [esp + 0x60]
orps xmm0, xmm1
db 0Fh,028h,08Ch,024h,090h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x190]
db 0Fh,057h,0Dh ; xorps xmm1, xmmword ptr [0x882a60]
dd offset unk_882a60
db 0Fh,054h,04Ch,024h,070h ; andps xmm1, xmmword ptr [esp + 0x70]
orps xmm0, xmm1
db 0Fh,029h,084h,024h,070h,01h,00h,00h ; movaps xmmword ptr [esp + 0x170], xmm0
db 0Fh,028h,084h,024h,090h,01h,00h,00h ; movaps xmm0, xmmword ptr [esp + 0x190]
db 0Fh,054h,044h,024h,030h ; andps xmm0, xmmword ptr [esp + 0x30]
db 0Fh,028h,094h,024h,0A0h,01h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x1a0]
db 0Fh,028h,08Ch,024h,090h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x190]
mulss xmm2, dword ptr ds:[unk_882af0]
addss xmm1, xmm2
db 0Fh,054h,04Ch,024h,040h ; andps xmm1, xmmword ptr [esp + 0x40]
orps xmm0, xmm1
db 0Fh,028h,094h,024h,0A0h,01h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x1a0]
db 0Fh,028h,08Ch,024h,090h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x190]
mulss xmm2, dword ptr ds:[unk_882b00]
addss xmm1, xmm2
db 0Fh,054h,04Ch,024h,050h ; andps xmm1, xmmword ptr [esp + 0x50]
orps xmm0, xmm1
db 0Fh,028h,094h,024h,0A0h,01h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x1a0]
db 0Fh,028h,08Ch,024h,090h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x190]
mulss xmm2, dword ptr ds:[unk_882b10]
addss xmm1, xmm2
db 0Fh,054h,04Ch,024h,060h ; andps xmm1, xmmword ptr [esp + 0x60]
orps xmm0, xmm1
db 0Fh,028h,08Ch,024h,0A0h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x1a0]
db 0Fh,054h,04Ch,024h,070h ; andps xmm1, xmmword ptr [esp + 0x70]
orps xmm1, xmm0
db 0Fh,029h,08Ch,024h,080h,01h,00h,00h ; movaps xmmword ptr [esp + 0x180], xmm1
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x882b30]
dd offset unk_882b30
db 0Fh,054h,044h,024h,040h ; andps xmm0, xmmword ptr [esp + 0x40]
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882b50]
dd offset unk_882b50
db 0Fh,054h,04Ch,024h,050h ; andps xmm1, xmmword ptr [esp + 0x50]
orps xmm0, xmm1
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882b70]
dd offset unk_882b70
db 0Fh,054h,04Ch,024h,060h ; andps xmm1, xmmword ptr [esp + 0x60]
orps xmm0, xmm1
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882b90]
dd offset unk_882b90
db 0Fh,054h,04Ch,024h,070h ; andps xmm1, xmmword ptr [esp + 0x70]
orps xmm0, xmm1
db 0Fh,029h,084h,024h,0A0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xa0], xmm0
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x882b20]
dd offset unk_882b20
db 0Fh,054h,054h,024h,040h ; andps xmm2, xmmword ptr [esp + 0x40]
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x882b40]
dd offset unk_882b40
db 0Fh,054h,05Ch,024h,050h ; andps xmm3, xmmword ptr [esp + 0x50]
orps xmm2, xmm3
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x882b60]
dd offset unk_882b60
db 0Fh,054h,05Ch,024h,060h ; andps xmm3, xmmword ptr [esp + 0x60]
orps xmm2, xmm3
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x882b80]
dd offset unk_882b80
db 0Fh,054h,05Ch,024h,070h ; andps xmm3, xmmword ptr [esp + 0x70]
orps xmm2, xmm3
db 0Fh,029h,094h,024h,0B0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xb0], xmm2
db 0Fh,028h,084h,024h,070h,01h,00h,00h ; movaps xmm0, xmmword ptr [esp + 0x170]
cvtps2pd xmm0, xmm0
db 066h,0Fh,029h,084h,024h,0C0h,00h,00h,00h ; movapd xmmword ptr [esp + 0xc0], xmm0
db 0Fh,028h,094h,024h,080h,01h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x180]
cvtps2pd xmm2, xmm2
db 066h,0Fh,029h,094h,024h,0E0h,00h,00h,00h ; movapd xmmword ptr [esp + 0xe0], xmm2
db 0Fh,028h,084h,024h,080h,01h,00h,00h ; movaps xmm0, xmmword ptr [esp + 0x180]
rcpss xmm0, xmm0
cvtps2pd xmm0, xmm0
db 066h,0Fh,029h,084h,024h,010h,01h,00h,00h ; movapd xmmword ptr [esp + 0x110], xmm0
db 066h,0Fh,059h,084h,024h,0E0h,00h,00h,00h ; mulpd xmm0, xmmword ptr [esp + 0xe0]
db 066h,0Fh,029h,084h,024h,030h,01h,00h,00h ; movapd xmmword ptr [esp + 0x130], xmm0
mulpd xmm0, xmm0
db 066h,0Fh,028h,015h ; movapd xmm2, xmmword ptr [0x882bf0]
dd offset unk_882bf0
db 066h,0Fh,05Ch,094h,024h,030h,01h,00h,00h ; subpd xmm2, xmmword ptr [esp + 0x130]
db 066h,0Fh,029h,094h,024h,050h,01h,00h,00h ; movapd xmmword ptr [esp + 0x150], xmm2
db 066h,0Fh,05Ch,094h,024h,030h,01h,00h,00h ; subpd xmm2, xmmword ptr [esp + 0x130]
addpd xmm0, xmm2
db 066h,0Fh,059h,084h,024h,050h,01h,00h,00h ; mulpd xmm0, xmmword ptr [esp + 0x150]
db 066h,0Fh,059h,084h,024h,010h,01h,00h,00h ; mulpd xmm0, xmmword ptr [esp + 0x110]
db 066h,0Fh,059h,084h,024h,0C0h,00h,00h,00h ; mulpd xmm0, xmmword ptr [esp + 0xc0]
db 066h,0Fh,029h,084h,024h,0B0h,01h,00h,00h ; movapd xmmword ptr [esp + 0x1b0], xmm0
db 066h,0Fh,054h,05h ; andpd xmm0, xmmword ptr [0x882a90]
dd offset unk_882a90
cvtpd2ps xmm2, xmm0
db 0Fh,029h,094h,024h,0D0h,01h,00h,00h ; movaps xmmword ptr [esp + 0x1d0], xmm2
db 066h,0Fh,028h,094h,024h,0B0h,01h,00h,00h ; movapd xmm2, xmmword ptr [esp + 0x1b0]
subpd xmm2, xmm0
cvtpd2ps xmm0, xmm2
db 0Fh,029h,084h,024h,00h,01h,00h,00h ; movaps xmmword ptr [esp + 0x100], xmm0
movss xmm0, dword ptr [edx]
movss xmm1, dword ptr [edx]
movss xmm2, dword ptr [esi]
movss xmm3, dword ptr [esi]
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x882a40]
dd offset unk_882a40
db 0Fh,054h,0Dh ; andps xmm1, xmmword ptr [0x882a40]
dd offset unk_882a40
db 0Fh,054h,015h ; andps xmm2, xmmword ptr [0x882a40]
dd offset unk_882a40
db 0Fh,054h,01Dh ; andps xmm3, xmmword ptr [0x882a40]
dd offset unk_882a40
db 0Fh,0C2h,05h ; cmpnltps xmm0, xmmword ptr [0x882a70]
dd offset unk_882a70
db 05h
db 0Fh,0C2h,0Dh ; cmpltps xmm1, xmmword ptr [0x882a80]
dd offset unk_882a80
db 01h
db 0Fh,0C2h,015h ; cmpnltps xmm2, xmmword ptr [0x882a70]
dd offset unk_882a70
db 05h
db 0Fh,0C2h,01Dh ; cmpltps xmm3, xmmword ptr [0x882a80]
dd offset unk_882a80
db 01h
andps xmm0, xmm1
andps xmm2, xmm3
andps xmm0, xmm2
movmskps eax, xmm0
test eax, 1
je near ptr loc_7c3710
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882a50]
dd offset unk_882a50
db 0Fh,028h,044h,024h,010h ; movaps xmm0, xmmword ptr [esp + 0x10]
psrad xmm0, 01Fh
andps xmm1, xmm0
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x882ba0]
dd offset unk_882ba0
db 0Fh,029h,08Ch,024h,080h,00h,00h,00h ; movaps xmmword ptr [esp + 0x80], xmm1
db 0Fh,029h,084h,024h,090h,00h,00h,00h ; movaps xmmword ptr [esp + 0x90], xmm0
db 0Fh,028h,08Ch,024h,0D0h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x1d0]
db 0Fh,059h,08Ch,024h,0D0h,01h,00h,00h ; mulps xmm1, xmmword ptr [esp + 0x1d0]
movaps xmm0, xmm1
mulps xmm1, xmm1
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x882bb0]
dd offset unk_882bb0
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x882bc0]
dd offset unk_882bc0
mulps xmm2, xmm1
mulps xmm3, xmm1
db 0Fh,058h,015h ; addps xmm2, xmmword ptr [0x882bd0]
dd offset unk_882bd0
db 0Fh,058h,01Dh ; addps xmm3, xmmword ptr [0x882be0]
dd offset unk_882be0
mulps xmm2, xmm1
mulps xmm3, xmm0
addps xmm2, xmm3
db 0Fh,059h,094h,024h,0D0h,01h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0x1d0]
db 0Fh,028h,08Ch,024h,0D0h,01h,00h,00h ; movaps xmm1, xmmword ptr [esp + 0x1d0]
db 0Fh,028h,084h,024h,0D0h,01h,00h,00h ; movaps xmm0, xmmword ptr [esp + 0x1d0]
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x882aa0]
dd offset unk_882aa0
db 0Fh,029h,084h,024h,0D0h,01h,00h,00h ; movaps xmmword ptr [esp + 0x1d0], xmm0
subps xmm1, xmm0
db 0Fh,029h,08Ch,024h,0E0h,01h,00h,00h ; movaps xmmword ptr [esp + 0x1e0], xmm1
db 0Fh,028h,04Ch,024h,010h ; movaps xmm1, xmmword ptr [esp + 0x10]
db 0Fh,057h,08Ch,024h,090h,00h,00h,00h ; xorps xmm1, xmmword ptr [esp + 0x90]
db 0Fh,028h,084h,024h,00h,01h,00h,00h ; movaps xmm0, xmmword ptr [esp + 0x100]
db 0Fh,058h,084h,024h,0A0h,00h,00h,00h ; addps xmm0, xmmword ptr [esp + 0xa0]
addps xmm0, xmm1
db 0Fh,058h,084h,024h,0E0h,01h,00h,00h ; addps xmm0, xmmword ptr [esp + 0x1e0]
addps xmm2, xmm0
db 0Fh,058h,094h,024h,0D0h,01h,00h,00h ; addps xmm2, xmmword ptr [esp + 0x1d0]
db 0Fh,058h,094h,024h,0B0h,00h,00h,00h ; addps xmm2, xmmword ptr [esp + 0xb0]
db 0Fh,056h,054h,024h,010h ; orps xmm2, xmmword ptr [esp + 0x10]
db 0Fh,058h,094h,024h,080h,00h,00h,00h ; addps xmm2, xmmword ptr [esp + 0x80]
db 0Fh,056h,054h,024h,020h ; orps xmm2, xmmword ptr [esp + 0x20]
movss xmm0, xmm2
jmp short loc_7c3720
loc_7c3710:
fld dword ptr [esi]
fld dword ptr [edx]
fpatan
fstp dword ptr [esp + 010h]
movss xmm0, dword ptr [esp + 010h]
loc_7c3720:
mov ebx, dword ptr [esp]
mov ebp, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
mov esp, eax
pop edx
pop edi
pop esi
pop edi
pop esi
pop ebx
pop ebp
ret 8
.text ends
end
