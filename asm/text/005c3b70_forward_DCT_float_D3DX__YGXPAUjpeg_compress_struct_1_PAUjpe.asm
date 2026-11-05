.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_86b348:byte
public ?forward_DCT_float@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAEPAY0EA@FIII@Z
public loc_5c3c10
public loc_5c4260
public loc_5c4370
.text segment byte public use32 'CODE'
?forward_DCT_float@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAEPAY0EA@FIII@Z:
sub esp, 0128h
mov eax, dword ptr [esp + 012Ch]
mov eax, dword ptr [eax + 0158h]
mov ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [esp + 0130h]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [edx + 010h]
mov edx, dword ptr [esp + 0144h]
test edx, edx
mov eax, dword ptr [eax + ecx*4 + 020h]
jbe near ptr loc_5c4370
lea ecx, [eax + 8]
mov dword ptr [esp + 01Ch], ecx
lea ecx, [esp + 028h]
sub ecx, eax
mov dword ptr [esp + 014h], ecx
lea ecx, [esp + 02Ch]
sub ecx, eax
mov dword ptr [esp + 8], ecx
lea ecx, [esp + 030h]
sub ecx, eax
mov dword ptr [esp + 0Ch], ecx
lea ecx, [esp + 034h]
sub ecx, eax
mov dword ptr [esp + 010h], ecx
push ebx
mov ebx, dword ptr [esp + 0144h]
lea ecx, [esp + 03Ch]
sub ecx, eax
push ebp
mov dword ptr [esp + 020h], ecx
push esi
push edi
mov edi, dword ptr [esp + 0148h]
lea ecx, [esp + 04Ch]
sub ecx, eax
mov dword ptr [esp + 030h], ecx
add edi, 4
mov dword ptr [esp + 014h], edx
jmp short loc_5c3c10
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5c3c10:
mov ecx, dword ptr [esp + 0144h]
mov edx, dword ptr [esp + 014Ch]
mov eax, dword ptr [ecx + edx*4]
movzx esi, byte ptr [eax + ebx*1]
sub esi, 080h
add eax, ebx
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 038h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 03Ch]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 040h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 044h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 048h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 04Ch]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 050h]
movzx eax, byte ptr [eax + 1]
sub eax, 080h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + edx*4 + 4]
add eax, ebx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 054h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 058h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 05Ch]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 060h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 064h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 068h]
movzx esi, byte ptr [eax + 1]
sub esi, 080h
inc eax
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 06Ch]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 070h]
movzx eax, byte ptr [eax + 1]
sub eax, 080h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + edx*4 + 8]
add eax, ebx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 074h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 078h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 07Ch]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 080h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 084h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 088h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 08Ch]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 090h]
movzx eax, byte ptr [eax + 1]
sub eax, 080h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + edx*4 + 0Ch]
add eax, ebx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 094h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 098h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 09Ch]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
inc eax
fstp dword ptr [esp + 0A0h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0A4h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0A8h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0ACh]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0B0h]
movzx eax, byte ptr [eax + 1]
sub eax, 080h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + edx*4 + 010h]
add eax, ebx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0B4h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0B8h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0BCh]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0C0h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0C4h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0C8h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0CCh]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0D0h]
movzx eax, byte ptr [eax + 1]
sub eax, 080h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + edx*4 + 014h]
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0D4h]
movzx esi, byte ptr [eax + ebx*1]
sub esi, 080h
mov dword ptr [esp + 010h], esi
add eax, ebx
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0D8h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0DCh]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0E0h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0E4h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0E8h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0ECh]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0F0h]
movzx eax, byte ptr [eax + 1]
sub eax, 080h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + edx*4 + 018h]
add eax, ebx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0F4h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0F8h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0FCh]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0100h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0104h]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0108h]
movzx esi, byte ptr [eax]
sub esi, 080h
inc eax
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 010Ch]
movzx esi, byte ptr [eax]
sub esi, 080h
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0110h]
movzx eax, byte ptr [eax + 1]
sub eax, 080h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + edx*4 + 01Ch]
add eax, ebx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0114h]
movzx ecx, byte ptr [eax]
sub ecx, 080h
mov dword ptr [esp + 010h], ecx
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0118h]
movzx edx, byte ptr [eax]
sub edx, 080h
mov dword ptr [esp + 010h], edx
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 011Ch]
movzx ecx, byte ptr [eax]
sub ecx, 080h
mov dword ptr [esp + 010h], ecx
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0120h]
movzx edx, byte ptr [eax]
sub edx, 080h
mov dword ptr [esp + 010h], edx
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0124h]
movzx ecx, byte ptr [eax]
sub ecx, 080h
mov dword ptr [esp + 010h], ecx
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0128h]
movzx edx, byte ptr [eax]
sub edx, 080h
mov dword ptr [esp + 010h], edx
inc eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 012Ch]
movzx ecx, byte ptr [eax]
sub ecx, 080h
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0130h]
movzx edx, byte ptr [eax + 1]
sub edx, 080h
mov dword ptr [esp + 010h], edx
lea eax, [esp + 038h]
push eax
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 0138h]
call dword ptr [esp + 038h]
mov esi, dword ptr [esp + 030h]
add esp, 4
xor ebp, ebp
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c4260:
fld dword ptr [esp + ebp*4 + 038h]
fmul dword ptr [esi - 8]
fadd dword ptr ds:[unk_86b348]
call near ptr __ftol2
fld dword ptr [esp + ebp*4 + 03Ch]
sub eax, 04000h
mov word ptr [edi - 4], ax
fmul dword ptr [esi - 4]
fadd dword ptr ds:[unk_86b348]
call near ptr __ftol2
mov ecx, dword ptr [esp + 024h]
fld dword ptr [ecx + esi*1]
sub eax, 04000h
mov word ptr [edi - 2], ax
fmul dword ptr [esi]
fadd dword ptr ds:[unk_86b348]
call near ptr __ftol2
mov edx, dword ptr [esp + 018h]
fld dword ptr [edx + esi*1]
sub eax, 04000h
mov word ptr [edi], ax
fmul dword ptr [esi + 4]
fadd dword ptr ds:[unk_86b348]
call near ptr __ftol2
sub eax, 04000h
mov word ptr [edi + 2], ax
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [eax + esi*1]
fmul dword ptr [esi + 8]
fadd dword ptr ds:[unk_86b348]
call near ptr __ftol2
mov ecx, dword ptr [esp + 020h]
fld dword ptr [ecx + esi*1]
sub eax, 04000h
mov word ptr [edi + 4], ax
fmul dword ptr [esi + 0Ch]
fadd dword ptr ds:[unk_86b348]
call near ptr __ftol2
mov edx, dword ptr [esp + 028h]
fld dword ptr [edx + esi*1]
sub eax, 04000h
mov word ptr [edi + 6], ax
fmul dword ptr [esi + 010h]
fadd dword ptr ds:[unk_86b348]
call near ptr __ftol2
sub eax, 04000h
mov word ptr [edi + 8], ax
mov eax, dword ptr [esp + 030h]
fld dword ptr [eax + esi*1]
fmul dword ptr [esi + 014h]
fadd dword ptr ds:[unk_86b348]
call near ptr __ftol2
add ebp, 8
add edi, 010h
add esi, 020h
sub eax, 04000h
cmp ebp, 040h
mov word ptr [edi - 6], ax
jl near ptr loc_5c4260
mov eax, dword ptr [esp + 014h]
add ebx, 8
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_5c3c10
pop edi
pop esi
pop ebp
pop ebx
loc_5c4370:
add esp, 0128h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
