.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public sub_565300
public loc_565320
public loc_56534a
public loc_56535b
public loc_565367
public loc_56536d
public loc_56537a
public loc_5653a4
public loc_5653c1
public loc_5653db
public loc_5653f5
public loc_56540f
public loc_56543b
public loc_56543e
public loc_565449
.text segment byte public use32 'CODE'
sub_565300:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
je near ptr loc_565449
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
push edi
mov edi, dword ptr [esp + 018h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_565320:
mov ecx, dword ptr [ebx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ecx + 02Ch], ax
mov ebx, dword ptr [ebx + 4]
je near ptr loc_56543e
mov word ptr [ecx + 02Ch], ax
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_56534a
cmp byte ptr [ecx + 04A4h], 2
jmp short loc_565367
loc_56534a:
mov al, byte ptr [esp + 030h]
test al, al
je short loc_56535b
cmp byte ptr [ecx + 0484h], 2
jmp short loc_565367
loc_56535b:
mov al, byte ptr [ecx + 013Ch]
cmp al, 2
je short loc_56536d
cmp al, 6
loc_565367:
jne near ptr loc_56543e
loc_56536d:
mov edx, dword ptr [ecx + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_56537a
lea eax, [ecx + 4]
loc_56537a:
movsx esi, word ptr [ecx + 022h]
mov esi, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov esi, dword ptr [esi + 014h]
fld dword ptr [esi + 024h]
fadd dword ptr [eax]
fcomp dword ptr [edi]
fnstsw ax
test ah, 1
jne near ptr loc_56543e
test edx, edx
lea eax, [edx + 030h]
jne short loc_5653a4
lea eax, [ecx + 4]
loc_5653a4:
fld dword ptr [eax]
fsub dword ptr [esi + 024h]
fcomp dword ptr [ebp]
fnstsw ax
test ah, 041h
jp near ptr loc_56543e
test edx, edx
lea eax, [edx + 030h]
jne short loc_5653c1
lea eax, [ecx + 4]
loc_5653c1:
fld dword ptr [eax + 4]
fadd dword ptr [esi + 024h]
fcomp dword ptr [edi + 4]
fnstsw ax
test ah, 1
jne short loc_56543e
test edx, edx
lea eax, [edx + 030h]
jne short loc_5653db
lea eax, [ecx + 4]
loc_5653db:
fld dword ptr [eax + 4]
fsub dword ptr [esi + 024h]
fcomp dword ptr [ebp + 4]
fnstsw ax
test ah, 041h
jp short loc_56543e
test edx, edx
lea eax, [edx + 030h]
jne short loc_5653f5
lea eax, [ecx + 4]
loc_5653f5:
fld dword ptr [eax + 8]
fadd dword ptr [esi + 024h]
fcomp dword ptr [edi + 8]
fnstsw ax
test ah, 1
jne short loc_56543e
test edx, edx
lea eax, [edx + 030h]
jne short loc_56540f
lea eax, [ecx + 4]
loc_56540f:
fld dword ptr [eax + 8]
fsub dword ptr [esi + 024h]
fcomp dword ptr [ebp + 8]
fnstsw ax
test ah, 041h
jp short loc_56543e
mov edx, dword ptr [esp + 020h]
mov ax, word ptr [edx]
cmp ax, word ptr [esp + 024h]
jge short loc_56543e
mov esi, dword ptr [esp + 028h]
test esi, esi
je short loc_56543b
movsx eax, ax
mov dword ptr [esi + eax*4], ecx
loc_56543b:
inc word ptr [edx]
loc_56543e:
test ebx, ebx
jne near ptr loc_565320
pop edi
pop esi
pop ebp
loc_565449:
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
