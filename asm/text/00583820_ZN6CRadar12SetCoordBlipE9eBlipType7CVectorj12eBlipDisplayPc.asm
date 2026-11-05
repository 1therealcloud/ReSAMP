.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar13ms_RadarTraceE:byte
extern unk_ba86f4:byte
extern unk_ba86f8:byte
extern unk_ba8704:byte
extern unk_ba8708:byte
extern unk_ba870c:byte
extern unk_ba8710:byte
extern unk_ba8714:byte
extern unk_ba8715:byte
extern unk_ba8716:byte
extern unk_ba873d:byte
public _ZN6CRadar12SetCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc
public loc_583833
public loc_583858
public loc_5838fa
public loc_58390d
.text segment byte public use32 'CODE'
_ZN6CRadar12SetCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc:
mov al, byte ptr ds:[unk_ba8715]
push ebx
push esi
mov cl, 2
xor edx, edx
xor esi, esi
db 084h,0C1h ; test cl, al
je short loc_583858
xor eax, eax
loc_583833:
cmp eax, 01B58h
jae near ptr loc_58390d
mov bl, byte ptr [eax + unk_ba873d]
add eax, 028h
inc esi
db 084h,0D9h ; test cl, bl
jne short loc_583833
cmp esi, 0AFh
jae near ptr loc_58390d
loc_583858:
push edi
mov edi, dword ptr [esp + 014h]
lea eax, [esi + esi*4]
shl eax, 3
mov bl, byte ptr [eax + unk_ba8716]
lea ecx, [eax + unk_ba86f8]
mov dword ptr [ecx], edi
mov edi, dword ptr [esp + 018h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], edi
mov cl, byte ptr [esp + 010h]
and cl, 0Fh
shl cl, 2
and bl, 0C0h
or cl, bl
mov bl, byte ptr [esp + 024h]
and bl, 3
or cl, bl
mov byte ptr [eax + unk_ba8716], cl
xor ecx, ecx
mov cx, word ptr [eax + unk_ba8704]
db 066h,081h,0F9h,0FEh,0FFh ; cmp cx, 0xfffe
mov edi, 1
mov dword ptr [eax + _ZN6CRadar13ms_RadarTraceE], 8
mov dword ptr [eax + unk_ba8708], 03F800000h
mov dword ptr [eax + unk_ba86f4], edx
mov word ptr [eax + unk_ba870c], di
mov byte ptr [eax + unk_ba8714], dl
mov byte ptr [eax + unk_ba8715], 3
mov dword ptr [eax + unk_ba8710], edx
jae short loc_5838fa
inc ecx
mov word ptr [eax + unk_ba8704], cx
movzx eax, cx
shl eax, 010h
pop edi
or eax, esi
pop esi
pop ebx
ret
loc_5838fa:
mov word ptr [eax + unk_ba8704], di
movzx eax, di
shl eax, 010h
pop edi
or eax, esi
pop esi
pop ebx
ret
loc_58390d:
pop esi
or eax, 0FFFFFFFFh
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
