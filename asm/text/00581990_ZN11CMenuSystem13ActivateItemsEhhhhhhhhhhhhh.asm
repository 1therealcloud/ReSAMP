.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem13ActivateItemsEhhhhhhhhhhhhh
public loc_581a70
public loc_581a94
public loc_581aa9
public loc_581ad0
public loc_581af4
public loc_581b09
public loc_581b2a
.text segment byte public use32 'CODE'
_ZN11CMenuSystem13ActivateItemsEhhhhhhhhhhhhh:
mov cl, byte ptr [esp + 8]
push esi
movzx esi, byte ptr [esp + 8]
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [eax + 03D6h], cl
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [esp + 010h]
mov byte ptr [edx + 03D7h], al
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [esp + 014h]
mov byte ptr [ecx + 03D8h], dl
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [esp + 018h]
mov byte ptr [eax + 03D9h], cl
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [esp + 01Ch]
mov byte ptr [edx + 03DAh], al
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [esp + 020h]
mov byte ptr [ecx + 03DBh], dl
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [esp + 024h]
mov byte ptr [eax + 03DCh], cl
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [esp + 028h]
mov byte ptr [edx + 03DDh], al
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [ecx + 03DEh], dl
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [esp + 030h]
mov byte ptr [eax + 03DFh], cl
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [esp + 034h]
mov byte ptr [edx + 03E0h], al
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [esp + 038h]
mov byte ptr [ecx + 03E1h], dl
push edi
jmp short loc_581a70
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_581a70:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [eax + 0415h]
movsx ecx, dl
cmp byte ptr [ecx + eax*1 + 03D6h], 0
je short loc_581a94
lea edi, [ecx + ecx*4]
cmp byte ptr [eax + edi*2 + 041h], 0
jne short loc_581aa9
loc_581a94:
movzx edi, byte ptr [eax + 03F6h]
cmp ecx, edi
jge short loc_581aa9
inc dl
mov byte ptr [eax + 0415h], dl
jmp short loc_581a70
loc_581aa9:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
movzx ecx, byte ptr [eax + 03F6h]
movsx edx, byte ptr [eax + 0415h]
cmp edx, ecx
jl short loc_581b09
mov byte ptr [eax + 0415h], 0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_581ad0:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [eax + 0415h]
movsx ecx, dl
cmp byte ptr [ecx + eax*1 + 03D6h], 0
je short loc_581af4
lea edi, [ecx + ecx*4]
cmp byte ptr [eax + edi*2 + 041h], 0
jne short loc_581b09
loc_581af4:
movzx edi, byte ptr [eax + 03F6h]
cmp ecx, edi
jge short loc_581b09
inc dl
mov byte ptr [eax + 0415h], dl
jmp short loc_581ad0
loc_581b09:
mov esi, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
movzx eax, byte ptr [esi + 03F6h]
movsx ecx, byte ptr [esi + 0415h]
cmp ecx, eax
pop edi
jl short loc_581b2a
mov byte ptr [esi + 0415h], 0
loc_581b2a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
