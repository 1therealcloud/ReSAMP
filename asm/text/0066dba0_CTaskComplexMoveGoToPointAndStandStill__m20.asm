.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6682d0:near
public CTaskComplexMoveGoToPointAndStandStill__m20
public loc_66dbef
public loc_66dc10
public loc_66dc1f
public loc_66dc35
.text segment byte public use32 'CODE'
CTaskComplexMoveGoToPointAndStandStill__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_66dc1f
cmp eax, 02C0h
je short loc_66dbef
cmp eax, 0384h
jne short loc_66dc35
mov ecx, dword ptr [esi + 8]
mov dl, byte ptr [ecx + 020h]
mov al, byte ptr [esi + 024h]
shl dl, 2
xor dl, al
and dl, 010h
xor al, dl
mov byte ptr [esi + 024h], al
mov eax, dword ptr [esp + 0Ch]
push eax
push 0CBh
mov ecx, esi
call near ptr sub_6682d0
pop edi
pop esi
ret 4
loc_66dbef:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push eax
mov ecx, esi
je short loc_66dc10
push 0516h
call near ptr sub_6682d0
pop edi
pop esi
ret 4
loc_66dc10:
push 0384h
call near ptr sub_6682d0
pop edi
pop esi
ret 4
loc_66dc1f:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_6682d0
pop edi
pop esi
ret 4
loc_66dc35:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
