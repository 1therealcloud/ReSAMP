.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_BEACHBALL:byte
extern MI_BEACHTOWEL01:byte
extern MI_BEACHTOWEL04:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern _ZN7CObjectC2Eib:near
extern _ZN7CObjectnwEj:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern _eh_handler_6eaba0:near
extern _miBeachtowel02:byte
extern _miBeachtowel03:byte
extern _miLotion:byte
extern _miLoungeTowelUp:byte
extern _miLoungeWoodDn:byte
extern _miLoungeWoodUp:byte
extern _rand:near
public _ZN11CWaterLevel14CreateBeachToyERK7CVector9eBeachToy
public loc_6eabd4
public loc_6eac04
public loc_6eac0b
public loc_6eac12
public def_6EABFD
public loc_6eac1e
public loc_6eac29
public loc_6eac3b
public loc_6eac50
public loc_6eac57
public def_6EAC49
public loc_6eac63
public loc_6eac76
public loc_6eac84
public loc_6eac92
public loc_6eaca0
public loc_6eacae
public loc_6eacb7
public loc_6eacc0
public loc_6eacc9
public loc_6eacd2
public loc_6eacd9
public def_6EAC6F
public loc_6ead0a
public loc_6ead0c
public loc_6ead41
public loc_6ead4a
public loc_6ead66
public loc_6ead6e
public jpt_6EABFD
public jpt_6EAC49
public jpt_6EAC6F
.text segment byte public use32 'CODE'
_ZN11CWaterLevel14CreateBeachToyERK7CVector9eBeachToy:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6eaba0
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
cmp word ptr ds:[_ZN7CObject14nNoTempObjectsE], 096h
jb short loc_6eabd4
xor eax, eax
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret
loc_6eabd4:
mov eax, dword ptr [esp + 028h]
cmp eax, 5
push esi
mov si, word ptr ds:[MI_BEACHBALL]
mov byte ptr [esp + 4], 0
db 074h,051h ; je 0x6eac3b
cmp eax, 0Bh
db 075h,074h ; jne 0x6eac63
call near ptr _rand
and eax, 7
dec eax
cmp eax, 6
db 077h,01Ch ; ja 0x6eac19
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6eae14]
dd offset jpt_6EABFD
loc_6eac04:
mov eax, 8
jmp short loc_6eac1e
loc_6eac0b:
mov eax, 9
jmp short loc_6eac1e
loc_6eac12:
mov eax, 0Ah
jmp short loc_6eac1e
def_6EABFD:
mov eax, 7
loc_6eac1e:
cmp word ptr ds:[_ZN7CObject14nNoTempObjectsE], 091h
db 072h,03Ah ; jb 0x6eac63
loc_6eac29:
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret
loc_6eac3b:
call near ptr _rand
and eax, 7
dec eax
cmp eax, 6
db 077h,015h ; ja 0x6eac5e
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6eae30]
dd offset jpt_6EAC49
loc_6eac50:
mov eax, 2
jmp short loc_6eac63
loc_6eac57:
mov eax, 4
jmp short loc_6eac63
def_6EAC49:
mov eax, 3
loc_6eac63:
dec eax
cmp eax, 9
push ebx
mov ebx, 1
db 077h,06Eh ; ja 0x6eacdd
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6eae4c]
dd offset jpt_6EAC6F
loc_6eac76:
mov si, word ptr ds:[MI_BEACHBALL]
mov byte ptr [esp + 8], 0
jmp short def_6EAC6F
loc_6eac84:
mov si, word ptr ds:[_miLoungeWoodUp]
mov byte ptr [esp + 8], 0
jmp short def_6EAC6F
loc_6eac92:
mov si, word ptr ds:[_miLoungeTowelUp]
mov byte ptr [esp + 8], 0
jmp short def_6EAC6F
loc_6eaca0:
mov si, word ptr ds:[_miLoungeWoodDn]
mov byte ptr [esp + 8], 0
jmp short def_6EAC6F
loc_6eacae:
mov si, word ptr ds:[_miLotion]
jmp short loc_6eacd9
loc_6eacb7:
mov si, word ptr ds:[MI_BEACHTOWEL01]
jmp short loc_6eacd9
loc_6eacc0:
mov si, word ptr ds:[_miBeachtowel02]
jmp short loc_6eacd9
loc_6eacc9:
mov si, word ptr ds:[_miBeachtowel03]
jmp short loc_6eacd9
loc_6eacd2:
mov si, word ptr ds:[MI_BEACHTOWEL04]
loc_6eacd9:
mov byte ptr [esp + 8], bl
def_6EAC6F:
push 017Ch
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 0
je short loc_6ead0a
movzx ecx, si
push ebx
push ecx
mov ecx, eax
call near ptr _ZN7CObjectC2Eib
mov esi, eax
jmp short loc_6ead0c
loc_6ead0a:
xor esi, esi
loc_6ead0c:
test esi, esi
mov dword ptr [esp + 024h], 0FFFFFFFFh
pop ebx
db 0Fh,084h,0Ch,0FFh,0FFh,0FFh ; je 0x6eac29
mov eax, dword ptr [esp + 028h]
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6ead41
fstp dword ptr [eax + 030h]
mov edx, dword ptr [esi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_6ead4a
loc_6ead41:
fstp dword ptr [esi + 4]
fstp dword ptr [esi + 8]
fstp dword ptr [esi + 0Ch]
loc_6ead4a:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_6ead6e
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_6ead66
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_6ead6e
loc_6ead66:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_6ead6e:
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
lea ecx, [esi + 044h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 8], edx
mov dword ptr [esp + 0Ch], 0
mov ecx, dword ptr [esp + 0Ch]
lea eax, [esi + 050h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esi]
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 4]
push eax
mov ecx, esi
mov byte ptr [esi + 013Ch], 3
call dword ptr [edx + 010h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
inc word ptr ds:[_ZN7CObject14nNoTempObjectsE]
add ecx, 02932E00h
push esi
mov dword ptr [esi + 0150h], ecx
call near ptr _ZN6CWorld3AddEP7CEntity
mov ecx, dword ptr [esp + 01Ch]
add esp, 4
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret
nop
jpt_6EABFD:
dd offset loc_6eac04
dd offset loc_6eac0b
dd offset loc_6eac12
dd offset def_6EABFD
dd offset loc_6eac12
dd offset loc_6eac0b
dd offset loc_6eac04
jpt_6EAC49:
dd offset loc_6eac50
dd offset def_6EAC49
dd offset loc_6eac57
dd offset def_6EAC49
dd offset loc_6eac57
dd offset def_6EAC49
dd offset loc_6eac50
jpt_6EAC6F:
dd offset loc_6eac76
dd offset loc_6eac84
dd offset loc_6eac92
dd offset loc_6eaca0
dd offset def_6EAC6F
dd offset loc_6eacae
dd offset loc_6eacb7
dd offset loc_6eacc0
dd offset loc_6eacc9
dd offset loc_6eacd2
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
