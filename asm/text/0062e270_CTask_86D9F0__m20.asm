.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_629080:near
public CTask_86D9F0__m20
public loc_62e284
public loc_62e2d7
public loc_62e2e8
public loc_62e30a
public loc_62e31e
public loc_62e336
public loc_62e380
public loc_62e394
public loc_62e3bd
public loc_62e3d5
public loc_62e3e8
.text segment byte public use32 'CODE'
CTask_86D9F0__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
xor edi, edi
test eax, eax
jne short loc_62e284
pop edi
xor eax, eax
pop esi
ret 4
loc_62e284:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Bh
jg near ptr loc_62e394
je near ptr loc_62e336
sub eax, 012Eh
je short loc_62e31e
sub eax, 018Fh
je short loc_62e2e8
sub eax, 3
jne near ptr loc_62e3e8
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push eax
mov ecx, esi
jne short loc_62e2d7
push 0398h
call near ptr sub_629080
mov edi, eax
pop edi
pop esi
ret 4
loc_62e2d7:
push 0516h
call near ptr sub_629080
mov edi, eax
pop edi
pop esi
ret 4
loc_62e2e8:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_62e30a
mov byte ptr [ecx + 03BAh], 1
mov ecx, dword ptr [eax + 058Ch]
mov byte ptr [ecx + 03D0h], 0Ah
loc_62e30a:
push eax
push 0516h
mov ecx, esi
call near ptr sub_629080
mov edi, eax
pop edi
pop esi
ret 4
loc_62e31e:
mov edx, dword ptr [esp + 0Ch]
push edx
push 038Bh
mov ecx, esi
call near ptr sub_629080
mov edi, eax
pop edi
pop esi
ret 4
loc_62e336:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
mov eax, dword ptr [esp + 0Ch]
je short loc_62e380
mov edx, dword ptr [ecx + 058Ch]
test edx, edx
je short loc_62e380
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
test ecx, ecx
je short loc_62e380
cmp dword ptr [ecx], 0
je short loc_62e380
push eax
push 03EBh
mov ecx, esi
call near ptr sub_629080
mov edi, eax
pop edi
pop esi
ret 4
loc_62e380:
push eax
push 03E8h
mov ecx, esi
call near ptr sub_629080
mov edi, eax
pop edi
pop esi
ret 4
loc_62e394:
sub eax, 0398h
je short loc_62e3d5
sub eax, 050h
je short loc_62e3bd
sub eax, 3
jne short loc_62e3e8
mov edx, dword ptr [esp + 0Ch]
push edx
push 0516h
mov ecx, esi
call near ptr sub_629080
mov edi, eax
pop edi
pop esi
ret 4
loc_62e3bd:
mov eax, dword ptr [esp + 0Ch]
push eax
push 0516h
mov ecx, esi
call near ptr sub_629080
mov edi, eax
pop edi
pop esi
ret 4
loc_62e3d5:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 012Eh
mov ecx, esi
call near ptr sub_629080
mov edi, eax
loc_62e3e8:
mov eax, edi
pop edi
pop esi
ret 4
db 090h
.text ends
end
