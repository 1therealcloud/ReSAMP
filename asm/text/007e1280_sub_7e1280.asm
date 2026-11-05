.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern a1_1_3:byte
extern sub_7e77c0:near
extern sub_7e77e0:near
extern sub_7e9300:near
extern sub_7e9430:near
extern sub_7e94b0:near
extern sub_7ea1c0:near
public sub_7e1280
public loc_7e12bb
public loc_7e12cf
public loc_7e12db
public loc_7e12f8
public loc_7e1315
public loc_7e1377
public loc_7e137f
public loc_7e13a9
public loc_7e13ae
public loc_7e13cb
public loc_7e13dc
public loc_7e13e4
.text segment byte public use32 'CODE'
sub_7e1280:
mov eax, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
cmp eax, edi
je near ptr loc_7e13e4
mov al, byte ptr [eax]
mov cl, byte ptr ds:[a1_1_3]
db 03Ah,0C1h ; cmp al, cl
jne near ptr loc_7e13e4
cmp dword ptr [esp + 018h], 038h
jne near ptr loc_7e13e4
mov esi, dword ptr [esp + 0Ch]
cmp esi, edi
jne short loc_7e12bb
pop edi
mov eax, 0FFFFFFFEh
pop esi
ret
loc_7e12bb:
mov eax, dword ptr [esi + 020h]
mov dword ptr [esi + 018h], edi
cmp eax, edi
jne short loc_7e12cf
mov dword ptr [esi + 020h], offset sub_7e77c0
mov dword ptr [esi + 028h], edi
loc_7e12cf:
cmp dword ptr [esi + 024h], edi
jne short loc_7e12db
mov dword ptr [esi + 024h], offset sub_7e77e0
loc_7e12db:
mov ecx, dword ptr [esi + 028h]
push 018h
push 1
push ecx
call dword ptr [esi + 020h]
add esp, 0Ch
cmp eax, edi
mov dword ptr [esi + 01Ch], eax
jne short loc_7e12f8
pop edi
mov eax, 0FFFFFFFCh
pop esi
ret
loc_7e12f8:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 014h], edi
mov edx, dword ptr [esi + 01Ch]
cmp ecx, edi
mov dword ptr [edx + 0Ch], edi
jge short loc_7e1315
mov eax, dword ptr [esi + 01Ch]
neg ecx
mov dword ptr [eax + 0Ch], 1
loc_7e1315:
cmp ecx, 8
jl near ptr loc_7e13ae
cmp ecx, 0Fh
jg near ptr loc_7e13ae
mov edx, dword ptr [esi + 01Ch]
mov eax, 1
shl eax, cl
mov dword ptr [edx + 010h], ecx
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [ecx + 0Ch]
neg edx
sbb edx, edx
push eax
not edx
and edx, offset sub_7e9300
push edx
push esi
call near ptr sub_7e94b0
mov ecx, dword ptr [esi + 01Ch]
add esp, 0Ch
mov dword ptr [ecx + 014h], eax
mov eax, dword ptr [esi + 01Ch]
cmp dword ptr [eax + 014h], edi
jne short loc_7e137f
cmp eax, edi
je short loc_7e1377
mov ecx, dword ptr [esi + 024h]
cmp ecx, edi
je short loc_7e1377
mov edx, dword ptr [esi + 028h]
push eax
push edx
call ecx
add esp, 8
mov dword ptr [esi + 01Ch], edi
loc_7e1377:
pop edi
mov eax, 0FFFFFFFCh
pop esi
ret
loc_7e137f:
cmp eax, edi
je short loc_7e13a9
mov dword ptr [esi + 014h], edi
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 018h], edi
mov ecx, dword ptr [eax + 0Ch]
neg ecx
sbb ecx, ecx
push edi
and ecx, 7
push esi
mov dword ptr [eax], ecx
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [edx + 014h]
push eax
call near ptr sub_7e9430
add esp, 0Ch
loc_7e13a9:
pop edi
xor eax, eax
pop esi
ret
loc_7e13ae:
mov eax, dword ptr [esi + 01Ch]
cmp eax, edi
je short loc_7e13dc
cmp dword ptr [esi + 024h], edi
je short loc_7e13dc
mov eax, dword ptr [eax + 014h]
cmp eax, edi
je short loc_7e13cb
push esi
push eax
call near ptr sub_7ea1c0
add esp, 8
loc_7e13cb:
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 028h]
push ecx
push edx
call dword ptr [esi + 024h]
add esp, 8
mov dword ptr [esi + 01Ch], edi
loc_7e13dc:
pop edi
mov eax, 0FFFFFFFEh
pop esi
ret
loc_7e13e4:
pop edi
mov eax, 0FFFFFFFAh
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
