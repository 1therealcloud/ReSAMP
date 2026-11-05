.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c13GetTileCentreEffP5RwV3d:near
extern unk_858b8c:byte
extern unk_858c84:byte
public _ZN10Interior_c11CalcExitPtsEv
public loc_5924f0
public loc_592517
public loc_59251b
public loc_59252b
public loc_592541
public loc_592550
public loc_592570
public loc_592585
public loc_5925df
public loc_592648
public loc_592672
public loc_592679
public loc_592680
public loc_5926a5
public loc_5926bf
public loc_592714
public loc_592770
public loc_592797
public loc_5927ab
public loc_5927c0
public loc_5927cf
public loc_5927e6
public loc_592801
public loc_592879
public loc_5928f7
public loc_592922
public loc_592935
public loc_59294f
public loc_59296a
public loc_5929e2
.text segment byte public use32 'CODE'
_ZN10Interior_c11CalcExitPtsEv:
sub esp, 020h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
mov cl, byte ptr [eax + 5]
cmp cl, 0FFh
push edi
jle near ptr loc_5925df
mov dl, byte ptr [esi + 040Ch]
cmp dl, 2
movsx eax, cl
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
jle near ptr loc_592570
movsx ebx, dl
xor ecx, ecx
test ebx, ebx
jle short loc_59251b
lea edi, [esi + 0410h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5924f0:
movsx eax, byte ptr [edi]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
je short loc_592517
movsx eax, byte ptr [esi + 040Ch]
add ecx, 2
add edi, 020h
cmp ecx, eax
jl short loc_5924f0
loc_592517:
test ecx, ecx
jne short loc_59252b
loc_59251b:
mov byte ptr [esi + 0512h], 0
mov byte ptr [esi + 0513h], 0FFh
jmp short loc_592550
loc_59252b:
cmp ecx, ebx
jne short loc_592541
sub dl, 2
mov byte ptr [esi + 0512h], dl
mov byte ptr [esi + 0513h], 0FFh
jmp short loc_592550
loc_592541:
mov byte ptr [esi + 0512h], cl
sub cl, 2
mov byte ptr [esi + 0513h], cl
loc_592550:
movsx edx, byte ptr [esi + 0411h]
mov dword ptr [esp + 010h], edx
lea ecx, [esp + 014h]
push ecx
fild dword ptr [esp + 014h]
push ecx
fsub dword ptr ds:[unk_858c84]
fstp dword ptr [esp]
jmp short loc_592585
loc_592570:
lea eax, [esp + 014h]
push eax
mov byte ptr [esi + 0512h], 0FFh
mov byte ptr [esi + 0513h], 0FFh
push 0
loc_592585:
mov edi, dword ptr [esp + 014h]
mov ecx, esi
push edi
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 0514h], ecx
lea ecx, [esp + 020h]
push ecx
push 0BE800000h
push edi
mov ecx, esi
mov dword ptr [esi + 0518h], edx
mov dword ptr [esi + 051Ch], eax
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 0524h], edx
mov dword ptr [esi + 0528h], eax
mov dword ptr [esi + 052Ch], ecx
loc_5925df:
mov eax, dword ptr [esi + 014h]
mov cl, byte ptr [eax + 6]
cmp cl, 0FFh
jle near ptr loc_592714
movsx edx, byte ptr [eax + 7]
mov al, byte ptr [esi + 040Ch]
movsx ecx, cl
sub edx, ecx
cmp al, 2
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fiadd dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
jle near ptr loc_5926a5
movsx eax, byte ptr [esi + 0411h]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_592648
mov byte ptr [esi + 0533h], 0FFh
jmp short loc_592679
loc_592648:
movsx ecx, byte ptr [esi + 0421h]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_592672
mov byte ptr [esi + 0532h], 1
mov byte ptr [esi + 0533h], 0FFh
jmp short loc_592680
loc_592672:
mov byte ptr [esi + 0533h], 1
loc_592679:
mov byte ptr [esi + 0532h], 0
loc_592680:
movsx eax, byte ptr [esi + 0410h]
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], eax
lea edx, [esp + 014h]
push edx
fild dword ptr [esp + 014h]
push edi
push ecx
fsub dword ptr ds:[unk_858c84]
fstp dword ptr [esp]
jmp short loc_5926bf
loc_5926a5:
mov edi, dword ptr [esp + 0Ch]
lea ecx, [esp + 014h]
push ecx
push edi
mov byte ptr [esi + 0532h], 0FFh
mov byte ptr [esi + 0533h], 0FFh
push 0
loc_5926bf:
mov ecx, esi
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esi + 0534h], edx
lea edx, [esp + 020h]
push edx
push edi
mov dword ptr [esi + 053Ch], ecx
push 0BE800000h
mov ecx, esi
mov dword ptr [esi + 0538h], eax
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 0544h], eax
mov dword ptr [esi + 0548h], ecx
mov dword ptr [esi + 054Ch], edx
loc_592714:
mov eax, dword ptr [esi + 014h]
mov cl, byte ptr [eax + 0Ah]
cmp cl, 0FFh
jle near ptr loc_592879
movsx edx, byte ptr [eax + 0Bh]
mov bl, byte ptr [esi + 040Ch]
movsx ecx, cl
sub edx, ecx
cmp bl, 2
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fiadd dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
jle near ptr loc_5927e6
movsx edi, bl
mov ecx, 1
cmp edi, ecx
jle short loc_5927ab
lea edx, [esi + 0420h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_592770:
movsx eax, byte ptr [edx]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
je short loc_592797
movsx eax, byte ptr [esi + 040Ch]
add ecx, 2
add edx, 020h
cmp ecx, eax
jl short loc_592770
loc_592797:
test ecx, ecx
jne short loc_5927ab
mov byte ptr [esi + 0552h], 1
mov byte ptr [esi + 0553h], 0FFh
jmp short loc_5927cf
loc_5927ab:
cmp ecx, edi
jne short loc_5927c0
dec bl
mov byte ptr [esi + 0552h], bl
mov byte ptr [esi + 0553h], 0FFh
jmp short loc_5927cf
loc_5927c0:
mov byte ptr [esi + 0552h], cl
sub cl, 2
mov byte ptr [esi + 0553h], cl
loc_5927cf:
movsx edx, byte ptr [esi + 0421h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858c84]
jmp short loc_592801
loc_5927e6:
mov byte ptr [esi + 0552h], 0FFh
mov byte ptr [esi + 0553h], 0FFh
movzx edx, byte ptr [eax + 3]
dec edx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
loc_592801:
mov edi, dword ptr [esp + 0Ch]
lea ecx, [esp + 014h]
push ecx
push ecx
fstp dword ptr [esp]
mov ecx, esi
push edi
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 0558h], ecx
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esi + 0554h], eax
mov dword ptr [esi + 055Ch], edx
movzx edx, byte ptr [ecx + 3]
dec edx
mov dword ptr [esp + 010h], edx
lea eax, [esp + 020h]
push eax
fild dword ptr [esp + 014h]
push ecx
mov ecx, esi
fadd dword ptr ds:[unk_858c84]
fstp dword ptr [esp]
push edi
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 0564h], eax
mov dword ptr [esi + 0568h], ecx
mov dword ptr [esi + 056Ch], edx
loc_592879:
mov eax, dword ptr [esi + 014h]
mov cl, byte ptr [eax + 8]
cmp cl, 0FFh
jle near ptr loc_5929e2
movsx edx, byte ptr [eax + 9]
movsx ecx, cl
sub edx, ecx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 0Ch], ecx
mov cl, byte ptr [esi + 040Ch]
cmp cl, 2
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fiadd dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
jle near ptr loc_59294f
movsx ebx, cl
mov eax, ebx
shl eax, 4
lea edx, [eax + esi*1]
movsx eax, byte ptr [edx + 03F1h]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_5928f7
sub cl, 2
mov byte ptr [esi + 0572h], cl
mov byte ptr [esi + 0573h], 0FFh
jmp short loc_592935
loc_5928f7:
movsx edx, byte ptr [edx + 0401h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_592922
dec cl
mov byte ptr [esi + 0572h], cl
mov byte ptr [esi + 0573h], 0FFh
jmp short loc_592935
loc_592922:
mov al, cl
dec al
sub cl, 2
mov byte ptr [esi + 0572h], al
mov byte ptr [esi + 0573h], cl
loc_592935:
add ebx, 03Fh
shl ebx, 4
movsx edx, byte ptr [ebx + esi*1]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858c84]
jmp short loc_59296a
loc_59294f:
mov byte ptr [esi + 0572h], 0FFh
mov byte ptr [esi + 0573h], 0FFh
movzx edx, byte ptr [eax + 2]
dec edx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
loc_59296a:
mov edi, dword ptr [esp + 0Ch]
lea ecx, [esp + 014h]
push ecx
push edi
push ecx
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 0578h], ecx
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esi + 0574h], eax
mov dword ptr [esi + 057Ch], edx
movzx edx, byte ptr [ecx + 2]
dec edx
mov dword ptr [esp + 010h], edx
lea eax, [esp + 020h]
push eax
fild dword ptr [esp + 014h]
push edi
push ecx
mov ecx, esi
fadd dword ptr ds:[unk_858c84]
fstp dword ptr [esp]
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 0584h], eax
mov dword ptr [esi + 0588h], ecx
mov dword ptr [esi + 058Ch], edx
loc_5929e2:
pop edi
pop esi
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
