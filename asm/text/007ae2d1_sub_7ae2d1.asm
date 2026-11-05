.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ae2d1
public loc_7ae2db
public loc_7ae31a
public loc_7ae323
public loc_7ae335
public loc_7ae341
public loc_7ae349
.text segment byte public use32 'CODE'
sub_7ae2d1:
push ebx
xor ebx, ebx
cmp dword ptr [ecx + 8], ebx
jbe short loc_7ae349
push esi
push edi
loc_7ae2db:
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + ebx*4]
mov esi, dword ptr [eax + 024h]
cmp esi, -1
je short loc_7ae341
mov edx, dword ptr [edx + esi*4]
mov esi, dword ptr [edx + 02Ch]
mov dword ptr [eax + 02Ch], esi
mov esi, dword ptr [edx + 030h]
mov dword ptr [eax + 030h], esi
mov esi, dword ptr [edx + 034h]
mov dword ptr [eax + 034h], esi
mov esi, dword ptr [edx + 038h]
cmp esi, -1
jne short loc_7ae31a
mov esi, dword ptr [eax + 038h]
mov dword ptr [edx + 038h], esi
mov esi, dword ptr [eax + 03Ch]
mov dword ptr [edx + 03Ch], esi
mov eax, dword ptr [eax + 040h]
mov dword ptr [edx + 040h], eax
jmp short loc_7ae341
loc_7ae31a:
mov edi, dword ptr [eax + 038h]
cmp esi, edi
jb short loc_7ae323
mov esi, edi
loc_7ae323:
mov dword ptr [eax + 038h], esi
mov dword ptr [edx + 038h], esi
mov esi, dword ptr [edx + 03Ch]
mov edi, dword ptr [eax + 03Ch]
cmp esi, edi
ja short loc_7ae335
mov esi, edi
loc_7ae335:
mov dword ptr [eax + 03Ch], esi
mov dword ptr [edx + 03Ch], esi
mov eax, dword ptr [eax + 040h]
add dword ptr [edx + 040h], eax
loc_7ae341:
inc ebx
cmp ebx, dword ptr [ecx + 8]
jb short loc_7ae2db
pop edi
pop esi
loc_7ae349:
xor eax, eax
pop ebx
ret
.text ends
end
