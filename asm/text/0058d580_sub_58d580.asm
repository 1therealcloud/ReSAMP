.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern fZero:byte
extern sniperZoomValue:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858cdc:byte
extern unk_859948:byte
extern unk_859aa4:byte
extern unk_baa404:byte
extern unk_baa408:byte
extern unk_baa40c:byte
extern unk_baa414:byte
extern unk_baa418:byte
extern unk_baa41c:byte
extern unk_baa424:byte
extern unk_baa428:byte
extern unk_baa42c:byte
extern unk_baa434:byte
extern unk_baa438:byte
extern unk_baa43c:byte
public sub_58d580
public loc_58d59a
public loc_58d5b2
public loc_58d5ca
public loc_58d5e2
public loc_58d5fa
public loc_58d606
public loc_58d61d
public loc_58d62e
public loc_58d675
public loc_58d679
public loc_58d68b
public loc_58d68d
public loc_58d69d
public loc_58d6d9
public loc_58d701
public loc_58d71a
public loc_58d726
public loc_58d73a
public loc_58d74e
public loc_58d762
public loc_58d774
public loc_58d78e
public loc_58d7a3
public loc_58d7a4
public loc_58d7b4
.text segment byte public use32 'CODE'
sub_58d580:
fld dword ptr ds:[sniperZoomValue]
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
cmp ebp, 3
push esi
push edi
db 077h,067h ; ja 0x58d5fa
db 0FFh,024h,0ADh,0A4h,0D7h,058h,00h ; jmp dword ptr [ebp*4 + 0x58d7a4]
loc_58d59a:
mov ebx, dword ptr ds:[unk_baa41c]
mov esi, dword ptr ds:[unk_baa414]
mov edi, dword ptr ds:[unk_baa418]
mov dword ptr [esp + 014h], ebx
jmp short loc_58d606
loc_58d5b2:
mov ebx, dword ptr ds:[unk_baa43c]
mov esi, dword ptr ds:[unk_baa434]
mov edi, dword ptr ds:[unk_baa438]
mov dword ptr [esp + 014h], ebx
jmp short loc_58d606
loc_58d5ca:
mov ebx, dword ptr ds:[unk_baa42c]
mov esi, dword ptr ds:[unk_baa424]
mov edi, dword ptr ds:[unk_baa428]
mov dword ptr [esp + 014h], ebx
jmp short loc_58d606
loc_58d5e2:
mov ebx, dword ptr ds:[unk_baa40c]
mov esi, dword ptr ds:[unk_baa404]
mov edi, dword ptr ds:[unk_baa408]
mov dword ptr [esp + 014h], ebx
jmp short loc_58d606
loc_58d5fa:
mov esi, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 014h]
loc_58d606:
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_58d61d
mov eax, esi
sub eax, 0
je short loc_58d68b
dec eax
je short loc_58d68d
sub eax, 2
je short loc_58d68d
loc_58d61d:
test esi, esi
je near ptr loc_58d71a
cmp esi, 5
je near ptr loc_58d71a
loc_58d62e:
mov eax, esi
dec eax
je near ptr loc_58d6d9
dec eax
je short loc_58d69d
dec eax
jne near ptr loc_58d701
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58d679
xor edi, edi
xor esi, esi
loc_58d675:
mov dword ptr [esp + 014h], edi
loc_58d679:
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_58d701
loc_58d68b:
xor edi, edi
loc_58d68d:
mov ebx, 5
mov esi, 2
mov dword ptr [esp + 014h], ebx
jmp short loc_58d62e
loc_58d69d:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58d679
mov edi, 03E8h
mov esi, 1
jmp short loc_58d675
loc_58d6d9:
fstp st(0)
mov edi, 03E8h
fld dword ptr ds:[sniperZoomValue]
fild dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58d701
mov esi, 3
mov edi, 0BB8h
loc_58d701:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add ebx, eax
loc_58d71a:
cmp ebp, 3
db 077h,055h ; ja 0x58d774
db 0FFh,024h,0ADh,0B4h,0D7h,058h,00h ; jmp dword ptr [ebp*4 + 0x58d7b4]
loc_58d726:
mov dword ptr ds:[unk_baa414], esi
mov dword ptr ds:[unk_baa41c], ebx
mov dword ptr ds:[unk_baa418], edi
jmp short loc_58d774
loc_58d73a:
mov dword ptr ds:[unk_baa434], esi
mov dword ptr ds:[unk_baa43c], ebx
mov dword ptr ds:[unk_baa438], edi
jmp short loc_58d774
loc_58d74e:
mov dword ptr ds:[unk_baa424], esi
mov dword ptr ds:[unk_baa42c], ebx
mov dword ptr ds:[unk_baa428], edi
jmp short loc_58d774
loc_58d762:
mov dword ptr ds:[unk_baa404], esi
mov dword ptr ds:[unk_baa40c], ebx
mov dword ptr ds:[unk_baa408], edi
loc_58d774:
fcom dword ptr ds:[fZero]
pop edi
pop esi
pop ebp
pop ebx
fnstsw ax
test ah, 5
jp short loc_58d78e
fstp st(0)
fld dword ptr ds:[fZero]
ret
loc_58d78e:
fcom dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_58d7a3
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_58d7a3:
ret
loc_58d7a4:
dd offset loc_58d59a
db 0B2h,0D5h,058h,00h,0CAh,0D5h,058h,00h,0E2h,0D5h,058h,00h
loc_58d7b4:
dd offset loc_58d726
db 03Ah,0D7h,058h,00h,04Eh,0D7h,058h,00h,062h,0D7h,058h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
