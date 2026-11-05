.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStreaming__ms_memoryUsed:byte
extern _ZN10CStreaming20RemoveLeastUsedModelEj:near
extern _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi:near
extern _ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern fZero:byte
extern sub_40d2f0:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_b7d0bc:byte
extern unk_b992c0:byte
public _ZN10CStreaming27DeleteRwObjectsBehindCameraEi
public loc_40d7e2
public loc_40d7e7
public loc_40d820
public loc_40d825
public loc_40d8a3
public loc_40d8e1
public loc_40d8f0
public loc_40d901
public loc_40d909
public loc_40d91d
public loc_40d929
public loc_40d940
public loc_40d960
public loc_40d96c
public loc_40d982
public loc_40d9b0
public loc_40d9bc
public loc_40da16
public loc_40da2c
public loc_40da5f
public loc_40da69
public loc_40da78
public loc_40da91
public loc_40daa9
public loc_40dab7
public loc_40dabf
public loc_40dae0
public loc_40daec
public loc_40db04
public loc_40db32
public loc_40db3e
public loc_40db98
public loc_40dbb0
public loc_40dbc4
public loc_40dbd2
public loc_40dbe2
public loc_40dc00
public loc_40dc0e
public loc_40dc24
public loc_40dc50
public loc_40dc5c
public loc_40dcb6
public loc_40dccd
public loc_40dcf0
public loc_40dd2e
public loc_40dd3d
public loc_40dd4e
public loc_40dd56
public loc_40dd6a
public loc_40dd76
public loc_40dd80
public loc_40dda0
public loc_40ddb8
public loc_40ddc4
public loc_40ddf2
public loc_40ddfe
public loc_40de58
public loc_40de6e
public loc_40dea5
public loc_40deaf
public loc_40debe
public loc_40dedd
public loc_40def5
public loc_40df03
public loc_40df10
public loc_40df30
public loc_40df48
public loc_40df54
public loc_40df82
public loc_40df8e
public loc_40dff0
public loc_40dffc
public loc_40e01b
public loc_40e035
public loc_40e04b
public loc_40e057
public loc_40e085
public loc_40e091
public loc_40e0e3
public loc_40e0f5
public loc_40e101
public loc_40e117
public loc_40e11b
.text segment byte public use32 'CODE'
_ZN10CStreaming27DeleteRwObjectsBehindCameraEi:
mov eax, dword ptr ds:[CStreaming__ms_memoryUsed]
mov ecx, dword ptr [esp + 4]
sub esp, 020h
cmp eax, ecx
jl near ptr loc_40e11b
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_40d7e2
add eax, 030h
jmp short loc_40d7e7
loc_40d7e2:
mov eax, offset unk_b6f02c
loc_40d7e7:
fld dword ptr [eax]
push ebx
fmul dword ptr ds:[unk_858b38]
push ebp
push esi
push edi
fadd dword ptr ds:[unk_858b34]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
mov dword ptr [esp + 02Ch], ebp
je short loc_40d820
add eax, 030h
jmp short loc_40d825
loc_40d820:
mov eax, offset unk_b6f02c
loc_40d825:
fld dword ptr [eax + 4]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ecx, dword ptr ds:[unk_b6f9ac]
mov edx, dword ptr ds:[unk_b6f9b0]
mov dword ptr [esp + 018h], ecx
fld dword ptr [esp + 018h]
mov dword ptr [esp + 024h], edx
fabs
mov edi, eax
fld dword ptr [esp + 024h]
fabs
xor ecx, ecx
fxch st(1)
mov dword ptr [esp + 028h], edi
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_40dccd
lea eax, [edi - 0Ah]
test eax, eax
setle cl
dec ecx
and ecx, eax
lea eax, [edi + 0Ah]
cmp eax, 077h
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 01Ch], eax
jl short loc_40d8a3
mov dword ptr [esp + 01Ch], 077h
loc_40d8a3:
fld dword ptr [esp + 018h]
mov ebx, 1
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_40d8e1
xor edx, edx
lea eax, [ebp - 0Ah]
test eax, eax
setle dl
xor ecx, ecx
mov dword ptr [esp + 014h], ebx
dec edx
and edx, eax
lea eax, [ebp - 2]
test eax, eax
setle cl
mov esi, edx
dec ecx
and ecx, eax
mov edi, ecx
mov dword ptr [esp + 010h], edi
jmp short loc_40d909
loc_40d8e1:
lea eax, [ebp + 2]
cmp eax, 077h
mov edi, eax
jl short loc_40d8f0
mov edi, 077h
loc_40d8f0:
lea esi, [ebp + 0Ah]
cmp esi, 077h
mov dword ptr [esp + 010h], edi
jl short loc_40d901
mov esi, 077h
loc_40d901:
mov dword ptr [esp + 014h], 0FFFFFFFFh
loc_40d909:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_40d91d
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_40d929
loc_40d91d:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], bx
loc_40d929:
cmp esi, edi
mov ebx, esi
je near ptr loc_40da2c
jmp short loc_40d940
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_40d940:
mov esi, dword ptr [esp + 020h]
cmp esi, dword ptr [esp + 01Ch]
jg near ptr loc_40da16
xor edx, edx
test ebx, ebx
setle dl
dec edx
and edx, ebx
mov ebp, edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_40d960:
mov ecx, ebp
cmp ecx, 077h
jl short loc_40d96c
mov ecx, 077h
loc_40d96c:
xor eax, eax
test esi, esi
setle al
dec eax
and eax, esi
cmp eax, 077h
mov edi, eax
jl short loc_40d982
mov eax, 077h
loc_40d982:
mov edx, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
push edx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov ecx, ebp
cmp ecx, 077h
jl short loc_40d9b0
mov ecx, 077h
loc_40d9b0:
mov eax, edi
cmp eax, 077h
jl short loc_40d9bc
mov eax, 077h
loc_40d9bc:
mov edi, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + unk_b7d0bc]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, esi
and eax, 0Fh
shl eax, 4
mov edx, ebx
and edx, 0Fh
add eax, edx
lea eax, [eax + eax*2]
lea ecx, [eax*4 + unk_b992c0]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, dword ptr [esp + 01Ch]
inc esi
cmp esi, eax
jle near ptr loc_40d960
loc_40da16:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
add ebx, ecx
cmp ebx, eax
jne near ptr loc_40d940
mov ebp, dword ptr [esp + 02Ch]
loc_40da2c:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_40da69
xor edx, edx
lea eax, [ebp - 2]
test eax, eax
setle dl
dec edx
and edx, eax
lea eax, [ebp + 0Ah]
cmp eax, 077h
mov esi, edx
mov dword ptr [esp + 018h], esi
mov ebx, eax
jl short loc_40da5f
mov ebx, 077h
loc_40da5f:
mov dword ptr [esp + 014h], 1
jmp short loc_40da91
loc_40da69:
lea eax, [ebp + 2]
cmp eax, 077h
mov esi, eax
jl short loc_40da78
mov esi, 077h
loc_40da78:
xor ebx, ebx
lea eax, [ebp - 0Ah]
test eax, eax
setle bl
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
dec ebx
and ebx, eax
loc_40da91:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov dword ptr [esp + 010h], ebx
jae short loc_40daa9
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_40dab7
loc_40daa9:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_40dab7:
cmp ebx, esi
je near ptr loc_40dbb0
loc_40dabf:
mov esi, dword ptr [esp + 020h]
cmp esi, dword ptr [esp + 01Ch]
jg near ptr loc_40db98
xor eax, eax
test ebx, ebx
setle al
dec eax
and eax, ebx
mov ebp, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_40dae0:
mov ecx, ebp
cmp ecx, 077h
jl short loc_40daec
mov ecx, 077h
loc_40daec:
xor edx, edx
test esi, esi
setle dl
dec edx
and edx, esi
mov edi, edx
mov eax, edx
cmp eax, 077h
jl short loc_40db04
mov eax, 077h
loc_40db04:
mov edx, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
push edx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr _ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov ecx, ebp
cmp ecx, 077h
jl short loc_40db32
mov ecx, 077h
loc_40db32:
mov eax, edi
cmp eax, 077h
jl short loc_40db3e
mov eax, 077h
loc_40db3e:
mov edi, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + unk_b7d0bc]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, esi
and eax, 0Fh
shl eax, 4
mov edx, ebx
and edx, 0Fh
add eax, edx
lea eax, [eax + eax*2]
lea ecx, [eax*4 + unk_b992c0]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, dword ptr [esp + 01Ch]
inc esi
cmp esi, eax
jle near ptr loc_40dae0
loc_40db98:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
sub ebx, ecx
cmp ebx, eax
jne near ptr loc_40dabf
mov ebx, dword ptr [esp + 010h]
mov esi, eax
loc_40dbb0:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_40dbc4
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_40dbd2
loc_40dbc4:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_40dbd2:
cmp ebx, esi
je near ptr loc_40e0f5
mov ebp, dword ptr [esp + 034h]
mov esi, dword ptr [esp + 020h]
loc_40dbe2:
cmp esi, dword ptr [esp + 01Ch]
jg near ptr loc_40dcb6
xor edx, edx
test ebx, ebx
setle dl
dec edx
and edx, ebx
mov dword ptr [esp + 028h], edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_40dc00:
mov ecx, dword ptr [esp + 028h]
cmp ecx, 077h
jl short loc_40dc0e
mov ecx, 077h
loc_40dc0e:
xor eax, eax
test esi, esi
setle al
dec eax
and eax, esi
cmp eax, 077h
mov edi, eax
jl short loc_40dc24
mov eax, 077h
loc_40dc24:
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push ebp
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov ecx, dword ptr [esp + 028h]
cmp ecx, 077h
jl short loc_40dc50
mov ecx, 077h
loc_40dc50:
mov eax, edi
cmp eax, 077h
jl short loc_40dc5c
mov eax, 077h
loc_40dc5c:
imul eax, eax, 078h
add eax, ecx
lea edx, [eax*8 + unk_b7d0bc]
push ebp
push edx
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, esi
and eax, 0Fh
shl eax, 4
mov ecx, ebx
and ecx, 0Fh
add eax, ecx
lea edx, [eax + eax*2]
lea eax, [edx*4 + unk_b992c0]
push ebp
push eax
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, dword ptr [esp + 01Ch]
inc esi
cmp esi, eax
jle near ptr loc_40dc00
mov esi, dword ptr [esp + 020h]
loc_40dcb6:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
sub ebx, ecx
cmp ebx, eax
jne near ptr loc_40dbe2
jmp near ptr loc_40e0f5
loc_40dccd:
lea eax, [ebp - 0Ah]
test eax, eax
setle cl
dec ecx
and ecx, eax
lea eax, [ebp + 0Ah]
cmp eax, 077h
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 01Ch], eax
jl short loc_40dcf0
mov dword ptr [esp + 01Ch], 077h
loc_40dcf0:
fld dword ptr [esp + 024h]
mov ebx, 1
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_40dd2e
xor edx, edx
lea eax, [edi - 0Ah]
test eax, eax
setle dl
xor ecx, ecx
mov dword ptr [esp + 014h], ebx
dec edx
and edx, eax
lea eax, [edi - 2]
test eax, eax
setle cl
mov esi, edx
dec ecx
and ecx, eax
mov ebp, ecx
mov dword ptr [esp + 010h], ebp
jmp short loc_40dd56
loc_40dd2e:
lea eax, [edi + 2]
cmp eax, 077h
mov ebp, eax
jl short loc_40dd3d
mov ebp, 077h
loc_40dd3d:
lea esi, [edi + 0Ah]
cmp esi, 077h
mov dword ptr [esp + 010h], ebp
jl short loc_40dd4e
mov esi, 077h
loc_40dd4e:
mov dword ptr [esp + 014h], 0FFFFFFFFh
loc_40dd56:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_40dd6a
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_40dd76
loc_40dd6a:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], bx
loc_40dd76:
cmp esi, ebp
mov ebx, esi
je near ptr loc_40de6e
loc_40dd80:
mov esi, dword ptr [esp + 020h]
cmp esi, dword ptr [esp + 01Ch]
jg near ptr loc_40de58
xor edx, edx
test ebx, ebx
setle dl
dec edx
and edx, ebx
mov ebp, edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_40dda0:
xor eax, eax
test esi, esi
setle al
dec eax
and eax, esi
mov edi, eax
mov ecx, eax
cmp ecx, 077h
jl short loc_40ddb8
mov ecx, 077h
loc_40ddb8:
mov eax, ebp
cmp eax, 077h
jl short loc_40ddc4
mov eax, 077h
loc_40ddc4:
mov edx, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
push edx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov ecx, edi
cmp ecx, 077h
jl short loc_40ddf2
mov ecx, 077h
loc_40ddf2:
mov eax, ebp
cmp eax, 077h
jl short loc_40ddfe
mov eax, 077h
loc_40ddfe:
mov edi, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + unk_b7d0bc]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, ebx
and eax, 0Fh
shl eax, 4
mov edx, esi
and edx, 0Fh
add eax, edx
lea eax, [eax + eax*2]
lea ecx, [eax*4 + unk_b992c0]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, dword ptr [esp + 01Ch]
inc esi
cmp esi, eax
jle near ptr loc_40dda0
loc_40de58:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
add ebx, ecx
cmp ebx, eax
jne near ptr loc_40dd80
mov edi, dword ptr [esp + 028h]
loc_40de6e:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_40deaf
mov ecx, dword ptr [esp + 028h]
xor edx, edx
lea eax, [ecx - 2]
test eax, eax
setle dl
dec edx
and edx, eax
lea eax, [ecx + 0Ah]
cmp eax, 077h
mov ebp, edx
mov dword ptr [esp + 018h], ebp
mov edi, eax
jl short loc_40dea5
mov edi, 077h
loc_40dea5:
mov dword ptr [esp + 014h], 1
jmp short loc_40dedd
loc_40deaf:
lea eax, [edi + 2]
cmp eax, 077h
mov ebp, eax
jl short loc_40debe
mov ebp, 077h
loc_40debe:
mov eax, dword ptr [esp + 028h]
add eax, -0Ah
xor ecx, ecx
test eax, eax
setle cl
mov dword ptr [esp + 018h], ebp
mov dword ptr [esp + 014h], 0FFFFFFFFh
dec ecx
and ecx, eax
mov edi, ecx
loc_40dedd:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov dword ptr [esp + 010h], edi
jae short loc_40def5
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_40df03
loc_40def5:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_40df03:
cmp edi, ebp
mov ebx, edi
je near ptr loc_40dffc
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_40df10:
mov esi, dword ptr [esp + 020h]
cmp esi, dword ptr [esp + 01Ch]
jg near ptr loc_40dff0
xor edx, edx
test ebx, ebx
setle dl
dec edx
and edx, ebx
mov ebp, edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_40df30:
xor eax, eax
test esi, esi
setle al
dec eax
and eax, esi
mov edi, eax
mov ecx, eax
cmp ecx, 077h
jl short loc_40df48
mov ecx, 077h
loc_40df48:
mov eax, ebp
cmp eax, 077h
jl short loc_40df54
mov eax, 077h
loc_40df54:
mov edx, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
push edx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr _ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov ecx, edi
cmp ecx, 077h
jl short loc_40df82
mov ecx, 077h
loc_40df82:
mov eax, ebp
cmp eax, 077h
jl short loc_40df8e
mov eax, 077h
loc_40df8e:
mov edi, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + unk_b7d0bc]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, ebx
and eax, 0Fh
shl eax, 4
mov edx, esi
and edx, 0Fh
add eax, edx
lea eax, [eax + eax*2]
lea ecx, [eax*4 + unk_b992c0]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov eax, dword ptr [esp + 01Ch]
inc esi
cmp esi, eax
jle near ptr loc_40df30
mov edi, dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 018h]
loc_40dff0:
sub ebx, dword ptr [esp + 014h]
cmp ebx, ebp
jne near ptr loc_40df10
loc_40dffc:
mov edx, dword ptr [esp + 034h]
push edx
call near ptr sub_40d2f0
add esp, 4
test al, al
jne near ptr loc_40e117
cmp edi, ebp
mov ebx, edi
je near ptr loc_40e0f5
loc_40e01b:
mov esi, dword ptr [esp + 020h]
cmp esi, dword ptr [esp + 01Ch]
jg near ptr loc_40e0e3
xor eax, eax
test ebx, ebx
setle al
dec eax
and eax, ebx
mov ebp, eax
loc_40e035:
xor ecx, ecx
test esi, esi
setle cl
dec ecx
and ecx, esi
cmp ecx, 077h
mov edi, ecx
jl short loc_40e04b
mov ecx, 077h
loc_40e04b:
mov eax, ebp
cmp eax, 077h
jl short loc_40e057
mov eax, 077h
loc_40e057:
mov edx, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
push edx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne near ptr loc_40e117
mov ecx, edi
cmp ecx, 077h
jl short loc_40e085
mov ecx, 077h
loc_40e085:
mov eax, ebp
cmp eax, 077h
jl short loc_40e091
mov eax, 077h
loc_40e091:
mov edi, dword ptr [esp + 034h]
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + unk_b7d0bc]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne short loc_40e117
mov eax, ebx
and eax, 0Fh
shl eax, 4
mov edx, esi
and edx, 0Fh
add eax, edx
lea eax, [eax + eax*2]
lea ecx, [eax*4 + unk_b992c0]
push edi
push ecx
call near ptr _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
add esp, 8
test al, al
jne short loc_40e117
mov eax, dword ptr [esp + 01Ch]
inc esi
cmp esi, eax
jle near ptr loc_40e035
loc_40e0e3:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
sub ebx, ecx
cmp ebx, eax
jne near ptr loc_40e01b
loc_40e0f5:
mov esi, dword ptr [esp + 034h]
cmp dword ptr ds:[CStreaming__ms_memoryUsed], esi
jl short loc_40e117
loc_40e101:
push 0
call near ptr _ZN10CStreaming20RemoveLeastUsedModelEj
add esp, 4
test al, al
je short loc_40e117
cmp dword ptr ds:[CStreaming__ms_memoryUsed], esi
jge short loc_40e101
loc_40e117:
pop edi
pop esi
pop ebp
pop ebx
loc_40e11b:
add esp, 020h
ret
db 090h
.text ends
end
