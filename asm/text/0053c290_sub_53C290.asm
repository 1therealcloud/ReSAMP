.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCollisionData10GetLinkPtrEv:near
extern _sub_53C250:near
extern _sub_72F500:near
extern unk_b728e4:byte
public _sub_53C290
public loc_53c2a2
public loc_53c2d2
public loc_53c2de
public loc_53c2ea
public loc_53c2f6
public loc_53c302
public loc_53c312
public loc_53c314
public loc_53c31c
public loc_53c323
public loc_53c34e
public loc_53c362
public loc_53c376
public loc_53c38a
public loc_53c39e
public loc_53c3cd
.text segment byte public use32 'CODE'
_sub_53C290:
push ebp
mov ebp, dword ptr [esp + 8]
push edi
mov edi, dword ptr [ebp + 02Ch]
test edi, edi
jne short loc_53c2a2
pop edi
xor al, al
pop ebp
ret
loc_53c2a2:
test byte ptr [ebp + 029h], 2
push ebx
mov bl, byte ptr [esp + 014h]
push esi
je short loc_53c323
push edi
call near ptr _sub_72F500
mov esi, eax
add esp, 4
cmp esi, edi
je near ptr loc_53c39e
mov dword ptr [ebp + 02Ch], esi
mov ecx, dword ptr [esi + 8]
sub eax, edi
test ecx, ecx
je short loc_53c2d2
add ecx, eax
mov dword ptr [esi + 8], ecx
loc_53c2d2:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_53c2de
add ecx, eax
mov dword ptr [esi + 0Ch], ecx
loc_53c2de:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_53c2ea
add ecx, eax
mov dword ptr [esi + 010h], ecx
loc_53c2ea:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_53c2f6
add ecx, eax
mov dword ptr [esi + 014h], ecx
loc_53c2f6:
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_53c302
add ecx, eax
mov dword ptr [esi + 018h], ecx
loc_53c302:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_53c312
mov ecx, esi
call near ptr _ZN14CCollisionData10GetLinkPtrEv
mov dword ptr [eax], esi
loc_53c312:
mov edi, esi
loc_53c314:
test bl, bl
je near ptr loc_53c39e
loc_53c31c:
pop esi
pop ebx
pop edi
mov al, 1
pop ebp
ret
loc_53c323:
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_53c34e
mov ebp, dword ptr ds:[unk_b728e4]
inc ebp
push eax
mov dword ptr ds:[unk_b728e4], ebp
call near ptr _sub_72F500
mov ecx, dword ptr [edi + 8]
add esp, 4
cmp eax, ecx
je short loc_53c34e
test bl, bl
mov dword ptr [edi + 8], eax
jne short loc_53c31c
loc_53c34e:
lea eax, [edi + 010h]
push eax
call near ptr _sub_53C250
add esp, 4
test al, al
je short loc_53c362
test bl, bl
jne short loc_53c31c
loc_53c362:
lea ecx, [edi + 0Ch]
push ecx
call near ptr _sub_53C250
add esp, 4
test al, al
je short loc_53c376
test bl, bl
jne short loc_53c31c
loc_53c376:
lea edx, [edi + 014h]
push edx
call near ptr _sub_53C250
add esp, 4
test al, al
je short loc_53c38a
test bl, bl
jne short loc_53c31c
loc_53c38a:
lea eax, [edi + 018h]
push eax
call near ptr _sub_53C250
add esp, 4
test al, al
jne near ptr loc_53c314
loc_53c39e:
mov eax, dword ptr [edi + 01Ch]
test eax, eax
je short loc_53c3cd
mov ebp, dword ptr ds:[unk_b728e4]
inc ebp
push eax
mov dword ptr ds:[unk_b728e4], ebp
call near ptr _sub_72F500
mov ecx, dword ptr [edi + 01Ch]
add esp, 4
cmp eax, ecx
je short loc_53c3cd
test bl, bl
mov dword ptr [edi + 01Ch], eax
jne near ptr loc_53c31c
loc_53c3cd:
pop esi
pop ebx
pop edi
xor al, al
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
