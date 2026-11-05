.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MenuNumber:byte
extern _ZN11CMenuSystem13ActivateItemsEhhhhhhhhhhhhh:near
extern _ZN11CMenuSystem16num_menus_in_useE:byte
extern _ZN11CMenuSystem22FillGridWithCarColoursEh:near
extern _ZN11CMenuSystem9MenuInUseE:byte
extern _Znwj:near
public _ZN11CMenuSystem13CreateNewMenuEhPcfffhhhh
public loc_58239d
public loc_58240a
public loc_582418
public loc_582436
public loc_5824c0
public loc_5824cc
public loc_5824d3
public loc_582520
public loc_582570
.text segment byte public use32 'CODE'
_ZN11CMenuSystem13CreateNewMenuEhPcfffhhhh:
sub esp, 8
push ebx
mov bl, byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
push esi
push 0418h
mov byte ptr [esp + 0Ch], bl
call near ptr _Znwj
mov cl, byte ptr [esp + 018h]
movzx esi, bl
mov dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE], eax
mov byte ptr [esi + MenuNumber], 1
mov byte ptr [eax + 040h], cl
movzx eax, cl
add esp, 4
sub eax, 0
je near ptr loc_582418
dec eax
jne near ptr loc_58240a
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 03FCh], ecx
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
test dl, dl
setne dl
mov byte ptr [eax + 0414h], dl
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [ecx + 03F8h], dl
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [eax + 03F9h], 1
mov al, byte ptr [esp + 028h]
cmp al, 8
movzx eax, al
jb short loc_58239d
mov eax, 8
loc_58239d:
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [ecx + 03F7h], al
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx + 040Ch], eax
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 0410h], edx
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov edx, dword ptr [esp + 8]
mov byte ptr [eax + 0416h], 09Dh
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [ecx + 0415h], 0
mov esi, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [esi + 03F7h]
imul al
push edx
mov byte ptr [esi + 03F6h], al
call near ptr _ZN11CMenuSystem22FillGridWithCarColoursEh
add esp, 4
loc_58240a:
inc byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
pop esi
mov al, bl
pop ebx
add esp, 8
ret
loc_582418:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [eax + 03F6h], 0
mov al, byte ptr [esp + 028h]
cmp al, 4
movzx eax, al
jb short loc_582436
mov eax, 4
loc_582436:
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [ecx + 03F7h], al
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [esp + 02Ch]
mov byte ptr [edx + 0415h], 0
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [eax + 03F8h], cl
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov ecx, dword ptr [esp + 01Ch]
mov byte ptr [edx + 03F9h], 1
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dword ptr [eax + 040Ch], ecx
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [esp + 030h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx + 0410h], eax
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
test cl, cl
setne cl
mov byte ptr [edx + 0414h], cl
mov edx, dword ptr [esp + 018h]
test edx, edx
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
je short loc_5824cc
add eax, 03CCh
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5824c0:
mov cl, byte ptr [edx]
inc edx
mov byte ptr [eax], cl
inc eax
test cl, cl
jne short loc_5824c0
jmp short loc_5824d3
loc_5824cc:
mov byte ptr [eax + 03CCh], 0
loc_5824d3:
push ebp
push edi
push 1
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
push 1
push 1
push 1
push 1
push 1
push 1
push 1
push 1
push 1
push 1
push 1
push edx
mov byte ptr [ecx + 0416h], 09Dh
call near ptr _ZN11CMenuSystem13ActivateItemsEhhhhhhhhhhhhh
add esp, 034h
xor edx, edx
xor eax, eax
mov dword ptr [esp + 01Ch], eax
mov ebp, 03FCh
mov dword ptr [esp + 014h], 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_582520:
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
fld dword ptr [esp + 02Ch]
mov bl, byte ptr [esp + 03Ch]
fstp dword ptr [ecx + ebp*1]
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov edi, dword ptr [esp + 01Ch]
mov byte ptr [edx + ecx*1 + 03EEh], bl
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [edx + ecx*1 + 03F2h], 0FFh
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [edi + ecx*1 + 03A4h], 0
xor ecx, ecx
mov edi, 0Ch
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_582570:
mov ebx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [eax + ebx*1 + 041h], 0
mov ebx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [ebx + ecx*1 + 03E2h], 0
inc ecx
add eax, 0Ah
dec edi
jne short loc_582570
mov edi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 014h]
add edi, 0Ah
inc edx
add ebp, 4
dec ecx
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 014h], ecx
jne near ptr loc_582520
mov al, byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
pop edi
pop ebp
inc al
pop esi
mov byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE], al
mov al, byte ptr [esp + 4]
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
