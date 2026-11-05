.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_872570:byte
extern unk_872574:byte
public _ZN18CCustomCarPlateMgr17GeneratePlateTextEPci
public loc_6fd5be
public loc_6fd680
public loc_6fd70e
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr17GeneratePlateTextEPci:
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp ebx, 4
jge short loc_6fd5be
xor al, al
pop ebx
ret
loc_6fd5be:
push esi
push edi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872574]
call near ptr __ftol2
mov edi, dword ptr [esp + 010h]
mov cl, 041h
sub cl, al
mov byte ptr [edi], cl
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872574]
call near ptr __ftol2
mov dl, 041h
sub dl, al
mov byte ptr [edi + 1], dl
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872570]
call near ptr __ftol2
mov cl, 030h
sub cl, al
mov byte ptr [edi + 2], cl
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872570]
call near ptr __ftol2
mov dl, 030h
sub dl, al
mov esi, 4
cmp ebx, esi
mov byte ptr [edi + 3], dl
jle near ptr loc_6fd70e
jmp short loc_6fd680
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6fd680:
mov byte ptr [esi + edi*1], 020h
inc esi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872570]
call near ptr __ftol2
mov cl, 030h
sub cl, al
mov byte ptr [esi + edi*1], cl
inc esi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872574]
call near ptr __ftol2
mov dl, 041h
sub dl, al
mov byte ptr [esi + edi*1], dl
inc esi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872574]
call near ptr __ftol2
mov cl, 041h
sub cl, al
mov byte ptr [esi + edi*1], cl
inc esi
cmp esi, ebx
jl near ptr loc_6fd680
loc_6fd70e:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
