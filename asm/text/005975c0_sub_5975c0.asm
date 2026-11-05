.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity:near
extern fOne:byte
extern unk_858b8c:byte
public sub_5975c0
public loc_597636
public loc_597687
public loc_5976d7
public loc_597737
.text segment byte public use32 'CODE'
sub_5975c0:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
lea edi, [eax - 2]
and edi, 3
test eax, eax
mov esi, ecx
jne short loc_597636
mov eax, dword ptr [esi + 014h]
fild dword ptr [esp + 018h]
movzx ecx, byte ptr [eax + 3]
mov ebx, dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858b8c]
dec ecx
mov dword ptr [esp + 014h], ecx
push ebx
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fild dword ptr [esp + 018h]
push edi
mov ecx, esi
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 01Ch]
push ebp
push edx
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
fld dword ptr [esp + 018h]
fadd dword ptr ds:[fOne]
push ebx
push edi
push ebp
push ecx
fstp dword ptr [esp]
mov ecx, esi
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_597636:
cmp eax, 2
jne short loc_597687
fild dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
push ebx
push edi
fadd dword ptr ds:[unk_858b8c]
push 03F800000h
mov ecx, esi
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
push eax
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
fld dword ptr [esp + 018h]
fadd dword ptr ds:[fOne]
push ebx
push edi
push 03F800000h
push ecx
fstp dword ptr [esp]
mov ecx, esi
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_597687:
cmp eax, 1
jne short loc_5976d7
fild dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
push ebx
push edi
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
push ecx
push 03F800000h
push eax
mov ecx, esi
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
fld dword ptr [esp + 018h]
fadd dword ptr ds:[fOne]
push ebx
push edi
push ecx
fstp dword ptr [esp]
push 03F800000h
mov ecx, esi
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_5976d7:
cmp eax, 3
jne short loc_597737
mov edx, dword ptr [esi + 014h]
movzx eax, byte ptr [edx + 2]
mov ebx, dword ptr [esp + 01Ch]
dec eax
mov dword ptr [esp + 014h], eax
push ebx
push edi
fild dword ptr [esp + 01Ch]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
push ecx
push ebp
push 1
mov ecx, esi
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
fld dword ptr [esp + 018h]
fadd dword ptr ds:[fOne]
push ebx
push edi
push ecx
fstp dword ptr [esp]
push ebp
mov ecx, esi
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
loc_597737:
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h
.text ends
end
