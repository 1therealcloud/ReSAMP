.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9792c:byte
public _Z13RwStreamCloseP8RwStreamPv
public loc_7ece3c
public loc_7ece58
public loc_7ece79
public loc_7ece89
public loc_7ece8e
public loc_7eceae
public loc_7eceb6
public loc_7ecee0
.text segment byte public use32 'CODE'
_Z13RwStreamCloseP8RwStreamPv:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov eax, dword ptr [esi]
dec eax
cmp eax, 3
db 0Fh,087h,081h,00h,00h,00h ; ja 0x7eceb6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7ecee0]
dd offset loc_7ecee0
loc_7ece3c:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0CCh]
mov edi, eax
add esp, 4
neg edi
sbb edi, edi
inc edi
jmp short loc_7ece8e
loc_7ece58:
mov eax, dword ptr [esi + 4]
mov edi, 1
cmp eax, edi
je short loc_7ece8e
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_7ece8e
mov edx, dword ptr [esi + 014h]
mov dword ptr [eax], edx
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [eax + 4], ecx
jmp short loc_7ece8e
loc_7ece79:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_7ece89
mov edx, dword ptr [esi + 01Ch]
push edx
call eax
add esp, 4
loc_7ece89:
mov edi, 1
loc_7ece8e:
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_7eceae
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9792c]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_7eceae:
mov eax, edi
pop edi
pop esi
add esp, 8
ret
loc_7eceb6:
push 0Eh
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 8
ret
mov edi, edi
loc_7ecee0:
dd offset loc_7ece89
dd offset loc_7ece3c
dd offset loc_7ece58
dd offset loc_7ece79
.text ends
end
