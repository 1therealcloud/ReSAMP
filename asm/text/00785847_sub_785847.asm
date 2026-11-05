.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_785847
public loc_785865
public loc_78586a
public loc_78586c
public loc_785871
public loc_785897
.text segment byte public use32 'CODE'
sub_785847:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 014h]
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [eax]
push esi
mov esi, dword ptr [ecx]
cmp edx, esi
jae short loc_78586a
loc_785865:
or eax, 0FFFFFFFFh
jmp short loc_785897
loc_78586a:
jbe short loc_785871
loc_78586c:
xor eax, eax
inc eax
jmp short loc_785897
loc_785871:
mov edx, dword ptr [eax + 8]
mov esi, dword ptr [ecx + 8]
cmp edx, esi
jb short loc_785865
ja short loc_78586c
mov edx, dword ptr [eax + 4]
mov esi, dword ptr [ecx + 4]
cmp edx, esi
jb short loc_785865
ja short loc_78586c
mov eax, dword ptr [eax + 0Ch]
mov ecx, dword ptr [ecx + 0Ch]
cmp ecx, eax
ja short loc_785865
sbb eax, eax
neg eax
loc_785897:
pop esi
ret 0Ch
.text ends
end
