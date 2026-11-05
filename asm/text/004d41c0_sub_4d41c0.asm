.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_4cf3e0:near
extern sub_4cf5f0:near
extern sub_4cf760:near
extern sub_4d40c0:near
extern unk_b5eb20:byte
extern unk_b5eb28:byte
extern unk_b5eb30:byte
extern unk_b5eb38:byte
extern unk_b5eb40:byte
public sub_4d41c0
public loc_4d41e4
public loc_4d4222
public loc_4d4224
public loc_4d428e
.text segment byte public use32 'CODE'
sub_4d41c0:
push edi
mov edi, dword ptr [esp + 8]
mov al, byte ptr [edi + 0Bh]
test al, al
je short loc_4d41e4
fld dword ptr [edi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4d4222
mov ecx, edi
pop edi
jmp near ptr sub_4cf3e0
loc_4d41e4:
mov al, byte ptr [edi + 0Ah]
test al, al
jne short loc_4d4224
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_4d4222
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr ds:[unk_b5eb28]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr ds:[unk_b5eb28]
mov dword ptr [edx + 4], eax
mov dword ptr [eax + 4], offset unk_b5eb20
mov dword ptr ds:[unk_b5eb28], eax
loc_4d4222:
pop edi
ret
loc_4d4224:
lea eax, [esp + 8]
push eax
mov ecx, offset unk_b5eb20
call near ptr sub_4d40c0
test eax, eax
jne short loc_4d428e
push esi
mov esi, dword ptr ds:[unk_b5eb30]
mov ecx, dword ptr [esi]
call near ptr sub_4cf760
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr ds:[unk_b5eb40]
mov dword ptr [esi + 8], edx
mov eax, dword ptr ds:[unk_b5eb40]
mov dword ptr [eax + 4], esi
mov dword ptr [esi + 4], offset unk_b5eb38
mov dword ptr ds:[unk_b5eb40], esi
mov ecx, dword ptr [esi]
lea edx, [esp + 0Ch]
mov dword ptr [ecx + 014h], 0
push edx
mov ecx, offset unk_b5eb20
call near ptr sub_4d40c0
pop esi
loc_4d428e:
mov dword ptr [edi + 014h], eax
mov ecx, edi
pop edi
jmp near ptr sub_4cf5f0
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
