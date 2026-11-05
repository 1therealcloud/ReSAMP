.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vt__CAnimBlendAssociation:byte
extern sub_4ced50:near
public sub_4cefc0
.text segment byte public use32 'CODE'
sub_4cefc0:
xor eax, eax
push esi
mov esi, ecx
or edx, 0FFFFFFFFh
mov ecx, 03F800000h
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 024h], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 028h], eax
mov word ptr [esi + 02Eh], ax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi], offset __vt__CAnimBlendAssociation
mov word ptr [esi + 0Eh], dx
mov word ptr [esi + 02Ch], dx
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 0Ch]
push eax
push ecx
mov ecx, esi
call near ptr sub_4ced50
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
