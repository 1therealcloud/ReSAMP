.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern sub_6184b0:near
public sub_6186d0
public loc_6186e2
public loc_6186ec
public loc_6186f5
public loc_618705
public loc_61872c
public loc_61873a
public loc_618741
.text segment byte public use32 'CODE'
sub_6186d0:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
push edi
mov ebp, ecx
xor edi, edi
loc_6186e2:
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jae short loc_6186ec
inc ax
jmp short loc_6186f5
loc_6186ec:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov ax, 1
loc_6186f5:
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], ax
mov esi, dword ptr [ebp + 0B00h]
test esi, esi
je short loc_618741
loc_618705:
movzx ecx, byte ptr [esi + 055h]
cmp edi, ecx
jne short loc_61873a
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_61872c
cmp word ptr [ecx + 02Ch], ax
je short loc_61872c
call near ptr _ZN7CEntity13UpdateRpHAnimEv
mov edx, dword ptr [esi + 8]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
mov word ptr [edx + 02Ch], ax
loc_61872c:
push ebx
mov ecx, esi
call near ptr sub_6184b0
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_61873a:
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_618705
loc_618741:
inc edi
cmp edi, 4
jl short loc_6186e2
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h
.text ends
end
