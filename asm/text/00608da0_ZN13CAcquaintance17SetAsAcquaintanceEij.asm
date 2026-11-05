.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CAcquaintance17SetAsAcquaintanceEij
public loc_608dc8
public loc_608ddd
public loc_608df2
public loc_608e07
public loc_608e1b
.text segment byte public use32 'CODE'
_ZN13CAcquaintance17SetAsAcquaintanceEij:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [ecx + esi*4]
db 085h,0D0h ; test eax, edx
jne short loc_608e1b
or edx, eax
test esi, esi
push edi
mov dword ptr [ecx + esi*4], edx
je short loc_608dc8
mov edx, dword ptr [ecx]
db 085h,0D0h ; test eax, edx
je short loc_608dc8
mov edi, eax
not edi
and edi, edx
mov dword ptr [ecx], edi
loc_608dc8:
cmp esi, 1
je short loc_608ddd
mov edx, dword ptr [ecx + 4]
db 085h,0D0h ; test eax, edx
je short loc_608ddd
mov edi, eax
not edi
and edi, edx
mov dword ptr [ecx + 4], edi
loc_608ddd:
cmp esi, 2
je short loc_608df2
mov edx, dword ptr [ecx + 8]
db 085h,0D0h ; test eax, edx
je short loc_608df2
mov edi, eax
not edi
and edi, edx
mov dword ptr [ecx + 8], edi
loc_608df2:
cmp esi, 3
je short loc_608e07
mov edx, dword ptr [ecx + 0Ch]
db 085h,0D0h ; test eax, edx
je short loc_608e07
mov edi, eax
not edi
and edi, edx
mov dword ptr [ecx + 0Ch], edi
loc_608e07:
cmp esi, 4
pop edi
je short loc_608e1b
mov edx, dword ptr [ecx + 010h]
db 085h,0D0h ; test eax, edx
je short loc_608e1b
not eax
and eax, edx
mov dword ptr [ecx + 010h], eax
loc_608e1b:
pop esi
ret 8
db 090h
.text ends
end
