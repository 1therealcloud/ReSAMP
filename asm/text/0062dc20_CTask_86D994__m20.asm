.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_6289f0:near
extern sub_628a70:near
public CTask_86D994__m20
public loc_62dc3a
public loc_62dc82
public loc_62dc91
public loc_62dc94
public loc_62dce5
public loc_62dcf9
public loc_62dcfe
public loc_62dd14
public loc_62dd2e
public loc_62dd5b
public loc_62dd8a
public loc_62dd99
.text segment byte public use32 'CODE'
CTask_86D994__m20:
sub esp, 0Ch
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
push edi
xor edi, edi
test al, al
je short loc_62dc3a
pop edi
xor eax, eax
pop esi
add esp, 0Ch
ret 4
loc_62dc3a:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Bh
jg near ptr loc_62dd14
je near ptr loc_62dcf9
cmp eax, 0CAh
je near ptr loc_62dd2e
cmp eax, 0387h
jne near ptr loc_62dd99
mov edi, dword ptr [esp + 018h]
push edi
mov ecx, esi
call near ptr sub_6289f0
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_62dc82
lea edx, [edi + 4]
loc_62dc82:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62dc91
lea eax, [ecx + 030h]
jmp short loc_62dc94
loc_62dc91:
add eax, 4
loc_62dc94:
mov ecx, dword ptr [esi + 020h]
push edx
push eax
lea edx, [esp + 010h]
push edx
mov dword ptr [esp + 024h], ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
push edi
fcompp
fnstsw ax
test ah, 041h
je short loc_62dcfe
test dword ptr [edi + 046Ch], 0200000h
mov ecx, esi
jne short loc_62dce5
push 038Bh
call near ptr sub_628a70
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62dce5:
push 0CAh
call near ptr sub_628a70
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62dcf9:
mov eax, dword ptr [esp + 018h]
push eax
loc_62dcfe:
push 03FBh
mov ecx, esi
call near ptr sub_628a70
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62dd14:
cmp eax, 03FBh
je short loc_62dd2e
cmp eax, 0516h
jne short loc_62dd99
xor edi, edi
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62dd2e:
mov edi, dword ptr [esp + 018h]
test dword ptr [edi + 046Ch], 0200000h
jne short loc_62dd5b
push edi
mov ecx, esi
call near ptr sub_6289f0
push edi
push 038Bh
call near ptr sub_628a70
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62dd5b:
mov eax, dword ptr [esi + 030h]
cmp eax, -1
je short loc_62dd8a
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, eax
cmp ecx, 0BB8h
jbe short loc_62dd8a
push edi
push 0516h
mov ecx, esi
call near ptr sub_628a70
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62dd8a:
push edi
push 0CAh
mov ecx, esi
call near ptr sub_628a70
mov edi, eax
loc_62dd99:
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
