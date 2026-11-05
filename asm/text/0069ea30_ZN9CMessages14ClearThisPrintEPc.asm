.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages13BriefMessagesE:byte
extern _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_:near
extern unk_c1a7f0:byte
extern unk_c1a7fc:byte
extern unk_c1a800:byte
extern unk_c1a804:byte
extern unk_c1a808:byte
extern unk_c1a80c:byte
extern unk_c1a810:byte
extern unk_c1a814:byte
extern unk_c1a81c:byte
extern unk_c1a820:byte
public _ZN9CMessages14ClearThisPrintEPc
public loc_69ea40
public loc_69ea50
public loc_69ea82
public loc_69ea97
public loc_69eaa6
public loc_69eaad
public loc_69eab1
public loc_69eab7
public loc_69eabf
public loc_69ead0
public loc_69eafd
public loc_69eb71
public loc_69eb90
public loc_69ebbd
public loc_69ebd0
.text segment byte public use32 'CODE'
_ZN9CMessages14ClearThisPrintEPc:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69ea40:
xor bl, bl
xor dl, dl
mov byte ptr [esp + 013h], bl
xor edi, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69ea50:
movsx ecx, di
lea eax, [ecx + ecx*2]
shl eax, 4
mov eax, dword ptr [eax + unk_c1a7f0]
test eax, eax
je short loc_69eab7
test dl, dl
jne short loc_69eabf
mov bl, byte ptr [eax]
cmp bl, byte ptr [ebp]
jne short loc_69eaa6
lea ecx, [ecx + ecx*2]
shl ecx, 4
mov ebx, dword ptr [ecx + unk_c1a7f0]
mov esi, ebp
sub esi, ebx
mov bl, byte ptr [esp + 013h]
loc_69ea82:
test dl, dl
jne short loc_69eaad
mov cl, byte ptr [esi + eax*1 + 1]
inc eax
test cl, cl
jne short loc_69ea97
cmp byte ptr [eax], cl
jne short loc_69ea97
mov dl, 1
mov bl, dl
loc_69ea97:
cmp byte ptr [eax], cl
je short loc_69ea82
test dl, dl
mov byte ptr [esp + 013h], bl
jne short loc_69eab1
inc edi
jmp short loc_69eab1
loc_69eaa6:
mov bl, byte ptr [esp + 013h]
inc edi
jmp short loc_69eab1
loc_69eaad:
mov byte ptr [esp + 013h], bl
loc_69eab1:
cmp di, 8
jl short loc_69ea50
loc_69eab7:
test dl, dl
je near ptr loc_69ebd0
loc_69eabf:
xor edx, edx
cmp di, dx
jne near ptr loc_69eb71
mov dword ptr ds:[unk_c1a7f0], edx
loc_69ead0:
movsx eax, dx
lea eax, [eax + eax*2]
shl eax, 4
mov ecx, dword ptr [eax + unk_c1a820]
test ecx, ecx
lea esi, [eax + unk_c1a820]
je short loc_69eafd
inc edx
cmp dx, 7
lea edi, [eax + unk_c1a7f0]
mov ecx, 0Ch
rep movsd
jl short loc_69ead0
loc_69eafd:
movsx eax, dx
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shl edx, 4
mov dword ptr [edx + unk_c1a7f0], 0
mov dword ptr ds:[unk_c1a7fc], eax
mov eax, dword ptr ds:[unk_c1a7f0]
test eax, eax
je near ptr loc_69ebd0
mov cl, byte ptr ds:[unk_c1a81c]
test cl, cl
je near ptr loc_69ebd0
mov ecx, dword ptr ds:[_ZN9CMessages13BriefMessagesE]
mov edx, dword ptr ds:[unk_c1a814]
push ecx
mov ecx, dword ptr ds:[unk_c1a810]
push edx
mov edx, dword ptr ds:[unk_c1a80c]
push ecx
mov ecx, dword ptr ds:[unk_c1a808]
push edx
mov edx, dword ptr ds:[unk_c1a804]
push ecx
mov ecx, dword ptr ds:[unk_c1a800]
push edx
push ecx
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
add esp, 020h
jmp short loc_69ebd0
loc_69eb71:
movsx eax, di
lea eax, [eax + eax*2]
shl eax, 4
cmp di, 7
mov dword ptr [eax + unk_c1a7f0], edx
mov edx, edi
jge short loc_69ebbd
jmp short loc_69eb90
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69eb90:
movsx eax, dx
lea eax, [eax + eax*2]
shl eax, 4
mov ecx, dword ptr [eax + unk_c1a820]
test ecx, ecx
lea esi, [eax + unk_c1a820]
je short loc_69ebbd
inc edx
cmp dx, 7
lea edi, [eax + unk_c1a7f0]
mov ecx, 0Ch
rep movsd
jl short loc_69eb90
loc_69ebbd:
movsx eax, dx
lea ecx, [eax + eax*2]
shl ecx, 4
mov dword ptr [ecx + unk_c1a7f0], 0
loc_69ebd0:
test bl, bl
jne near ptr loc_69ea40
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h
.text ends
end
