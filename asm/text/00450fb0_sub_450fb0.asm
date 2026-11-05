.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern __ftol2:near
extern sniperZoomValue:byte
extern unk_858c48:byte
extern unk_96f854:byte
extern unk_96f954:byte
extern unk_96fb94:byte
extern unk_96fcb4:byte
extern unk_96fdd4:byte
public sub_450fb0
public loc_4510c1
public loc_45116b
public loc_45117e
public loc_45123d
public loc_45127f
public loc_451287
.text segment byte public use32 'CODE'
sub_450fb0:
sub esp, 024h
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [ecx*4 + unk_96fb94]
push ebx
push ebp
mov ebp, dword ptr [esp + 044h]
mov eax, dword ptr [ebp]
lea ecx, [edx + eax*4]
mov eax, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 038h]
mov word ptr [ecx + 2], ax
imul eax, eax, 01Ch
movsx ebx, byte ptr [esp + 034h]
mov word ptr [ecx], dx
imul ebx, ebx, 01Ch
mov ecx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [ecx + eax*1 + 8]
push esi
lea esi, [ecx + eax*1]
movsx eax, word ptr [esi + 0Ah]
movsx ecx, word ptr [esi + 0Ch]
mov dword ptr [esp + 048h], edx
mov edx, dword ptr [esp + 034h]
push edi
fild dword ptr [esp + 04Ch]
mov dword ptr [esp + 04Ch], eax
mov eax, dword ptr [edx*4 + unk_96f854]
lea edi, [eax + ebx*1]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 04Ch]
mov dword ptr [esp + 04Ch], ecx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 030h]
movsx ecx, word ptr [edi + 8]
movsx edx, word ptr [edi + 0Ah]
movsx eax, word ptr [edi + 0Ch]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], eax
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fsub st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_4510c1
fld dword ptr ds:[sniperZoomValue]
jmp near ptr loc_45116b
loc_4510c1:
movsx ecx, word ptr [esi + 8]
movsx edx, word ptr [esi + 0Ah]
movsx eax, word ptr [esi + 0Ch]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 030h]
movsx ecx, word ptr [edi + 8]
movsx edx, word ptr [edi + 0Ah]
movsx eax, word ptr [edi + 0Ch]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], eax
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fsub st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
loc_45116b:
call near ptr __ftol2
cmp al, 1
jae short loc_45117e
mov ecx, 1
jmp near ptr loc_451287
loc_45117e:
movsx ecx, word ptr [esi + 8]
movsx edx, word ptr [esi + 0Ah]
movsx eax, word ptr [esi + 0Ch]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 030h]
movsx ecx, word ptr [edi + 8]
movsx edx, word ptr [edi + 0Ah]
movsx eax, word ptr [edi + 0Ch]
mov dword ptr [esp + 03Ch], ecx
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], eax
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fsub st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_45123d
fld dword ptr ds:[sniperZoomValue]
jmp short loc_45127f
loc_45123d:
lea ecx, [esp + 028h]
push ecx
mov ecx, esi
call near ptr CPathNode__GetCoors
lea edx, [esp + 01Ch]
push edx
mov ecx, edi
mov esi, eax
call near ptr CPathNode__GetCoors
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
loc_45127f:
call near ptr __ftol2
movzx ecx, al
loc_451287:
mov esi, dword ptr [ebp]
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [eax*4 + unk_96fcb4]
mov byte ptr [edx + esi*1], cl
mov ecx, dword ptr [eax*4 + unk_96fdd4]
mov edx, dword ptr [ebp]
mov byte ptr [ecx + edx*1], 0
mov eax, dword ptr [eax*4 + unk_96f954]
lea ebx, [eax + ebx*1 + 018h]
mov al, byte ptr [ebx]
mov cl, al
inc cl
xor cl, al
and cl, 0Fh
xor cl, al
mov byte ptr [ebx], cl
mov eax, dword ptr [ebp]
pop edi
inc eax
pop esi
mov dword ptr [ebp], eax
pop ebp
pop ebx
add esp, 024h
ret
db 090h
.text ends
end
