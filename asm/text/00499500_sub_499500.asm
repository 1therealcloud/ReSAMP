.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSetPieces12NumSetPiecesE:byte
extern __ftol2:near
extern unk_858b90:byte
extern unk_a9581c:byte
extern unk_a9581e:byte
extern unk_a95820:byte
extern unk_a95822:byte
extern unk_a95824:byte
extern unk_a95826:byte
extern unk_a95828:byte
extern unk_a9582a:byte
extern unk_a9582c:byte
extern unk_a9582e:byte
extern unk_a95830:byte
extern unk_a95832:byte
extern unk_a95834:byte
public sub_499500
public loc_499538
public loc_49953c
public loc_499551
public loc_499555
public loc_49958e
public loc_499592
public loc_4995a7
public loc_4995ab
public loc_499687
.text segment byte public use32 'CODE'
sub_499500:
push edi
mov edi, dword ptr ds:[_ZN10CSetPieces12NumSetPiecesE]
cmp edi, 0D2h
jge near ptr loc_499687
fld dword ptr [esp + 010h]
mov al, byte ptr [esp + 8]
fcomp dword ptr [esp + 018h]
push esi
mov esi, edi
shl esi, 5
mov byte ptr [esi + unk_a95834], al
fnstsw ax
test ah, 5
jp short loc_499538
fld dword ptr [esp + 014h]
jmp short loc_49953c
loc_499538:
fld dword ptr [esp + 01Ch]
loc_49953c:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_499551
fld dword ptr [esp + 010h]
jmp short loc_499555
loc_499551:
fld dword ptr [esp + 018h]
loc_499555:
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a9581c], ax
call near ptr __ftol2
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 01Ch]
mov word ptr [esi + unk_a9581e], ax
fnstsw ax
test ah, 041h
jne short loc_49958e
fld dword ptr [esp + 014h]
jmp short loc_499592
loc_49958e:
fld dword ptr [esp + 01Ch]
loc_499592:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_4995a7
fld dword ptr [esp + 010h]
jmp short loc_4995ab
loc_4995a7:
fld dword ptr [esp + 018h]
loc_4995ab:
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a95820], ax
call near ptr __ftol2
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a95822], ax
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a95824], ax
call near ptr __ftol2
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a95826], ax
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a9582c], ax
call near ptr __ftol2
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a9582e], ax
call near ptr __ftol2
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a95828], ax
call near ptr __ftol2
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a9582a], ax
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_a95830], ax
call near ptr __ftol2
inc edi
mov word ptr [esi + unk_a95832], ax
mov dword ptr ds:[_ZN10CSetPieces12NumSetPiecesE], edi
pop esi
loc_499687:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
