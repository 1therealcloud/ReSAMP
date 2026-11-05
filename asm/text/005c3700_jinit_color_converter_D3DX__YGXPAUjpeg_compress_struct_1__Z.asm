.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?bgr_gray_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:near
extern ?bgr_ycc_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:near
extern ?cmyk_ycck_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:near
extern ?grayscale_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:near
extern ?null_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:near
extern ?null_method@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?rgb_ycc_start@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?jinit_color_converter@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c3736
public loc_5c374c
public loc_5c3753
public loc_5c3769
public loc_5c377e
public loc_5c3784
public loc_5c3792
public loc_5c3795
public loc_5c37aa
public loc_5c37c1
public loc_5c37df
public loc_5c37e4
public loc_5c37ef
public loc_5c3804
public loc_5c3824
public loc_5c383b
public loc_5c3854
public loc_5c3872
public loc_5c3888
public loc_5c38a2
public loc_5c38b8
public loc_5c38d0
public loc_5c38d5
public loc_5c38ea
public loc_5c38f7
public loc_5c3908
public loc_5c3914
public loc_5c3928
.text segment byte public use32 'CODE'
?jinit_color_converter@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 4]
push edi
push 0Ch
push 1
push esi
call dword ptr [eax]
mov edi, eax
mov dword ptr [esi + 0150h], edi
mov dword ptr [edi], offset ?null_method@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov eax, dword ptr [esi + 028h]
add esp, 0Ch
dec eax
mov ebx, 4
cmp eax, ebx
db 077h,04Fh ; ja 0x5c377e
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5c3914]
dd offset loc_5c3914
loc_5c3736:
cmp dword ptr [esi + 024h], 1
je short loc_5c3795
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 9
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
jmp short loc_5c3792
loc_5c374c:
cmp dword ptr [esi + 024h], ebx
je short loc_5c3795
jmp short loc_5c3784
loc_5c3753:
cmp dword ptr [esi + 024h], 3
je short loc_5c3795
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 9
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
jmp short loc_5c3792
loc_5c3769:
cmp dword ptr [esi + 024h], ebx
je short loc_5c3795
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 9
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
jmp short loc_5c3792
loc_5c377e:
cmp dword ptr [esi + 024h], 1
jge short loc_5c3795
loc_5c3784:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 9
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
loc_5c3792:
add esp, 4
loc_5c3795:
mov eax, dword ptr [esi + 040h]
lea ecx, [eax - 1]
cmp ecx, ebx
db 0Fh,087h,047h,01h,00h,00h ; ja 0x5c38ea
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5c3928]
dd offset loc_5c3928
loc_5c37aa:
cmp dword ptr [esi + 03Ch], 1
je short loc_5c37c1
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 0Ah
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c37c1:
mov eax, dword ptr [esi + 028h]
cmp eax, 1
je short loc_5c37e4
cmp eax, 2
jne short loc_5c37df
mov dword ptr [edi], offset ?rgb_ycc_start@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [edi + 4], offset ?bgr_gray_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
pop edi
pop esi
pop ebx
ret
loc_5c37df:
cmp eax, 3
jne short loc_5c37ef
loc_5c37e4:
mov dword ptr [edi + 4], offset ?grayscale_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
pop edi
pop esi
pop ebx
ret
loc_5c37ef:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 01Bh
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
pop edi
pop esi
pop ebx
ret
loc_5c3804:
cmp dword ptr [esi + 03Ch], 3
je near ptr loc_5c38d5
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 0Ah
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
jmp near ptr loc_5c38d5
loc_5c3824:
cmp dword ptr [esi + 03Ch], 3
je short loc_5c383b
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 0Ah
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5c383b:
mov eax, dword ptr [esi + 028h]
cmp eax, 2
jne short loc_5c3854
mov dword ptr [edi], offset ?rgb_ycc_start@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [edi + 4], offset ?bgr_ycc_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
pop edi
pop esi
pop ebx
ret
loc_5c3854:
cmp eax, 3
je near ptr loc_5c3908
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 01Bh
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
pop edi
pop esi
pop ebx
ret
loc_5c3872:
cmp dword ptr [esi + 03Ch], ebx
je short loc_5c3888
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 0Ah
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c3888:
cmp dword ptr [esi + 028h], ebx
je short loc_5c3908
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 01Bh
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
pop edi
pop esi
pop ebx
ret
loc_5c38a2:
cmp dword ptr [esi + 03Ch], ebx
je short loc_5c38b8
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 0Ah
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c38b8:
mov eax, dword ptr [esi + 028h]
cmp eax, ebx
jne short loc_5c38d0
mov dword ptr [edi], offset ?rgb_ycc_start@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [edi + 4], offset ?cmyk_ycck_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
pop edi
pop esi
pop ebx
ret
loc_5c38d0:
cmp eax, 5
je short loc_5c3908
loc_5c38d5:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 01Bh
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
pop edi
pop esi
pop ebx
ret
loc_5c38ea:
cmp eax, dword ptr [esi + 028h]
jne short loc_5c38f7
mov ecx, dword ptr [esi + 03Ch]
cmp ecx, dword ptr [esi + 024h]
je short loc_5c3908
loc_5c38f7:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 01Bh
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c3908:
mov dword ptr [edi + 4], offset ?null_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
pop edi
pop esi
pop ebx
ret
nop
loc_5c3914:
dd offset loc_5c3736
dd offset loc_5c374c
dd offset loc_5c3753
dd offset loc_5c3769
dd offset loc_5c3769
loc_5c3928:
dd offset loc_5c37aa
dd offset loc_5c3804
dd offset loc_5c3824
dd offset loc_5c3872
dd offset loc_5c38a2
nop
nop
nop
nop
.text ends
end
