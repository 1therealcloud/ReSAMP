.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1a570:byte
extern unk_c1a574:byte
extern unk_c1a578:byte
extern unk_c1a57c:byte
extern unk_c1a580:byte
extern unk_c1a584:byte
extern unk_c1a588:byte
extern unk_c1a58c:byte
extern unk_c1a590:byte
public _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
public loc_69dd70
public loc_69ddd8
public loc_69dde9
public loc_69ddf8
public loc_69de10
public loc_69de22
public loc_69de68
.text segment byte public use32 'CODE'
_ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_:
mov eax, dword ptr ds:[unk_c1a570]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 028h]
xor ecx, ecx
test eax, eax
push esi
je near ptr loc_69de22
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69dd70:
cmp cx, 014h
jae short loc_69dde9
movzx eax, cx
shl eax, 5
cmp dword ptr [eax + unk_c1a574], ebx
jne short loc_69ddd8
mov edx, dword ptr [esp + 018h]
cmp dword ptr [eax + unk_c1a578], edx
jne short loc_69ddd8
mov edx, dword ptr [esp + 01Ch]
cmp dword ptr [eax + unk_c1a57c], edx
jne short loc_69ddd8
mov edx, dword ptr [esp + 020h]
cmp dword ptr [eax + unk_c1a580], edx
jne short loc_69ddd8
mov edx, dword ptr [esp + 024h]
cmp dword ptr [eax + unk_c1a584], edx
jne short loc_69ddd8
mov edx, dword ptr [esp + 028h]
cmp dword ptr [eax + unk_c1a588], edx
jne short loc_69ddd8
mov edx, dword ptr [esp + 010h]
cmp dword ptr [eax + unk_c1a570], edx
jne short loc_69ddd8
cmp dword ptr [eax + unk_c1a58c], ebp
je near ptr loc_69de68
loc_69ddd8:
inc ecx
movzx eax, cx
shl eax, 5
mov edx, dword ptr [eax + unk_c1a570]
test edx, edx
jne short loc_69dd70
loc_69dde9:
test cx, cx
je short loc_69de22
cmp cx, 014h
lea eax, [ecx - 1]
jne short loc_69ddf8
dec eax
loc_69ddf8:
test ax, ax
jl short loc_69de22
push edi
movsx edi, ax
shl edi, 5
add edi, offset unk_c1a590
inc eax
movzx edx, ax
mov edi, edi
loc_69de10:
dec edx
lea eax, [edi - 020h]
mov ecx, 8
mov esi, eax
rep movsd
mov edi, eax
jne short loc_69de10
pop edi
loc_69de22:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_c1a570], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr ds:[unk_c1a578], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr ds:[unk_c1a57c], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr ds:[unk_c1a574], ebx
mov dword ptr ds:[unk_c1a580], ecx
mov dword ptr ds:[unk_c1a584], edx
mov dword ptr ds:[unk_c1a588], eax
mov dword ptr ds:[unk_c1a58c], ebp
loc_69de68:
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
