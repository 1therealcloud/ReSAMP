.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _shortsort
public loc_824782
public loc_824790
public loc_82479f
public loc_8247a9
public loc_8247c0
public loc_8247d2
public loc_8247da
.text segment byte public use32 'CODE'
_shortsort:
mov ecx, dword ptr [esp + 4]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push edi
mov edi, eax
cmp edi, ecx
jbe short loc_8247da
push ebx
push esi
loc_824782:
lea esi, [ecx + ebp*1]
cmp esi, edi
mov ebx, ecx
ja short loc_8247a9
jmp short loc_824790
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_824790:
push ebx
push esi
call dword ptr [esp + 024h]
add esp, 8
test eax, eax
jle short loc_82479f
mov ebx, esi
loc_82479f:
add esi, ebp
cmp esi, edi
jbe short loc_824790
mov ecx, dword ptr [esp + 014h]
loc_8247a9:
cmp ebx, edi
mov eax, edi
je short loc_8247d2
test ebp, ebp
je short loc_8247d2
mov ecx, ebx
sub ecx, edi
mov esi, ebp
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_8247c0:
mov bl, byte ptr [eax]
mov dl, byte ptr [ecx + eax*1]
mov byte ptr [ecx + eax*1], bl
mov byte ptr [eax], dl
inc eax
dec esi
jne short loc_8247c0
mov ecx, dword ptr [esp + 014h]
loc_8247d2:
sub edi, ebp
cmp edi, ecx
ja short loc_824782
pop esi
pop ebx
loc_8247da:
pop edi
pop ebp
ret
db 090h,090h,090h
.text ends
end
