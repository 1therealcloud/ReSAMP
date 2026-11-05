.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern sub_697b70:near
public CTaskComplexReactToGunAimedAt__m20
public loc_69840c
public loc_69843a
public loc_698467
public loc_69847b
public loc_698493
public loc_6984ba
public loc_6984d2
public loc_6984f7
public loc_69851c
.text segment byte public use32 'CODE'
CTaskComplexReactToGunAimedAt__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 02C0h
jg near ptr loc_698493
je near ptr loc_69847b
sub eax, 0CAh
je short loc_69843a
sub eax, 0D2h
je short loc_69840c
dec eax
jne near ptr loc_69851c
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0390h
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
pop edi
pop esi
ret 4
loc_69840c:
mov edi, dword ptr [esp + 0Ch]
push 0
push 0
push 0
push 03F800000h
push 0
push 073h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
push edi
push 038Fh
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
pop edi
pop esi
ret 4
loc_69843a:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_698467
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_698467
push eax
push 02C0h
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
pop edi
pop esi
ret 4
loc_698467:
push eax
push 0386h
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
pop edi
pop esi
ret 4
loc_69847b:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0386h
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
pop edi
pop esi
ret 4
loc_698493:
sub eax, 0386h
je short loc_6984d2
sub eax, 9
je short loc_6984ba
dec eax
jne short loc_69851c
mov eax, dword ptr [esp + 0Ch]
push eax
push 0516h
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
pop edi
pop esi
ret 4
loc_6984ba:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
pop edi
pop esi
ret 4
loc_6984d2:
mov edi, dword ptr [esp + 0Ch]
mov edx, dword ptr [edi + 059Ch]
mov al, byte ptr [edx + 030h]
test al, al
jns short loc_6984f7
push edi
push 019Ch
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
pop edi
pop esi
ret 4
loc_6984f7:
push 0
push 0
push 0
push 03F800000h
push 0
push 072h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
push edi
push 019Dh
mov ecx, esi
call near ptr sub_697b70
mov edi, eax
loc_69851c:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
