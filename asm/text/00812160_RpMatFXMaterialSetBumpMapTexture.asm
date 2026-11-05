.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTexDictionaryFindNamedTexture:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture:near
extern _Z25RwTexDictionaryGetCurrentv:near
extern __rpMatFXSetupBumpMapTexture:near
extern fOne:byte
extern unk_c9ab74:byte
public _RpMatFXMaterialSetBumpMapTexture
public loc_81217e
public loc_8121a5
public loc_8121b8
public loc_8121ce
public loc_812219
public loc_812248
public loc_81225b
public loc_81225f
public loc_812271
public loc_812273
public loc_812286
public loc_812291
public loc_8122b7
public loc_8122db
public loc_8122ee
public loc_8122f1
public loc_8122f6
public loc_8122fc
public loc_81230a
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetBumpMapTexture:
sub esp, 028h
mov eax, dword ptr ds:[unk_c9ab74]
mov ecx, dword ptr [esp + 02Ch]
push ebx
push ebp
mov edx, dword ptr [eax + ecx*1]
xor bl, bl
push esi
push edi
mov byte ptr [esp + 010h], bl
mov esi, 1
loc_81217e:
mov ecx, dword ptr [esp + 010h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je near ptr loc_812248
inc bl
cmp bl, 2
mov byte ptr [esp + 010h], bl
jb short loc_81217e
xor edi, edi
xor ebx, ebx
loc_8121a5:
mov eax, dword ptr [ebx + 8]
cmp eax, edi
je short loc_8121b8
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [ebx + 8], edi
loc_8121b8:
mov eax, dword ptr [ebx + 4]
cmp eax, edi
je short loc_8121ce
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [ebx + 4], edi
mov dword ptr [ebx + 010h], edi
loc_8121ce:
mov ebp, dword ptr [esp + 040h]
cmp ebp, edi
je near ptr loc_8122f6
mov dword ptr [ebx + 8], ebp
mov eax, dword ptr [ebp + 054h]
inc eax
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [ebp + 054h], eax
mov edx, dword ptr [ebp]
xor eax, eax
mov esi, dword ptr [edx + 0Ch]
cmp esi, edi
mov esi, dword ptr [ecx]
sete al
cmp eax, edi
mov dword ptr [esp + 040h], esi
jne near ptr loc_81230a
cmp esi, edi
je short loc_812219
mov edx, dword ptr [esi]
xor eax, eax
cmp dword ptr [edx + 0Ch], edi
sete al
cmp eax, edi
jne near ptr loc_81230a
loc_812219:
mov ecx, 7
xor eax, eax
lea edi, [esp + 019h]
mov byte ptr [esp + 018h], 0
rep stosd
stosw
stosb
xor edi, edi
lea eax, [ebp + 010h]
test esi, esi
lea edx, [esp + 018h]
mov dword ptr [esp + 014h], eax
je short loc_81225b
add esi, 010h
mov dword ptr [esp + 010h], esi
jmp short loc_81225f
loc_812248:
and ecx, 0FFh
xor edi, edi
lea ecx, [ecx + ecx*2]
lea ebx, [edx + ecx*8]
jmp near ptr loc_8121a5
loc_81225b:
mov dword ptr [esp + 010h], eax
loc_81225f:
mov ecx, dword ptr [esp + 010h]
cmp byte ptr [ecx], 0
jne short loc_812271
mov eax, dword ptr [esp + 014h]
cmp byte ptr [eax], 0
je short loc_812291
loc_812271:
xor esi, esi
loc_812273:
mov eax, dword ptr [esp + esi*4 + 010h]
mov cl, byte ptr [eax]
test cl, cl
je short loc_812286
mov byte ptr [edx], cl
inc edx
inc eax
inc edi
mov dword ptr [esp + esi*4 + 010h], eax
loc_812286:
inc esi
cmp esi, 2
jl short loc_812273
cmp edi, 01Eh
jl short loc_81225f
loc_812291:
mov byte ptr [edx], 0
call near ptr _Z25RwTexDictionaryGetCurrentv
mov esi, eax
mov dword ptr [ebx + 4], 0
test esi, esi
je short loc_8122b7
lea ecx, [esp + 018h]
push ecx
push esi
call near ptr _RwTexDictionaryFindNamedTexture
add esp, 8
mov dword ptr [ebx + 4], eax
loc_8122b7:
mov eax, dword ptr [ebx + 4]
test eax, eax
jne short loc_8122ee
mov edx, dword ptr [esp + 040h]
push ebp
push edx
call near ptr __rpMatFXSetupBumpMapTexture
add esp, 8
mov dword ptr [ebx + 4], eax
test eax, eax
jne short loc_8122db
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
loc_8122db:
test esi, esi
je short loc_8122f1
push eax
push esi
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
mov eax, dword ptr [ebx + 4]
add esp, 8
jmp short loc_8122fc
loc_8122ee:
inc dword ptr [eax + 054h]
loc_8122f1:
mov eax, dword ptr [ebx + 4]
jmp short loc_8122fc
loc_8122f6:
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [edx]
loc_8122fc:
mov ecx, dword ptr [eax]
fild dword ptr [ecx + 0Ch]
fdivr dword ptr ds:[fOne]
fstp dword ptr [ebx + 010h]
loc_81230a:
mov eax, dword ptr [esp + 03Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
