.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z12CrossProductRK7CVectorS1_:near
extern unk_b6ec08:byte
extern unk_b6ec0c:byte
extern unk_b6fe8c:byte
extern unk_b6fe90:byte
extern unk_b6fe94:byte
extern unk_b6fe98:byte
extern unk_b6fe9c:byte
extern unk_b6fea0:byte
extern unk_b6fea4:byte
extern unk_b6fea8:byte
extern unk_b6feac:byte
extern unk_b6feb0:byte
extern unk_b6feb4:byte
extern unk_b6feb8:byte
public sub_50d7a0
.text segment byte public use32 'CODE'
sub_50d7a0:
sub esp, 0Ch
push esi
mov esi, ecx
lea eax, [esi + 01B4h]
mov ecx, eax
mov edx, dword ptr [ecx]
push edi
mov dword ptr ds:[unk_b6fe98], edx
mov edx, dword ptr [ecx + 4]
push eax
mov dword ptr ds:[unk_b6fe9c], edx
mov ecx, dword ptr [ecx + 8]
lea edi, [esi + 0190h]
lea edx, [esp + 0Ch]
push edi
push edx
mov dword ptr ds:[unk_b6fea0], ecx
call near ptr _Z12CrossProductRK7CVectorS1_
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_b6fea8], ecx
mov dword ptr ds:[unk_b6fea4], eax
mov dword ptr ds:[unk_b6feac], edx
mov eax, dword ptr [edi]
mov dword ptr ds:[unk_b6feb0], eax
mov ecx, dword ptr [edi + 4]
mov dword ptr ds:[unk_b6feb4], ecx
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr ds:[Camera]
mov dword ptr ds:[unk_b6feb8], edx
mov eax, dword ptr [esi + 0B4h]
mov dword ptr ds:[unk_b6ec0c], eax
fld dword ptr [ecx + 080h]
add esp, 0Ch
add esi, 019Ch
fstp dword ptr ds:[unk_b6ec08]
mov edx, dword ptr [esi]
mov dword ptr ds:[unk_b6fe8c], edx
mov eax, dword ptr [esi + 4]
mov dword ptr ds:[unk_b6fe90], eax
mov ecx, dword ptr [esi + 8]
pop edi
mov dword ptr ds:[unk_b6fe94], ecx
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
