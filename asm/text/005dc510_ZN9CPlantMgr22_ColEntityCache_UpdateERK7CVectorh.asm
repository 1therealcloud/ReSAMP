.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UserCallShit_plant:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CPlantColEntEntry12ReleaseEntryEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
extern __ftol2:near
extern _floor:near
extern sub_5db7d0:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_85f074:byte
extern unk_86bf20:byte
extern unk_c03998:byte
public _ZN9CPlantMgr22_ColEntityCache_UpdateERK7CVectorh
public loc_5dc530
public loc_5dc53d
public loc_5dc543
public loc_5dc54d
public loc_5dc557
public loc_5dc58c
public loc_5dc593
public loc_5dc599
public loc_5dc634
public loc_5dc640
public loc_5dc686
public loc_5dc688
public loc_5dc6d5
public loc_5dc6d9
public loc_5dc721
public loc_5dc725
public loc_5dc737
public loc_5dc740
public loc_5dc760
public loc_5dc780
public loc_5dc794
public loc_5dc7a2
public loc_5dc7c0
public loc_5dc7f3
public loc_5dc818
public loc_5dc823
public loc_5dc852
public loc_5dc856
public loc_5dc85d
public loc_5dc869
public loc_5dc87e
public loc_5dc899
.text segment byte public use32 'CODE'
_ZN9CPlantMgr22_ColEntityCache_UpdateERK7CVectorh:
mov al, byte ptr [esp + 8]
sub esp, 020h
test al, al
push ebx
push ebp
push esi
push edi
je short loc_5dc54d
mov ecx, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
test ecx, ecx
je short loc_5dc543
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5dc530:
cmp dword ptr [ecx], 0
mov esi, dword ptr [ecx + 0Ch]
jne short loc_5dc53d
call near ptr _ZN17CPlantColEntEntry12ReleaseEntryEv
loc_5dc53d:
test esi, esi
mov ecx, esi
jne short loc_5dc530
loc_5dc543:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 020h
ret
loc_5dc54d:
mov edi, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
test edi, edi
je short loc_5dc599
loc_5dc557:
mov ebx, dword ptr [edi]
test ebx, ebx
mov ebp, dword ptr [edi + 0Ch]
je short loc_5dc58c
mov esi, dword ptr [esp + 034h]
call near ptr UserCallShit_plant
fcomp dword ptr ds:[unk_86bf20]
fnstsw ax
test ah, 041h
je short loc_5dc58c
mov eax, dword ptr [edi]
mov al, byte ptr [eax + 02Fh]
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx ecx, al
cmp ecx, edx
je short loc_5dc593
cmp al, 0Dh
je short loc_5dc593
loc_5dc58c:
mov ecx, edi
call near ptr _ZN17CPlantColEntEntry12ReleaseEntryEv
loc_5dc593:
test ebp, ebp
mov edi, ebp
jne short loc_5dc557
loc_5dc599:
mov eax, dword ptr ds:[unk_c03998]
test eax, eax
je short loc_5dc543
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 024h], eax
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_85f074]
mov dword ptr [esp + 028h], ecx
fld dword ptr [esp + 028h]
mov edx, dword ptr [edx + 8]
fsub dword ptr ds:[unk_85f074]
sub esp, 8
mov dword ptr [esp + 034h], edx
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
fadd dword ptr ds:[unk_85f074]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fadd dword ptr ds:[unk_85f074]
fstp dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 040h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_5dc634
fld dword ptr [esp + 038h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
mov dword ptr [esp + 010h], esi
jmp short loc_5dc640
loc_5dc634:
mov dword ptr [esp + 010h], 0
mov esi, dword ptr [esp + 010h]
loc_5dc640:
fld dword ptr [esp + 01Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 040h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_5dc686
fld dword ptr [esp + 038h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
jmp short loc_5dc688
loc_5dc686:
xor edi, edi
loc_5dc688:
fld dword ptr [esp + 018h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 040h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, 077h
cmp eax, ebx
jge short loc_5dc6d5
fld dword ptr [esp + 038h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 038h], eax
jmp short loc_5dc6d9
loc_5dc6d5:
mov dword ptr [esp + 038h], ebx
loc_5dc6d9:
fld dword ptr [esp + 014h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebx
jge short loc_5dc721
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_5dc725
loc_5dc721:
mov dword ptr [esp + 014h], ebx
loc_5dc725:
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
db 066h,081h,0FAh,0FFh,0FFh ; cmp dx, 0xffff
jae short loc_5dc737
inc dx
jmp short loc_5dc740
loc_5dc737:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov dx, 1
loc_5dc740:
cmp edi, dword ptr [esp + 014h]
mov ebx, edi
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], dx
mov dword ptr [esp + 01Ch], ebx
jg near ptr loc_5dc543
jmp short loc_5dc760
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5dc760:
cmp esi, dword ptr [esp + 038h]
mov dword ptr [esp + 018h], esi
jg near ptr loc_5dc87e
xor eax, eax
test ebx, ebx
setle al
dec eax
and eax, ebx
mov dword ptr [esp + 020h], eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5dc780:
xor ecx, ecx
test esi, esi
setle cl
dec ecx
and ecx, esi
cmp ecx, 077h
jl short loc_5dc794
mov ecx, 077h
loc_5dc794:
mov eax, dword ptr [esp + 020h]
cmp eax, 077h
jl short loc_5dc7a2
mov eax, 077h
loc_5dc7a2:
imul eax, eax, 078h
add eax, ecx
mov ebp, dword ptr [eax*8 + _ZN6CWorld11ms_aSectorsE]
test ebp, ebp
je near ptr loc_5dc869
jmp short loc_5dc7c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5dc7c0:
mov ebx, dword ptr [ebp]
test dword ptr [ebx + 01Ch], 04000000h
mov ebp, dword ptr [ebp + 4]
jne near ptr loc_5dc85d
cmp word ptr [ebx + 02Ch], dx
je near ptr loc_5dc85d
mov al, byte ptr [ebx + 02Fh]
movzx ecx, al
mov word ptr [ebx + 02Ch], dx
cmp ecx, dword ptr ds:[_ZN5CGame8currAreaE]
je short loc_5dc7f3
cmp al, 0Dh
jne short loc_5dc856
loc_5dc7f3:
movsx edx, word ptr [ebx + 022h]
mov edi, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp al, 1
jne short loc_5dc856
test byte ptr [edi + 013h], 2
je short loc_5dc856
mov eax, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
test eax, eax
je short loc_5dc823
loc_5dc818:
cmp dword ptr [eax], ebx
je short loc_5dc856
mov eax, dword ptr [eax + 0Ch]
test eax, eax
jne short loc_5dc818
loc_5dc823:
mov esi, dword ptr [esp + 034h]
call near ptr UserCallShit_plant
fcomp dword ptr ds:[unk_86bf20]
fnstsw ax
test ah, 041h
jp short loc_5dc852
mov ecx, dword ptr ds:[unk_c03998]
test ecx, ecx
je short loc_5dc899
push ebx
call near ptr sub_5db7d0
mov eax, dword ptr ds:[unk_c03998]
test eax, eax
je short loc_5dc899
loc_5dc852:
mov esi, dword ptr [esp + 018h]
loc_5dc856:
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_5dc85d:
test ebp, ebp
jne near ptr loc_5dc7c0
mov ebx, dword ptr [esp + 01Ch]
loc_5dc869:
mov eax, dword ptr [esp + 038h]
inc esi
cmp esi, eax
mov dword ptr [esp + 018h], esi
jle near ptr loc_5dc780
mov esi, dword ptr [esp + 010h]
loc_5dc87e:
mov eax, dword ptr [esp + 014h]
inc ebx
cmp ebx, eax
mov dword ptr [esp + 01Ch], ebx
jle near ptr loc_5dc760
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 020h
ret
loc_5dc899:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
