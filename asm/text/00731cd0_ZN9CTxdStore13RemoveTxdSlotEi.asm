.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22RwTexDictionaryDestroyP15RwTexDictionary:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _ZN9CTxdStore13RemoveTxdSlotEi
public loc_731ce9
public loc_731cf1
public loc_731d06
public loc_731d13
public loc_731d1b
public loc_731d46
.text segment byte public use32 'CODE'
_ZN9CTxdStore13RemoveTxdSlotEi:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov eax, dword ptr [ecx + 4]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
cmp byte ptr [esi + eax*1], 0
jns short loc_731ce9
xor eax, eax
jmp short loc_731cf1
loc_731ce9:
mov eax, dword ptr [ecx]
lea edx, [esi + esi*2]
lea eax, [eax + edx*4]
loc_731cf1:
mov eax, dword ptr [eax]
test eax, eax
je short loc_731d06
push eax
call near ptr _Z22RwTexDictionaryDestroyP15RwTexDictionary
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
add esp, 4
loc_731d06:
mov edx, dword ptr [ecx + 4]
cmp byte ptr [esi + edx*1], 0
jns short loc_731d13
xor eax, eax
jmp short loc_731d1b
loc_731d13:
mov edx, dword ptr [ecx]
lea eax, [esi + esi*2]
lea eax, [edx + eax*4]
loc_731d1b:
sub eax, dword ptr [ecx]
mov edx, eax
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [ecx + 0Ch]
pop esi
pop ebx
jge short loc_731d46
mov dword ptr [ecx + 0Ch], edx
loc_731d46:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
