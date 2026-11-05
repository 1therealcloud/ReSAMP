.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CPlantSurfPropMgr10InitialiseEv:near
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
extern unk_c03984:byte
extern unk_c03988:byte
extern unk_c0398c:byte
extern unk_c03990:byte
extern unk_c03994:byte
extern unk_c03998:byte
extern unk_c03a48:byte
extern unk_c03a94:byte
extern unk_c03a98:byte
extern unk_c03a9c:byte
extern unk_c08e34:byte
extern unk_c08e40:byte
extern unk_c08e48:byte
extern unk_c08e4c:byte
extern unk_c08e50:byte
extern unk_c08e54:byte
extern unk_c08e58:byte
extern unk_c08e5c:byte
extern unk_c09160:byte
public _ZN9CPlantMgr12ReloadConfigEv
public loc_5dd790
public loc_5dd7f0
public loc_5dd866
public loc_5dd872
public loc_5dd891
public loc_5dd8b4
public loc_5dd8c0
public loc_5dd8d0
public loc_5dd8e9
.text segment byte public use32 'CODE'
_ZN9CPlantMgr12ReloadConfigEv:
sub esp, 030h
call near ptr _ZN17CPlantSurfPropMgr10InitialiseEv
test al, al
jne short loc_5dd790
add esp, 030h
ret
loc_5dd790:
xor eax, eax
xor edx, edx
push ebx
mov dword ptr ds:[unk_c03988], eax
push ebp
push esi
mov dword ptr ds:[unk_c0398c], eax
mov dword ptr ds:[unk_c03990], eax
push edi
mov dword ptr ds:[unk_c03994], eax
mov dword ptr ds:[unk_c03984], offset unk_c03a48
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 03Ch], edx
mov esi, edx
mov edi, edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5dd7f0:
mov ebp, dword ptr [esp + 018h]
mov ecx, edx
imul ecx, ecx, 054h
lea eax, [ecx + unk_c03a48]
mov ebx, eax
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], esi
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 01Ch]
lea ebx, [eax + 0Ch]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 020h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 024h]
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 028h]
lea ebx, [eax + 018h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 02Ch]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 030h]
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 034h]
lea ebx, [eax + 024h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 038h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 03Ch]
mov dword ptr [ebx + 8], ebp
xor ebx, ebx
xor ebp, ebp
cmp edx, ebx
mov byte ptr [eax + 046h], bl
mov dword ptr [eax + 040h], ebp
mov word ptr [eax + 044h], bp
jne short loc_5dd8d0
mov dword ptr ds:[unk_c03a98], ebx
loc_5dd866:
lea eax, [ecx + unk_c03a9c]
mov dword ptr [ecx + unk_c03a94], eax
loc_5dd872:
inc edx
cmp edx, 0100h
jl near ptr loc_5dd7f0
mov dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE], ebx
mov dword ptr ds:[unk_c03998], offset unk_c08e48
xor ecx, ecx
loc_5dd891:
lea eax, [ecx + ecx*4]
shl eax, 2
cmp ecx, ebx
mov dword ptr [eax + unk_c08e48], ebx
mov dword ptr [eax + unk_c08e4c], ebx
mov word ptr [eax + unk_c08e50], bx
jne short loc_5dd8e9
mov dword ptr ds:[unk_c08e58], ebx
loc_5dd8b4:
lea edx, [eax + unk_c08e5c]
mov dword ptr [eax + unk_c08e54], edx
loc_5dd8c0:
inc ecx
cmp ecx, 028h
jl short loc_5dd891
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 030h
ret
loc_5dd8d0:
add eax, -054h
cmp edx, 0FFh
mov dword ptr [ecx + unk_c03a98], eax
jne short loc_5dd866
mov dword ptr ds:[unk_c08e40], ebx
jmp short loc_5dd872
loc_5dd8e9:
cmp ecx, 027h
lea edx, [eax + unk_c08e34]
mov dword ptr [eax + unk_c08e58], edx
jne short loc_5dd8b4
mov dword ptr ds:[unk_c09160], ebx
jmp short loc_5dd8c0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
