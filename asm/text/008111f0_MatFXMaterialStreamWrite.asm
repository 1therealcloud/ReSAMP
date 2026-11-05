.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _RwStreamWriteReal:near
extern _RwTextureStreamWrite:near
extern unk_c9ab74:byte
public _MatFXMaterialStreamWrite
public loc_811223
public loc_81122d
public loc_811232
public loc_8112c4
public loc_81130f
public loc_81133a
public loc_811341
public loc_8113a2
public loc_8113e4
public loc_8113ea
.text segment byte public use32 'CODE'
_MatFXMaterialStreamWrite:
sub esp, 0Ch
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
push ebp
mov ebx, dword ptr [ecx + eax*1]
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
mov edx, dword ptr [ebx + 030h]
lea eax, [esp + 028h]
push 4
push eax
push esi
mov dword ptr [esp + 034h], edx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_81122d
loc_811223:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0Ch
ret
loc_81122d:
mov byte ptr [esp + 020h], 0
loc_811232:
mov eax, dword ptr [esp + 020h]
push 4
and eax, 0FFh
lea ecx, [eax + eax*2]
lea eax, [esp + 014h]
push eax
push esi
mov edx, dword ptr [ebx + ecx*8 + 014h]
lea edi, [ebx + ecx*8]
mov dword ptr [esp + 01Ch], edx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_811223
mov eax, dword ptr [esp + 010h]
dec eax
je near ptr loc_811341
dec eax
je short loc_8112c4
sub eax, 2
jne near ptr loc_8113ea
mov ecx, dword ptr [edi + 4]
lea edx, [esp + 028h]
push 4
push edx
push esi
mov dword ptr [esp + 034h], ecx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_811223
mov eax, dword ptr [edi + 8]
lea ecx, [esp + 028h]
push 4
push ecx
push esi
mov dword ptr [esp + 034h], eax
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je near ptr loc_811223
mov edi, dword ptr [edi]
xor edx, edx
test edi, edi
setne dl
lea eax, [esp + 014h]
push 4
mov dword ptr [esp + 018h], edx
push eax
jmp short loc_81130f
loc_8112c4:
lea ecx, [edi + 8]
push 4
push ecx
push esi
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je near ptr loc_811223
mov edx, dword ptr [edi + 0Ch]
lea eax, [esp + 028h]
push 4
push eax
push esi
mov dword ptr [esp + 034h], edx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je near ptr loc_811223
mov edi, dword ptr [edi + 4]
xor ecx, ecx
test edi, edi
setne cl
lea edx, [esp + 014h]
push 4
mov dword ptr [esp + 018h], ecx
push edx
loc_81130f:
push esi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je near ptr loc_811223
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_81133a
push esi
push edi
call near ptr _RwTextureStreamWrite
add esp, 8
test eax, eax
je near ptr loc_811223
loc_81133a:
test esi, esi
jmp near ptr loc_8113e4
loc_811341:
fld dword ptr [edi + 0Ch]
lea eax, [esp + 018h]
push 4
fchs
fstp dword ptr [esp + 01Ch]
push eax
push esi
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je near ptr loc_811223
mov ebp, dword ptr [edi + 4]
xor ecx, ecx
test ebp, ebp
lea edx, [esp + 014h]
push 4
setne cl
push edx
push esi
mov dword ptr [esp + 020h], ecx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je near ptr loc_811223
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_8113a2
push esi
push ebp
call near ptr _RwTextureStreamWrite
add esp, 8
test eax, eax
je near ptr loc_811223
loc_8113a2:
test esi, esi
je near ptr loc_811223
mov edi, dword ptr [edi + 8]
xor eax, eax
test edi, edi
lea ecx, [esp + 014h]
push 4
setne al
push ecx
push esi
mov dword ptr [esp + 020h], eax
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je near ptr loc_811223
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_8113ea
push esi
push edi
call near ptr _RwTextureStreamWrite
add esp, 8
test eax, eax
loc_8113e4:
je near ptr loc_811223
loc_8113ea:
mov al, byte ptr [esp + 020h]
inc al
cmp al, 2
mov byte ptr [esp + 020h], al
jb near ptr loc_811232
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
